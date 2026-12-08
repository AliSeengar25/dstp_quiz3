import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_monday/constants/colors.dart';
import 'package:quiz_monday/models/user_model.dart';
import 'package:quiz_monday/views/profile_screen.dart';
import 'package:quiz_monday/views/sessions_screen.dart';

class LayoutScreen extends StatefulWidget {
  final User user;
  const new({super.key, required this.user});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  int currentIndex = 0;
  List<Widget> screens = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    screens.addAll([
      SessionsScreen(user: widget.user),
      ProfileScreen(user: widget.user),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        unselectedLabelStyle: GoogleFonts.plusJakartaSans(
          fontWeight: FontWeight(600),
        ),
        currentIndex: currentIndex,
        selectedLabelStyle: GoogleFonts.plusJakartaSans(
          color: AppColors.selectedItemPurple,
          fontWeight: FontWeight(600),
        ),
        selectedItemColor: AppColors.selectedItemPurple,
        type: BottomNavigationBarType.fixed,
        onTap: (value) {
          currentIndex = value;
          setState(() {});
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
