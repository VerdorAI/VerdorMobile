/// 会话级未提交净差异（`editDiff`）Proto 映射与单调防乱序合并纯 Dart 单测（`design/0098`，`spec/0003` <= 400 行）。
library;

import 'package:fixnum/fixnum.dart';
import 'package:test/test.dart';
import 'package:verdor_mobile/core/gen/verdor/core/v1/common.pb.dart'
    as commonpb;
import 'package:verdor_mobile/core/gen/verdor/core/v1/session.pb.dart'
    as sessionv1;
import 'package:verdor_mobile/data/grpc_mobile_repositories.dart';
import 'package:verdor_mobile/data/mobile_repositories.dart';

SessionSummary _seedSession({
  required String id,
  int additions = 0,
  int deletions = 0,
  int files = 0,
  int updatedUnixMs = 0,
}) => SessionSummary(
  sessionId: id,
  projectName: 'VerdorDaemon',
  branchName: 'master',
  deviceId: 'dev-1',
  title: '会话 $id',
  subtitle: '',
  timeLabel: '刚刚',
  editDiffAdditions: additions,
  editDiffDeletions: deletions,
  editDiffFiles: files,
  editDiffUpdatedUnixMs: updatedUnixMs,
);

void main() {
  group('GrpcSessionRepository.mapSessionSummary · editDiff 映射', () {
    test('未携带 editDiff 时四个标量默认归零，copyWith 精准透传更新', () {
      final mapped = GrpcSessionRepository.mapSessionSummary(
        sessionv1.SessionSummary(sessionId: 'sess-empty', title: '空差异会话'),
        deviceId: 'dev-1',
      );
      expect(mapped.editDiffAdditions, 0);
      expect(mapped.editDiffDeletions, 0);
      expect(mapped.editDiffFiles, 0);
      expect(mapped.editDiffUpdatedUnixMs, 0);

      final copied = mapped.copyWith(
        editDiffAdditions: 12,
        editDiffDeletions: 4,
        editDiffFiles: 2,
        editDiffUpdatedUnixMs: 1798500000100,
      );
      expect(copied.editDiffAdditions, 12);
      expect(copied.editDiffDeletions, 4);
      expect(copied.editDiffFiles, 2);
      expect(copied.editDiffUpdatedUnixMs, 1798500000100);
    });

    test('正确映射非零活跃 editDiff 与核销归零带时间戳的 editDiff', () {
      final active = GrpcSessionRepository.mapSessionSummary(
        sessionv1.SessionSummary(
          sessionId: 'sess-active',
          title: '活跃修改',
          editDiff: commonpb.SessionEditDiffSummary(
            additions: 48,
            deletions: 12,
            filesChanged: 3,
            updatedUnixMs: Int64(1798500000000),
          ),
        ),
        deviceId: 'dev-1',
      );
      expect(active.editDiffAdditions, 48);
      expect(active.editDiffDeletions, 12);
      expect(active.editDiffFiles, 3);
      expect(active.editDiffUpdatedUnixMs, 1798500000000);

      final settled = GrpcSessionRepository.mapSessionSummary(
        sessionv1.SessionSummary(
          sessionId: 'sess-settled',
          title: '提交已核销',
          editDiff: commonpb.SessionEditDiffSummary(
            additions: 0,
            deletions: 0,
            filesChanged: 0,
            updatedUnixMs: Int64(1798500005000),
          ),
        ),
        deviceId: 'dev-1',
      );
      expect(settled.editDiffAdditions, 0);
      expect(settled.editDiffDeletions, 0);
      expect(settled.editDiffFiles, 0);
      expect(settled.editDiffUpdatedUnixMs, 1798500005000);
    });
  });

  group('SessionSummary · editDiff 单调防乱序原地更新与跨流合并', () {
    test('patchEditDiffInList 原地更新、拒绝旧时间戳、四元组未变返回原引用', () {
      final initial = <SessionSummary>[
        _seedSession(id: 'sess-1'),
        _seedSession(id: 'sess-2', additions: 5, deletions: 1, files: 1, updatedUnixMs: 500),
      ];

      final afterEdit = SessionSummary.patchEditDiffInList(
        initial,
        'sess-1',
        additions: 30,
        deletions: 7,
        files: 2,
        updatedUnixMs: 1000,
      );
      expect(identical(afterEdit, initial), isFalse);
      expect(afterEdit[0].editDiffAdditions, 30);
      expect(afterEdit[0].editDiffDeletions, 7);
      expect(afterEdit[0].editDiffFiles, 2);
      expect(afterEdit[0].editDiffUpdatedUnixMs, 1000);
      expect(identical(afterEdit[1], initial[1]), isTrue);

      // 相同四元组直接短路返回原列表引用，跳过无效状态拷贝。
      final sameTuple = SessionSummary.patchEditDiffInList(
        afterEdit,
        'sess-1',
        additions: 30,
        deletions: 7,
        files: 2,
        updatedUnixMs: 1000,
      );
      expect(identical(sameTuple, afterEdit), isTrue);

      // 提交核销归零保留新时间戳。
      final settled = SessionSummary.patchEditDiffInList(
        afterEdit,
        'sess-1',
        additions: 0,
        deletions: 0,
        files: 0,
        updatedUnixMs: 2000,
      );
      expect(settled[0].editDiffAdditions, 0);
      expect(settled[0].editDiffDeletions, 0);
      expect(settled[0].editDiffFiles, 0);
      expect(settled[0].editDiffUpdatedUnixMs, 2000);

      // 迟到旧包（updatedUnixMs < 2000）被单调守卫拦截，绝不复活脏差异。
      final stale = SessionSummary.patchEditDiffInList(
        settled,
        'sess-1',
        additions: 99,
        deletions: 44,
        files: 5,
        updatedUnixMs: 1500,
      );
      expect(identical(stale, settled), isTrue);
      expect(stale[0].editDiffAdditions, 0);
      expect(stale[0].editDiffUpdatedUnixMs, 2000);

      // 未知会话直接返回原引用。
      final missing = SessionSummary.patchEditDiffInList(
        settled,
        'sess-unknown',
        additions: 1,
        deletions: 0,
        files: 1,
        updatedUnixMs: 3000,
      );
      expect(identical(missing, settled), isTrue);
    });

    test('mergeEditDiffMonotonic 阻断旧 ListSessions 快照覆盖较新核销态并接纳更新快照', () {
      final current = <SessionSummary>[
        _seedSession(id: 'sess-1', additions: 0, deletions: 0, files: 0, updatedUnixMs: 2000),
        _seedSession(id: 'sess-2', additions: 10, deletions: 2, files: 1, updatedUnixMs: 1000),
      ];
      final incoming = <SessionSummary>[
        // 旧快照仍携带 ts=1200 的未核销数字，应保留 current 的 ts=2000 归零态。
        _seedSession(id: 'sess-1', additions: 48, deletions: 12, files: 3, updatedUnixMs: 1200),
        // 新快照携带 ts=1800，应直接采纳。
        _seedSession(id: 'sess-2', additions: 22, deletions: 5, files: 2, updatedUnixMs: 1800),
      ];

      final merged = SessionSummary.mergeEditDiffMonotonic(current, incoming);
      expect(merged[0].editDiffAdditions, 0);
      expect(merged[0].editDiffDeletions, 0);
      expect(merged[0].editDiffFiles, 0);
      expect(merged[0].editDiffUpdatedUnixMs, 2000);
      expect(merged[1].editDiffAdditions, 22);
      expect(merged[1].editDiffDeletions, 5);
      expect(merged[1].editDiffFiles, 2);
      expect(merged[1].editDiffUpdatedUnixMs, 1800);
    });
  });
}
