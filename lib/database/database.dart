import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:path_provider/path_provider.dart';

import 'tables/todo_items.dart';

part 'database.g.dart';

@DriftDatabase(tables: [TodoItems])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(
        executor ??
            driftDatabase(
              name: 'my_database',
              native: const DriftNativeOptions(
                databaseDirectory: getApplicationSupportDirectory,
                shareAcrossIsolates: true,
                isolateDebugLog: String.fromEnvironment('logEnable') == 'true',
              ),
            ),
      );

  @override
  int get schemaVersion => 1;
}
