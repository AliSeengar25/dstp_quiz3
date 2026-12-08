import 'package:quiz_monday/models/session_model.dart';

class User {
  String name;
  String email;
  String password;
  List<Session> userSessions;

  User({
    required this.name,
    required this.email,
    required this.password,
    List<Session>? userSessions,
  }) : userSessions = userSessions ?? [];
}
