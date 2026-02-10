import 'package:flutter/material.dart';

typedef SessionFactory<T> = T Function(BuildContext context);
typedef SessionBuilder<T> = Widget Function(BuildContext context, T session);

abstract class SessionRoot<T> extends StatefulWidget {
  const SessionRoot({super.key});

  T createSession(BuildContext context);

  Widget buildWithSession(BuildContext context, T session);

  void disposeSession(T session) {}

  @override
  State<SessionRoot<T>> createState() => _SessionRootState<T>();
}

class _SessionRootState<T> extends State<SessionRoot<T>> {
  late final T _session;

  @override
  void initState() {
    super.initState();
    _session = widget.createSession(context);
  }

  @override
  void dispose() {
    widget.disposeSession(_session);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.buildWithSession(context, _session);
  }
}
