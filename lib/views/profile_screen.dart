import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_monday/constants/colors.dart';
import 'package:quiz_monday/models/session_model.dart';
import 'package:quiz_monday/models/user_model.dart';
import 'package:quiz_monday/utils/date_time_utils.dart';
import 'package:quiz_monday/views/login_screen.dart';
import 'package:quiz_monday/widgets/bottom_add_task_sheet.dart';

class ProfileScreen extends StatefulWidget {
  final User user;
  const new({super.key, required this.user});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String getUserInitials(String username) {
    final words = username.trim().split(" ");

    if (words.isEmpty) return '';

    return words.length == 1
        ? words[0][0].toUpperCase()
        : '${words[0][0]}${words[1][0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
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
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 10),
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Color(0xFFF2A93B),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Center(
                        child: Text(
                          getUserInitials(widget.user.name),
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 30,
                            fontWeight: FontWeight(700),
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      widget.user.name,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 30,
                        fontWeight: FontWeight(700),
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      widget.user.email,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 22,
                        fontWeight: FontWeight(500),
                        color: Colors.white.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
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
          SizedBox(height: 30),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: InkWell(
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen()),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  color: Color(0xFF3F3D9E),
                ),
                width: double.infinity,
                child: Center(
                  child: Text(
                    "Log Out",
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 16,
                      fontWeight: const FontWeight(500),
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
