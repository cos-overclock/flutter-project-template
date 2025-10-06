import 'package:talker_flutter/talker_flutter.dart';

final talker = TalkerFlutter.init(
  settings: TalkerSettings(
    enabled: const String.fromEnvironment('logEnable') == 'true',
    useHistory: const String.fromEnvironment('logEnable') == 'true',
    useConsoleLogs: const String.fromEnvironment('logEnable') == 'true',
  ),
);
