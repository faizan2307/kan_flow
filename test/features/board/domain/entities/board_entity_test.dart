import 'package:flutter_test/flutter_test.dart';
import 'package:kan_flow/features/board/domain/entities/board_entity.dart';
import 'package:kan_flow/features/board/domain/entities/task_entity.dart';

import '../../../../helpers/fixtures.dart';

void main() {
  group('ColumnEntity.orderIndexForInsertAt', () {
    test('an empty column returns 1.0', () {
      final column = makeColumn(tasks: const []);
      expect(column.orderIndexForInsertAt(0), 1.0);
    });

    test('inserting at the top goes below the first task', () {
      final column = makeColumn(tasks: [
        makeTask(id: 't1', orderIndex: 2.0),
        makeTask(id: 't2', orderIndex: 3.0),
      ]);
      expect(column.orderIndexForInsertAt(0), 1.0);
    });

    test('inserting at the bottom goes above the last task', () {
      final column = makeColumn(tasks: [
        makeTask(id: 't1', orderIndex: 1.0),
        makeTask(id: 't2', orderIndex: 2.0),
      ]);
      expect(column.orderIndexForInsertAt(2), 3.0);
    });

    test('inserting between two tasks takes the midpoint', () {
      final column = makeColumn(tasks: [
        makeTask(id: 't1', orderIndex: 1.0),
        makeTask(id: 't2', orderIndex: 3.0),
      ]);
      expect(column.orderIndexForInsertAt(1), 2.0);
    });
  });

  group('ColumnEntity.isAtCapacity', () {
    test('no limit -> never at capacity', () {
      final column = makeColumn(
        taskLimit: null,
        tasks: [makeTask(), makeTask(id: 't2')],
      );
      expect(column.isAtCapacity, false);
    });

    test('task count reaching the limit -> at capacity', () {
      final column = makeColumn(
        taskLimit: 1,
        tasks: [makeTask()],
      );
      expect(column.isAtCapacity, true);
    });
  });

  group('BoardEntity', () {
    test('findTask locates a task across any column', () {
      final board = makeStandardBoard();
      expect(board.findTask('task-4')?.columnId, 'col-progress');
      expect(board.findTask('missing'), isNull);
    });

    test('finalColumn is the rightmost column by orderIndex', () {
      final board = makeStandardBoard();
      expect(board.finalColumn?.id, 'col-done');
    });

    test('overdueTasks excludes tasks already in the final column', () {
      final overdue = DateTime.now().subtract(const Duration(days: 1));
      final board = BoardEntity(
        projectId: 'project-1',
        columns: [
          makeColumn(
            id: 'col-todo',
            orderIndex: 1.0,
            tasks: [makeTask(id: 't1', dueDate: overdue)],
          ),
          makeColumn(
            id: 'col-done',
            orderIndex: 2.0,
            tasks: [
              makeTask(id: 't2', columnId: 'col-done', dueDate: overdue),
            ],
          ),
        ],
      );

      expect(board.overdueTasks.map((t) => t.id), ['t1']);
    });

    test('completionPercentage is the share of tasks in the final column',
        () {
      final board = makeStandardBoard();
      // 4 tasks total, none in col-done (the final column).
      expect(board.completionPercentage, 0);
    });

    test('tasksAssignedTo filters across all columns', () {
      final board = BoardEntity(
        projectId: 'project-1',
        columns: [
          makeColumn(tasks: [
            makeTask(id: 't1', assignedToId: 'user-a'),
            makeTask(id: 't2', assignedToId: 'user-b'),
          ]),
        ],
      );
      expect(board.tasksAssignedTo('user-a').map((t) => t.id), ['t1']);
    });
  });

  group('TaskEntity', () {
    test('isPastDue is true only once the due date has passed', () {
      final future = DateTime.now().add(const Duration(days: 1));
      final past = DateTime.now().subtract(const Duration(days: 1));
      expect(makeTask(dueDate: future).isPastDue, false);
      expect(makeTask(dueDate: past).isPastDue, true);
      expect(makeTask(dueDate: null).isPastDue, false);
    });

    test('needsAttention is true for critical priority even if not due',
        () {
      final task = makeTask(priority: TaskPriority.critical);
      expect(task.needsAttention, true);
    });
  });
}
