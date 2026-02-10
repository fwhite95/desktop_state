import 'package:desktop_state/fdsm/fdsm.dart';
import 'package:desktop_state/src/roots/window_root.dart';
import 'package:desktop_state/src/sessions/app_session.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  final AppSession appSession;

  const MyApp({super.key, required this.appSession});

  @override
  Widget build(BuildContext context) {
    return SessionScope<AppSession>(
      session: appSession,
      child: MaterialApp(home: const WindowRoot()),
    );
  }
}
