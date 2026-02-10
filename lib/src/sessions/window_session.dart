import 'workspace_session.dart';

class WindowSession {
  WindowSession() {
    print('[WindowSession] created');
  }

  WorkspaceSession createWorkspace() {
    return WorkspaceSession();
  }

  void dispose() {
    print('[WindowSession] disposed');
  }
}
