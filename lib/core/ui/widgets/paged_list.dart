import 'dart:async';

import 'package:flutter/material.dart';

import '../../network/api_client.dart';
import '../l10n.dart';
import '../messenger.dart';
import 'states.dart';

/// Ro'yxatni tashqaridan yangilash uchun (saqlashdan keyin).
class PagedController extends ChangeNotifier {
  void refresh() => notifyListeners();
}

/// Sahifalab yuklanadigan ro'yxat: page va limit, pastga aylantirilganda
/// keyingi sahifa keladi, pastga tortib yangilanadi. To'rt holat:
/// yuklanmoqda, bo'sh, xato, ma'lumot.
class PagedListView<T> extends StatefulWidget {
  const PagedListView({
    super.key,
    required this.fetch,
    required this.itemBuilder,
    required this.emptyText,
    this.filterKey,
    this.controller,
    this.header,
    this.emptyActionLabel,
    this.onEmptyAction,
    this.groupOf,
    this.groupHeaderBuilder,
    this.padding = const EdgeInsets.fromLTRB(16, 8, 16, 104),
    this.separator = 10,
  });

  final Future<PageResult<T>> Function(int page) fetch;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final String emptyText;

  /// Filtr o'zgarsa ro'yxat boshidan yuklanadi.
  final Object? filterKey;
  final PagedController? controller;

  /// Ro'yxat ustidagi qo'zg'almas qism (masalan, jadval sarlavhasi).
  final Widget? header;
  final String? emptyActionLabel;
  final VoidCallback? onEmptyAction;

  /// Guruhlash (masalan, oy bo'yicha). Guruh o'zgarganda sarlavha qo'yiladi.
  final String Function(T item)? groupOf;
  final Widget Function(BuildContext context, String group)? groupHeaderBuilder;
  final EdgeInsetsGeometry padding;
  final double separator;

  @override
  State<PagedListView<T>> createState() => _PagedListViewState<T>();
}

class _PagedListViewState<T> extends State<PagedListView<T>> {
  final _items = <T>[];
  final _scroll = ScrollController();
  int _page = 0;
  bool _hasMore = true;
  bool _loading = false;
  Object? _error;

  /// Eski so'rov javobi yangi filtr ro'yxatiga aralashmasin.
  int _generation = 0;

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
    widget.controller?.addListener(_reload);
    unawaited(_loadNext());
  }

  @override
  void didUpdateWidget(covariant PagedListView<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller?.removeListener(_reload);
      widget.controller?.addListener(_reload);
    }
    if (oldWidget.filterKey != widget.filterKey) _reload();
  }

  @override
  void dispose() {
    widget.controller?.removeListener(_reload);
    _scroll.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!mounted || !_scroll.hasClients) return;
    final pos = _scroll.position;
    // Ro'yxat hali chizilmagan (yoki boshqa sahifaga o'tilgan) bo'lsa,
    // o'lchamlar yo'q — maxScrollExtent null tekshiruvida yiqiladi.
    if (!pos.hasContentDimensions || !pos.hasPixels) return;
    if (pos.pixels > pos.maxScrollExtent - 400) unawaited(_loadNext());
  }

  void _reload() {
    _generation++;
    setState(() {
      _items.clear();
      _page = 0;
      _hasMore = true;
      _loading = false;
      _error = null;
    });
    unawaited(_loadNext());
  }

  Future<void> _refresh() async {
    _generation++;
    final gen = _generation;
    try {
      final result = await widget.fetch(1);
      if (!mounted || gen != _generation) return;
      setState(() {
        _items
          ..clear()
          ..addAll(result.items);
        _page = 1;
        _hasMore = result.hasMore;
        _error = null;
      });
    } on Object catch (e) {
      if (!mounted) return;
      showMessage(failureText(context.l10n, e), isError: true);
    }
  }

  Future<void> _loadNext() async {
    if (_loading || !_hasMore) return;
    final gen = _generation;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final result = await widget.fetch(_page + 1);
      if (!mounted || gen != _generation) return;
      setState(() {
        _items.addAll(result.items);
        _page = result.page;
        _hasMore = result.hasMore && result.items.isNotEmpty;
        _loading = false;
      });
      // Ro'yxat ekrandan qisqa bo'lsa, aylantirish bo'lmaydi — keyingi
      // sahifani o'zimiz so'raymiz.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _onScroll();
      });
    } on Object catch (e) {
      if (!mounted || gen != _generation) return;
      setState(() {
        _error = e;
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final Widget body;
    if (_items.isEmpty && _loading) {
      body = const LoadingView();
    } else if (_items.isEmpty && _error != null) {
      body = ErrorView(error: _error!, onRetry: _reload);
    } else if (_items.isEmpty) {
      body = RefreshIndicator(
        onRefresh: _refresh,
        child: LayoutBuilder(
          builder: (context, c) => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            // minHeight: joy yetsa markazda, yetmasa (past ekran,
            // klaviatura) — sig'adi va scroll bo'ladi.
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: c.maxHeight),
              child: EmptyView(
                text: widget.emptyText,
                actionLabel: widget.emptyActionLabel,
                onAction: widget.onEmptyAction,
              ),
            ),
          ),
        ),
      );
    } else {
      body = RefreshIndicator(
        onRefresh: _refresh,
        child: ListView.builder(
          controller: _scroll,
          physics: const AlwaysScrollableScrollPhysics(),
          padding: widget.padding,
          itemCount: _items.length + 1,
          itemBuilder: _buildRow,
        ),
      );
    }
    if (widget.header == null) return body;
    return Column(
      children: [
        widget.header!,
        Expanded(child: body),
      ],
    );
  }

  Widget _buildRow(BuildContext context, int index) {
    if (index == _items.length) return _buildFooter(context);
    final item = _items[index];
    final child = Padding(
      padding: EdgeInsets.only(bottom: widget.separator),
      child: widget.itemBuilder(context, item),
    );
    final groupOf = widget.groupOf;
    final headerBuilder = widget.groupHeaderBuilder;
    if (groupOf == null || headerBuilder == null) return child;
    final group = groupOf(item);
    final isFirst = index == 0 || groupOf(_items[index - 1]) != group;
    if (!isFirst) return child;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [headerBuilder(context, group), child],
    );
  }

  Widget _buildFooter(BuildContext context) {
    if (_loading) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(child: CircularProgressIndicator()),
      );
    }
    if (_error != null) {
      return Center(
        child: TextButton.icon(
          onPressed: _loadNext,
          icon: const Icon(Icons.refresh),
          label: Text(context.l10n.retry),
        ),
      );
    }
    return const SizedBox(height: 8);
  }
}
