// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supabase_branches_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(branchesRepository)
final branchesRepositoryProvider = BranchesRepositoryProvider._();

final class BranchesRepositoryProvider
    extends
        $FunctionalProvider<
          BranchesRepository,
          BranchesRepository,
          BranchesRepository
        >
    with $Provider<BranchesRepository> {
  BranchesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'branchesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$branchesRepositoryHash();

  @$internal
  @override
  $ProviderElement<BranchesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  BranchesRepository create(Ref ref) {
    return branchesRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(BranchesRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<BranchesRepository>(value),
    );
  }
}

String _$branchesRepositoryHash() =>
    r'5a7c7e5028dfcf889c5e0925d4d03a96ebe6f8f0';

@ProviderFor(branches)
final branchesProvider = BranchesProvider._();

final class BranchesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Branch>>,
          List<Branch>,
          FutureOr<List<Branch>>
        >
    with $FutureModifier<List<Branch>>, $FutureProvider<List<Branch>> {
  BranchesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'branchesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$branchesHash();

  @$internal
  @override
  $FutureProviderElement<List<Branch>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Branch>> create(Ref ref) {
    return branches(ref);
  }
}

String _$branchesHash() => r'e79ae4a3eea6a4d39251cc0bbca4b36b7bcde84b';
