import 'package:desktop_state/fdsm/scopes/session_scope.dart';
import 'package:desktop_state/src/sessions/app_session.dart';
import 'package:desktop_state/src/sessions/workspace_session.dart';
import 'package:desktop_state/src/stores/workspace_store.dart';
import 'package:desktop_state/fdsm/builders/selector_builder.dart';
import 'package:flutter/material.dart';

class WorkspaceView extends StatelessWidget {
  final WorkspaceSession session;

  const WorkspaceView({super.key, required this.session});

  @override
  Widget build(BuildContext context) {
    final profile = SessionScope.of<AppSession>(context).profileStore.snapshot;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          session.store.openDocument();
        },
        child: Icon(Icons.add),
      ),
      body: Row(
        children: [
          // Sidebar: recently opened
          SizedBox(
            width: 240,
            child: SelectorBuilder<WorkspaceState, int>(
              store: session.store,
              selector: session.openDocumentCountSelector,
              builder: (context, count) {
                return _RecentlyOpenedList(documentCount: count);
              },
            ),
          ),

          // Main editor area
          Expanded(
            child: SelectorBuilder<WorkspaceState, String?>(
              store: session.store,
              selector: session.activeDocumentSelector,
              builder: (context, activeDocumentId) {
                if (activeDocumentId == null) {
                  return const _EmptyWorkspace();
                }

                return _DocumentEditor(documentId: activeDocumentId);
              },
            ),
          ),
          Spacer(),
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                border: Border(left: BorderSide()),
                color: Colors.blueGrey,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 8.0,
                children: [
                  Text('Name: ${profile.name}'),
                  Divider(
                    indent: 8,
                    endIndent: 8,
                  ),
                  Text('Email: ${profile.email}'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecentlyOpenedList extends StatelessWidget {
  final int documentCount;

  const _RecentlyOpenedList({required this.documentCount});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text('Recently Opened'),
        Text('Open documents: $documentCount'),
      ],
    );
  }
}

class _DocumentEditor extends StatelessWidget {
  final String documentId;

  const _DocumentEditor({required this.documentId});

  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Editing document: $documentId'));
  }
}

class _EmptyWorkspace extends StatelessWidget {
  const _EmptyWorkspace();

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('No document open'));
  }
}
