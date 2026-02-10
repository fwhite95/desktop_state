import 'package:desktop_state/src/app.dart';
import 'package:desktop_state/src/sessions/app_session.dart';
import 'package:flutter/material.dart';

void main() {
  final appSession = AppSession();
  runApp(MyApp(appSession: appSession));
}


