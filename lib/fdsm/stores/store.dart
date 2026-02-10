import 'package:desktop_state/fdsm/selectors/selector.dart';
import 'package:desktop_state/fdsm/selectors/selector_observer.dart';
import 'package:flutter/material.dart';

typedef StoreListener = void Function();

abstract class Store<S> {
  final List<StoreListener> _listeners = [];
  final List<SelectorObserver<S>> _selectorObservers = [];

  S get snapshot;

  void addListener(StoreListener listener) {
    _listeners.add(listener);
  }

  void removeListener(StoreListener listener) {
    _listeners.remove(listener);
  }

  @protected
  void notifyListeners() {
    for (final listener in List.of(_listeners)) {
      listener();
    }
  }

  /// Rgister a selector with a listener callback
  void observeSelector(
    Selector<S, Object?> selector,
    SelectorListener listener,
  ) {
    _selectorObservers.add(SelectorObserver(selector, listener));
    selector.update(snapshot);
  }

  /// Unregister a selector-listener pair
  void unobserveSelector(
    Selector<S, Object?> selector,
    SelectorListener listener,
  ) {
    _selectorObservers.removeWhere(
      (o) => o.selector == selector && o.listener == listener,
    );
  }

  @protected
  void notifySelectors() {
    for (final observer in List.of(_selectorObservers)) {
      final changed = observer.selector.update(snapshot);
      if (changed) {
        observer.listener();
      }
    }
  }

  void dispose() {
    _listeners.clear();
    _selectorObservers.clear();
  }
}
