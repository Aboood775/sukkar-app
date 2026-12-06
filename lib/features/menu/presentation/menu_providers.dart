import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/supabase_menu_repository.dart';
import '../domain/entities.dart';

part 'menu_providers.freezed.dart';
part 'menu_providers.g.dart';

@Riverpod(keepAlive: true)
Future<List<Category>> categories(Ref ref) => ref.watch(menuRepositoryProvider).fetchCategories();

@riverpod
Future<List<Product>> featuredProducts(Ref ref) => ref.watch(menuRepositoryProvider).fetchFeatured();

@freezed
abstract class MenuFilterState with _$MenuFilterState {
  const factory MenuFilterState({String? categoryId, @Default('') String query}) = _MenuFilterState;
}

/// What the menu screen is showing: a category and/or a search query.
@Riverpod(keepAlive: true)
class MenuFilter extends _$MenuFilter {
  @override
  MenuFilterState build() => const MenuFilterState();

  /// `null` shows all categories.
  void selectCategory(String? categoryId) => state = state.copyWith(categoryId: categoryId);

  void setQuery(String query) => state = state.copyWith(query: query.trim());
}

const searchDebounce = Duration(milliseconds: 350);

@riverpod
Future<List<Product>> menuProducts(Ref ref) async {
  final filter = ref.watch(menuFilterProvider);

  // Debounce typing: if the filter changes again before the delay ends, this
  // provider is rebuilt and the stale request is dropped.
  if (filter.query.isNotEmpty) {
    var cancelled = false;
    ref.onDispose(() => cancelled = true);
    await Future<void>.delayed(searchDebounce);
    if (cancelled) throw StateError('superseded');
  }

  return ref.watch(menuRepositoryProvider).fetchProducts(
        categoryId: filter.categoryId,
        query: filter.query,
      );
}
