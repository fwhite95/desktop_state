import 'package:desktop_state/src/stores/workspace_selectors.dart';
import 'package:desktop_state/src/stores/workspace_store.dart';

class WorkspaceSession {
  final WorkspaceStore store = WorkspaceStore();

  final activeDocumentSelector = ActiveDocumentSelector();
  final openDocumentCountSelector = OpenDocumentCountSelector();

  void dispose() {
    print('[WorkspaceSession] disposing');
    store.dispose();
    print('[WorkspaceSession] disposed');
  }
}
