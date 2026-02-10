import 'package:desktop_state/fdsm/selectors/selector.dart';
import 'package:desktop_state/src/stores/workspace_store.dart';

class ActiveDocumentSelector extends Selector<WorkspaceState, String?> {
  @override
  String? select(WorkspaceState state) {
    return state.activeDocumentId;
  }
}

class OpenDocumentCountSelector extends Selector<WorkspaceState, int> {
  @override
  int select(WorkspaceState state) {
    return state.openDocuments;
  }
}
