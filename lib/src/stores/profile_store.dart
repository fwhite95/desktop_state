import 'package:desktop_state/fdsm/stores/store.dart';

class ProfileState {
  final String name;
  final String email;

  const ProfileState({required this.name, required this.email});
}

class ProfileStore extends Store<ProfileState> {
  final ProfileState _state = const ProfileState(
    name: 'Freddie',
    email: 'test@gmail.com',
  );

  @override
  ProfileState get snapshot => _state;
}
