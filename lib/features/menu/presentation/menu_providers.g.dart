// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'menu_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(categories)
final categoriesProvider = CategoriesProvider._();

final class CategoriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Category>>,
          List<Category>,
          FutureOr<List<Category>>
        >
    with $FutureModifier<List<Category>>, $FutureProvider<List<Category>> {
  CategoriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categoriesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categoriesHash();

  @$internal
  @override
  $FutureProviderElement<List<Category>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Category>> create(Ref ref) {
    return categories(ref);
  }
}

String _$categoriesHash() => r'd501e3ec7bb3a07357c5397b70ba658d5f39d786';

@ProviderFor(featuredProducts)
final featuredProductsProvider = FeaturedProductsProvider._();

final class FeaturedProductsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Product>>,
          List<Product>,
          FutureOr<List<Product>>
        >
    with $FutureModifier<List<Product>>, $FutureProvider<List<Product>> {
  FeaturedProductsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'featuredProductsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$featuredProductsHash();

  @$internal
  @override
  $FutureProviderElement<List<Product>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Product>> create(Ref ref) {
    return featuredProducts(ref);
  }
}

String _$featuredProductsHash() => r'a61f34e7f9b712f0daba632c913f648fa3997350';

/// What the menu screen is showing: a category and/or a search query.

@ProviderFor(MenuFilter)
final menuFilterProvider = MenuFilterProvider._();

/// What the menu screen is showing: a category and/or a search query.
final class MenuFilterProvider
    extends $NotifierProvider<MenuFilter, MenuFilterState> {
  /// What the menu screen is showing: a category and/or a search query.
  MenuFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'menuFilterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$menuFilterHash();

  @$internal
  @override
  MenuFilter create() => MenuFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MenuFilterState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MenuFilterState>(value),
    );
  }
}

String _$menuFilterHash() => r'8ffa6c3f501b78686eedec4d06280102a306db76';

/// What the menu screen is showing: a category and/or a search query.

abstract class _$MenuFilter extends $Notifier<MenuFilterState> {
  MenuFilterState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<MenuFilterState, MenuFilterState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MenuFilterState, MenuFilterState>,
              MenuFilterState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(menuProducts)
final menuProductsProvider = MenuProductsProvider._();

final class MenuProductsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Product>>,
          List<Product>,
          FutureOr<List<Product>>
        >
    with $FutureModifier<List<Product>>, $FutureProvider<List<Product>> {
  MenuProductsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'menuProductsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$menuProductsHash();

  @$internal
  @override
  $FutureProviderElement<List<Product>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Product>> create(Ref ref) {
    return menuProducts(ref);
  }
}

String _$menuProductsHash() => r'f485b0fba81b90373d0c849b6fc37bce3e6a3560';
