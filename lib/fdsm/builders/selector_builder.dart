import 'package:desktop_state/fdsm/selectors/selector.dart';
import 'package:desktop_state/fdsm/stores/store.dart';
import 'package:flutter/material.dart';

class SelectorBuilder<S, T> extends StatefulWidget {
  final Store<S> store;
  final Selector<S, T> selector;
  final Widget Function(BuildContext context, T value) builder;

  const SelectorBuilder({
    super.key,
    required this.store,
    required this.selector,
    required this.builder,
  });

  @override
  State<SelectorBuilder<S, T>> createState() => _SelectorBuilderState<S, T>();
}

class _SelectorBuilderState<S, T> extends State<SelectorBuilder<S, T>> {
  @override
  void initState() {
    super.initState();
    widget.store.observeSelector(widget.selector, _onChanged);
  }

  @override
  void didUpdateWidget(covariant SelectorBuilder<S, T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selector != widget.selector) {
      oldWidget.store.unobserveSelector(oldWidget.selector, _onChanged);
      widget.store.observeSelector(widget.selector, _onChanged);
    }
  }

  @override
  void dispose() {
    widget.store.unobserveSelector(widget.selector, _onChanged);
    super.dispose();
  }

  void _onChanged() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return widget.builder(context, widget.selector.value as T);
  }
}
