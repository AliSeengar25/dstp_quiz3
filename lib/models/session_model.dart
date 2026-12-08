class Session {
  String title;
  String? decription;
  DateTime dateTime;
  String status = "pending";

  Session({required this.title, this.decription, required this.dateTime});
}
