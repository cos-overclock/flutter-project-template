import 'package:drift/drift.dart';

import '../database.dart';
import 'todo_items.dart';

part 'todo_items_dao.g.dart';

@DriftAccessor(tables: [TodoItems])
class TodoItemsDao extends DatabaseAccessor<AppDatabase>
    with _$TodoItemsDaoMixin {
  TodoItemsDao(super.db);

  Stream<List<TodoItem>> watchAll() => db.managers.todoItems.watch();
}
