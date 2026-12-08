import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_monday/constants/colors.dart';
import 'package:quiz_monday/models/session_model.dart';
import 'package:quiz_monday/models/user_model.dart';
import 'package:quiz_monday/utils/date_time_utils.dart';
import 'package:quiz_monday/widgets/bottom_add_task_sheet.dart';

class SessionsScreen extends StatefulWidget {
  final User user;
  const new({super.key, required this.user});

  @override
  State<SessionsScreen> createState() => _SessionsScreenState();
}

class _SessionsScreenState extends State<SessionsScreen> {
  void openModalSheet() {
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      isDismissible: false,
      builder: (context) {
        return AddSessionSheet(
          onCreateSession: (Session newSession) {
            setState(() {
              widget.user.userSessions.add(newSession);
            });
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    String renderDesription(String? description) {
      if (description != null && description != "") {
        return description;
      }
      return "No description";
    }

    return Scaffold(
      backgroundColor: AppColors.backgroundGrey,
      body: ListView(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 28, horizontal: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFF3F3D9E),
                  Color(0xFF6B5BD6),
                  Color(0xFF8E7CF0),
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "StudyNest",
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontWeight: FontWeight(600),
                    fontSize: 13,
                  ),
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Hello, Ali!",
                        maxLines: 2,
                        style: GoogleFonts.plusJakartaSans(
                          color: Colors.white,
                          fontWeight: FontWeight(800),
                          fontSize: 22,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  "You have ${widget.user.userSessions.length} sessions planned!",
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontWeight: FontWeight(400),
                    fontSize: 13,
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  spacing: 10,
                  children: [
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 3,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            Text(
                              "${widget.user.userSessions.length}",
                              maxLines: 2,
                              style: GoogleFonts.plusJakartaSans(
                                color: AppColors.selectedItemPurple,

                                fontWeight: FontWeight(800),
                                fontSize: 22,
                              ),
                            ),
                            Text(
                              "Total",
                              maxLines: 2,
                              style: GoogleFonts.plusJakartaSans(
                                color: AppColors.selectedItemPurple,

                                fontWeight: FontWeight(600),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 3,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            Text(
                              "${getPendingSessions(widget.user.userSessions).length}",
                              maxLines: 2,
                              style: GoogleFonts.plusJakartaSans(
                                color: AppColors.selectedItemPurple,
                                fontWeight: FontWeight(800),
                                fontSize: 22,
                              ),
                            ),
                            Text(
                              "Pending",
                              maxLines: 2,
                              style: GoogleFonts.plusJakartaSans(
                                color: AppColors.selectedItemPurple,
                                fontWeight: FontWeight(600),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 3,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          color: Colors.white,
                        ),
                        child: Column(
                          children: [
                            Text(
                              "0",
                              maxLines: 2,
                              style: GoogleFonts.plusJakartaSans(
                                color: AppColors.selectedItemPurple,

                                fontWeight: FontWeight(800),
                                fontSize: 22,
                              ),
                            ),
                            Text(
                              "Done",
                              maxLines: 2,
                              style: GoogleFonts.plusJakartaSans(
                                color: AppColors.selectedItemPurple,

                                fontWeight: FontWeight(600),
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.fromLTRB(12, 12, 12, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Upcoming sessions",
                  style: GoogleFonts.plusJakartaSans(
                    color: AppColors.darkBlueText,
                    fontWeight: FontWeight(800),
                    fontSize: 22,
                  ),
                ),
                if (widget.user.userSessions.isNotEmpty) ...[
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: widget.user.userSessions.length,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Container(
                        margin: EdgeInsets.only(top: 10),
                        padding: EdgeInsets.symmetric(
                          vertical: 10,
                          horizontal: 14,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  widget.user.userSessions[index].title,
                                  style: GoogleFonts.plusJakartaSans(
                                    color: AppColors.darkBlueText,
                                    fontWeight: FontWeight(700),
                                    fontSize: 16,
                                  ),
                                ),
                                Spacer(),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 2,
                                    horizontal: 5,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: Color(0xFFFFF1D6),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Pending",
                                      style: GoogleFonts.plusJakartaSans(
                                        color: Color(0xFF7A4B00),
                                        fontWeight: FontWeight(700),
                                        fontSize: 10,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              renderDesription(
                                widget.user.userSessions[index].decription,
                              ),
                              style: GoogleFonts.plusJakartaSans(
                                color: AppColors.lightBlueText,
                                fontWeight: FontWeight(500),
                                fontSize: 13,
                              ),
                            ),
                            SizedBox(height: 3),
                            Row(
                              spacing: 10,
                              children: [
                                Row(
                                  spacing: 5,
                                  children: [
                                    Icon(
                                      Icons.calendar_today_outlined,
                                      color: AppColors.lightBlueText,
                                      size: 12,
                                    ),
                                    Text(
                                      formatDay(
                                        widget
                                            .user
                                            .userSessions[index]
                                            .dateTime,
                                      ),
                                      style: GoogleFonts.plusJakartaSans(
                                        color: AppColors.lightBlueText,
                                        fontWeight: FontWeight(500),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                                Row(
                                  spacing: 5,
                                  children: [
                                    Icon(
                                      Icons.timer_outlined,
                                      color: AppColors.lightBlueText,
                                      size: 12,
                                    ),
                                    Text(
                                      formatDateTimeIntoTime(
                                        widget
                                            .user
                                            .userSessions[index]
                                            .dateTime,
                                      ),
                                      style: GoogleFonts.plusJakartaSans(
                                        color: AppColors.lightBlueText,
                                        fontWeight: FontWeight(500),
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ] else ...[
                  SizedBox(height: 50),
                  Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          // foregroundImage: AssetImage("assets/images/SVG.png"),
                          backgroundColor: Color(0xFFECEBFA),
                          radius: 60,
                          child: Image.asset(
                            "assets/images/SVG.png",
                            width: 70,
                            height: 70,
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "No study sessions yet!",
                          style: GoogleFonts.plusJakartaSans(
                            color: AppColors.darkBlueText,
                            fontWeight: FontWeight(800),
                            fontSize: 20,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Tap the + button to plan your first session.",
                          style: GoogleFonts.plusJakartaSans(
                            color: AppColors.lightBlueText,
                            fontWeight: FontWeight(500),
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: openModalSheet,
        backgroundColor: Color(0xFFF2A93B),
        shape: const CircleBorder(),
        child: Icon(Icons.add_outlined, color: AppColors.darkBlueText),
      ),
    );
  }
}
