import 'package:talker_flutter/talker_flutter.dart';

final talker = TalkerFlutter.init(
  // TODO: Flavorに応じて切り替える
  settings: TalkerSettings(
    enabled: true,
    useHistory: true,
    maxHistoryItems: 1000,
    useConsoleLogs: true,
  ),
);
