import 'package:desktop_state/src/sessions/window_session.dart';
import 'package:desktop_state/src/stores/profile_store.dart';

class AppSession {
  final ProfileStore profileStore = ProfileStore();
  
  AppSession() {
    print('[AppSession] created');
  }

  WindowSession createWindow() {
    return WindowSession();
  }

  void dispose() {
    print('[AppSession] disposed');
  }
}
