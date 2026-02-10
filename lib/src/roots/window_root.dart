import 'package:desktop_state/src/roots/workspace_root.dart';
import 'package:desktop_state/fdsm/scopes/session_scope.dart';
import 'package:desktop_state/src/sessions/app_session.dart';
import 'package:desktop_state/src/sessions/window_session.dart';
import 'package:flutter/material.dart';

class WindowRoot extends StatefulWidget {
  const WindowRoot({super.key});

  @override
  State<WindowRoot> createState() => _WindowRootState();
}

class _WindowRootState extends State<WindowRoot> {
  late final windowSession;

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    windowSession = SessionScope.of<AppSession>(context).createWindow();
  }

  @override
  void dispose() {
    windowSession.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SessionScope<WindowSession>(
      session: windowSession,
      child: const WorkspaceRoot(),
    );
  }
}
