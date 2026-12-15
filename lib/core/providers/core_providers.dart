
import 'package:notice101/core/debug/debug_switch.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'core_providers.g.dart';

@Riverpod(keepAlive: true)
SharedPreferences sharedPrefs(Ref ref) =>
    throw UnimplementedError('Overridden in main()');

@Riverpod(keepAlive: true)
DebugSwitch debugSwitch(Ref ref) => DebugSwitch();
