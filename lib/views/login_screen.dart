import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:quiz_monday/constants/colors.dart';
import 'package:quiz_monday/data/users.dart';
import 'package:quiz_monday/models/user_model.dart';
import 'package:quiz_monday/views/layout_screen.dart';
import 'package:quiz_monday/widgets/text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController(text: "aliseengar@gmail.com");
  final emailFocusNode = FocusNode();
  bool isLoading = false;
  final passwordController = TextEditingController(text: "ali12345");
  final passwordFocusNode = FocusNode();
  bool obscurePassword = true;
  String? loginError;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void login() async {
    setState(() {
      isLoading = true;
      loginError = null;
    });
    await Future.delayed(Duration(seconds: 5));
    setState(() {
      isLoading = false;
    });
    final email = emailController.text.trim().toLowerCase();
    final password = passwordController.text;
    User? user;
    for (final candidate in users) {
      if (candidate.email.toLowerCase() == email &&
          candidate.password == password) {
        user = candidate;
        break;
      }
    }

    if (user == null) {
      setState(() => loginError = 'Email or password is incorrect');
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LayoutScreen(user: user!)),
    );
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF3F3D9E), Color(0xFF6B5BD6), Color(0xFF8E7CF0)],
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            SizedBox(height: screenHeight * 0.1),
            Center(
              child: Container(
                // backgroundImage: AssetImage("assets/images/image.png"),
                decoration: BoxDecoration(
                  color: Color(0xFFFFFFFF).withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(50),
                ),
                width: 100,
                height: 100,
                child: Center(
                  child: Image.asset(
                    "assets/images/white_svg.png",
                    height: 50,
                    width: 50,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),
            Column(
              spacing: 1,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  "Welcome back",
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 35,
                    height: 1.0,
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Log in to sync your tasks across all your devices.",
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            Column(
              spacing: 4,
              crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CustomTextField(
                  focusNode: emailFocusNode,
                  prefixIcon: Icons.email_outlined,
                  controller: emailController,
                  hint: "Enter your email",
                  autoFocused: true,
                  minLines: 1,
                  maxLines: 1,
                ),
                const SizedBox(height: 5),
                CustomTextField(
                  focusNode: passwordFocusNode,
                  prefixIcon: Icons.lock_outline_rounded,
                  controller: passwordController,
                  hint: "Enter your password",
                  autoFocused: false,
                  minLines: 1,
                  isPassword: true,
                  maxLines: 1,
                ),
              ],
            ),
            const SizedBox(height: 7),
            if (loginError != null) ...[
              Text(loginError!, style: const TextStyle(color: Colors.red)),
            ],
            Row(
              children: [
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Forgot Password?",
                    style: GoogleFonts.plusJakartaSans(
                      color: Colors.white.withValues(alpha: 0.7),
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            InkWell(
              onTap: login,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Color(0xFFF2A93B),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                width: double.infinity,
                child: Center(
                  child: isLoading
                      ? Row(
                          spacing: 10,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircularProgressIndicator(
                              color: AppColors.darkBlueText,
                            ),
                            Text(
                              'Signing in',
                              style: GoogleFonts.plusJakartaSans(
                                color: AppColors.darkBlueText,
                                fontWeight: FontWeight.w600,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        )
                      : Text(
                          'Log in',
                          style: GoogleFonts.plusJakartaSans(
                            color: AppColors.darkBlueText,
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                          ),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "New here?",
                  style: GoogleFonts.plusJakartaSans(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
                TextButton(
                  style: TextButton.styleFrom(),
                  onPressed: () {},
                  child: Text(
                    "Create an account",
                    style: GoogleFonts.plusJakartaSans(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: screenHeight * 0.1),
          ],
        ),
      ),
    );
  }
}
