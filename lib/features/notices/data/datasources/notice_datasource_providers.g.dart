// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_datasource_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(mockApiDebugController)
final mockApiDebugControllerProvider = MockApiDebugControllerProvider._();

final class MockApiDebugControllerProvider
    extends
        $FunctionalProvider<
          MockApiDebugController,
          MockApiDebugController,
          MockApiDebugController
        >
    with $Provider<MockApiDebugController> {
  MockApiDebugControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockApiDebugControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockApiDebugControllerHash();

  @$internal
  @override
  $ProviderElement<MockApiDebugController> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MockApiDebugController create(Ref ref) {
    return mockApiDebugController(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockApiDebugController value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockApiDebugController>(value),
    );
  }
}

String _$mockApiDebugControllerHash() =>
    r'e3c39eb47f4813b2d6a5167d0e58c72f544882bc';
