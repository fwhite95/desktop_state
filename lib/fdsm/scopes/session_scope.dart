import 'package:flutter/material.dart';

class SessionScope<T> extends InheritedWidget {
  final T session;

  const SessionScope({super.key, required this.session, required super.child});

  static T of<T>(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<SessionScope<T>>();
    assert(scope != null, 'No SessionScope<$T> found in context');
    return scope!.session;
  }

  @override
  bool updateShouldNotify(covariant SessionScope<T> oldWidget) =>
      oldWidget.session != session;
}
