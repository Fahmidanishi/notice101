// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'core_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sharedPrefs)
const sharedPrefsProvider = SharedPrefsProvider._();

final class SharedPrefsProvider
    extends
        $FunctionalProvider<
          SharedPreferences,
          SharedPreferences,
          SharedPreferences
        >
    with $Provider<SharedPreferences> {
  const SharedPrefsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPrefsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPrefsHash();

  @$internal
  @override
  $ProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferences create(Ref ref) {
    return sharedPrefs(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferences>(value),
    );
  }
}

String _$sharedPrefsHash() => r'3b1c76acba8a7dabdbb9e21561df3cd324135ac6';

@ProviderFor(debugSwitch)
const debugSwitchProvider = DebugSwitchProvider._();

final class DebugSwitchProvider
    extends $FunctionalProvider<DebugSwitch, DebugSwitch, DebugSwitch>
    with $Provider<DebugSwitch> {
  const DebugSwitchProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugSwitchProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugSwitchHash();

  @$internal
  @override
  $ProviderElement<DebugSwitch> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DebugSwitch create(Ref ref) {
    return debugSwitch(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugSwitch value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugSwitch>(value),
    );
  }
}

String _$debugSwitchHash() => r'0d9ee654927aca8823f4542ca80c99e2a23a93aa';
