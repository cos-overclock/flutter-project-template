import 'package:go_router/go_router.dart';
import 'package:talker_flutter/talker_flutter.dart';

import 'package:flutter_project_template/utils/log.dart';

import 'package:flutter_project_template/page/main_page/main_page.dart';
import 'package:flutter_project_template/page/detail_page/detail_page.dart';
import 'package:flutter_project_template/page/error_page/error_page.dart';

enum AppRoute {
  main('/'),
  detail('/detail'),
  log('/log');

  final String path;

  const AppRoute(this.path);
}

// GoRouter configuration
final router = GoRouter(
  initialLocation: AppRoute.main.path,
  observers: [TalkerRouteObserver(talker)],
  routes: [
    GoRoute(
      path: AppRoute.main.path,
      builder: (context, state) => const MainPage(),
    ),
    GoRoute(
      path: AppRoute.detail.path,
      builder: (context, state) => const DetailPage(),
    ),
    GoRoute(
      path: AppRoute.log.path,
      builder: (context, state) => TalkerScreen(talker: talker),
    ),
  ],
  errorBuilder: (context, state) =>
      ErrorPage(message: state.error?.message ?? 'Unknown error'),
);
