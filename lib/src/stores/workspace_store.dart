import 'package:desktop_state/fdsm/stores/store.dart';

class WorkspaceState {
  final int openDocuments;
  final String? activeDocumentId;

  const WorkspaceState({
    required this.openDocuments,
    required this.activeDocumentId,
  });
}

class WorkspaceStore extends Store<WorkspaceState> {
  WorkspaceState _state = const WorkspaceState(
    openDocuments: 0,
    activeDocumentId: null,
  );

  @override
  WorkspaceState get snapshot => _state;

  WorkspaceStore() {
    print('[WorkspaceStore] created');
  }

  void openDocument() {
    _state = WorkspaceState(
      openDocuments: _state.openDocuments + 1,
      activeDocumentId: DateTime.now().toString(),
    );
    print('[WorkspaceStore] openDocument -> ${_state.openDocuments}');
    notifySelectors();
  }

  void dispose() {
    print('[WorkspaceStore] disposed');
    super.dispose();
  }
}
