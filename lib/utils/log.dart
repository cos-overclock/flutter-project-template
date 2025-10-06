import 'package:talker_flutter/talker_flutter.dart';

final talker = TalkerFlutter.init(
  settings: TalkerSettings(
    enabled: const bool.fromEnvironment('logEnable'),
    useHistory: const bool.fromEnvironment('logEnable'),
    useConsoleLogs: const bool.fromEnvironment('logEnable'),
  ),
);
