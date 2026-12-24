import 'package:flutter_riverpod/flutter_riverpod.dart';

class PageResult<T> {
  const PageResult(this.items, this.hasMore);
  final List<T> items;
  final bool hasMore;
}

class PagedState<T, F> {
  const PagedState({
    required this.filter,
    this.items = const [],
    this.page = 0,
    this.hasMore = true,
    this.loading = false,
    this.error,
  });

  final F filter;
  final List<T> items;
  final int page;
  final bool hasMore;
  final bool loading;
  final Object? error;

  PagedState<T, F> copyWith({
    List<T>? items,
    int? page,
    bool? hasMore,
    bool? loading,
    Object? error,
    bool clearError = false,
  }) =>
      PagedState(
        filter: filter,
        items: items ?? this.items,
        page: page ?? this.page,
        hasMore: hasMore ?? this.hasMore,
        loading: loading ?? this.loading,
        error: clearError ? null : (error ?? this.error),
      );
}

/// Paginated list with a filter. Filters are Dart records, so they compare by value.
abstract class PagedNotifier<T, F> extends Notifier<PagedState<T, F>> {
  F get initialFilter;

  Future<PageResult<T>> fetch(int page, F filter);

  @override
  PagedState<T, F> build() {
    Future.microtask(loadMore);
    return PagedState(filter: initialFilter);
  }

  Future<void> setFilter(F filter) async {
    if (filter == state.filter) return;
    state = PagedState(filter: filter);
    await loadMore();
  }

  Future<void> refresh() async {
    state = PagedState(filter: state.filter);
    await loadMore();
  }

  Future<void> loadMore() async {
    if (state.loading || !state.hasMore) return;
    final requested = state.filter;
    state = state.copyWith(loading: true, clearError: true);
    try {
      final result = await fetch(state.page + 1, requested);
      if (requested != state.filter) return; // filter changed meanwhile
      state = state.copyWith(
        items: [...state.items, ...result.items],
        page: state.page + 1,
        hasMore: result.hasMore,
        loading: false,
      );
    } catch (e) {
      if (requested != state.filter) return;
      state = state.copyWith(loading: false, error: e);
    }
  }
}
