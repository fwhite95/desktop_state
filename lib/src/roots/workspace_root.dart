import 'package:desktop_state/fdsm/roots/session_root.dart';
import 'package:desktop_state/src/sessions/workspace_session.dart';
import 'package:desktop_state/src/views/workspace_view.dart';
import 'package:flutter/material.dart';

class WorkspaceRoot extends SessionRoot<WorkspaceSession> {
  const WorkspaceRoot({super.key});

  @override
  Widget buildWithSession(BuildContext context, WorkspaceSession session) {
    return WorkspaceView(session: session);
  }

  @override
  WorkspaceSession createSession(BuildContext context) {
    return WorkspaceSession();
  }

  @override
  void disposeSession(WorkspaceSession session) {
    session.dispose();
  }
}
