import 'package:desktop_state/fdsm/stores/store.dart';
import 'package:flutter/material.dart';

typedef StoreWidgetBuilder = Widget Function(BuildContext context);

class StoreBuilder<T extends Store<Object?>> extends StatefulWidget {
  final T store;
  final StoreWidgetBuilder builder;

  const StoreBuilder({super.key, required this.store, required this.builder});

  @override
  State<StatefulWidget> createState() => _StoreBuilderState<T>();
}

class _StoreBuilderState<T extends Store> extends State<StoreBuilder<T>> {
  void _onStoreChanged() {
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    widget.store.addListener(_onStoreChanged);
  }

  @override
  void didUpdateWidget(covariant StoreBuilder<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.store != widget.store) {
      oldWidget.store.removeListener(_onStoreChanged);
      widget.store.addListener(_onStoreChanged);
    }
  }

  @override
  void dispose() {
    widget.store.removeListener(_onStoreChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context);
  }
}
