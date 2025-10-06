import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';

import 'package:flutter_project_template/database/database.dart';
import 'package:flutter_project_template/database/tables/todo_items_dao.dart';

Future<void> bind() async {
  await _bindShare();

  if (Platform.isAndroid) {
    await _bindAndroid();
  } else if (Platform.isIOS) {
    await _bindIOS();
  } else if (kIsWeb) {
    await _bindWeb();
  } else if (Platform.isMacOS) {
    await _bindMac();
  } else if (Platform.isWindows) {
    await _bindWindows();
  } else if (Platform.isLinux) {
    await _bindLinux();
  }

  // For testing purposes, you might want to call _bindTest()
  // await _bindTest();
}

Future<void> _bindShare() async {
  final db = GetIt.I.registerSingleton<AppDatabase>(AppDatabase());
  GetIt.I.registerSingleton<TodoItemsDao>(TodoItemsDao(db));
}

Future<void> _bindAndroid() async {}

Future<void> _bindIOS() async {}

Future<void> _bindWeb() async {}

Future<void> _bindMac() async {}

Future<void> _bindWindows() async {}

Future<void> _bindLinux() async {}
