import 'package:intl/intl.dart';
import 'package:quiz_monday/models/session_model.dart';

String formatDateTimeIntoTime(DateTime dateTime) {
  return DateFormat('h:mm a').format(dateTime);
}

String formatDay(DateTime dateTime) {
  return DateFormat('EEEE, MMMM d').format(dateTime);
}

String formatDateForDatePicker(DateTime dateTime) {
  DateTime rightNow = DateTime.now();
  if (dateTime.day == rightNow.day) {
    return "Today";
  }
  if (dateTime.day == rightNow.day + 1) {
    return "Tomorrow";
  }
  return DateFormat("dd/MM/yyyy").format(dateTime);
}

List<Session> getPendingSessions(List<Session> sessionList) {
  return sessionList.where((element) => element.status == "pending").toList();
}

String isMorningOrAfterNoon() {
  DateTime rightNow = DateTime.now();
  final period = DateFormat('a').format(rightNow);
  return period == "AM" ? "Morning" : "Evening";
}
