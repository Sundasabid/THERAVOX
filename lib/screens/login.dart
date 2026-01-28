import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:gradient_borders/input_borders/gradient_outline_input_border.dart';
import 'package:gradient_textfield/gradient_textfield.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:theravoxprofile/screens/signup.dart';
import 'package:theravoxprofile/first.dart';
import 'package:theravoxprofile/pages/homePage.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool obscurepassword = true;
  bool rememberMe = false; // Step 1: Remember Me variable added

  // FORGET PASSWORD FUNCTION
  void showForgotPasswordDialog(BuildContext context) {
    final TextEditingController dialogEmailController = TextEditingController(); // Use a local controller for the dialog

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reset Password'),
        content: TextField(
          controller: dialogEmailController,
          decoration: const InputDecoration(
            hintText: 'Enter your email',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // Close dialog
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              String email = dialogEmailController.text.trim();

              if (email.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please enter your email')),
                );
                return;
              }

              try {
                await FirebaseAuth.instance.sendPasswordResetEmail(email: email);

                Navigator.pop(context); // Close dialog

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Reset email sent! Check your inbox.')),
                );
              } on FirebaseAuthException catch (e) {
                Navigator.pop(context); // Close dialog even on error
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(e.message ?? 'Error sending email')),
                );
              }
            },
            child: const Text('Send'),
          ),
        ],
      ),
    );
  }

  // REMEMBER ME FUNCTIONS
  @override
  void initState() {
    super.initState();
    loadUserEmailPassword();
  }

  // Step 2: Function to load saved email/password if rememberMe true
  void loadUserEmailPassword() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool savedRememberMe = prefs.getBool('remember_me') ?? false;
    if (savedRememberMe) {
      setState(() {
        rememberMe = true;
        emailController.text = prefs.getString('email') ?? '';
        passwordController.text = prefs.getString('password') ?? '';
      });
    }
  }

  // Step 3: Function to save or clear saved email/password
  Future<void> handleRememberMe() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    if (rememberMe) {
      await prefs.setBool('remember_me', true);
      await prefs.setString('email', emailController.text);
      await prefs.setString('password', passwordController.text);
    } else {
      await prefs.setBool('remember_me', false);
      await prefs.remove('email');
      await prefs.remove('password');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF3E1E68), Color(0xFF9D50BB)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            const SizedBox(
              height: 20,
            ),
            Center(child: Text("THERAVOX", style: GoogleFonts.almarai(fontSize: 30, color: Colors.white60, fontWeight: FontWeight.bold),)),
            const SizedBox(
              height: 180,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 90),
              child: TextField(
                controller: emailController,
                style: const TextStyle(color: Colors.white),
                cursorColor: Colors.white,
                decoration: InputDecoration(

                  hintText: "Email Address",
                  hintStyle: const TextStyle(fontSize: 14, color: Colors.white60),
                  border: GradientOutlineInputBorder(
                      gradient: const LinearGradient(
                          colors: [Color(0xFF3C1A5D), Color(0xffFF00FF)]),
                      borderRadius: BorderRadius.circular(22.0),
                      width: 2.5),
                  prefixIcon: const Icon(
                    Icons.email_sharp,
                    color: Colors.white60,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 90),
              child: TextField(
                controller: passwordController,
                obscureText: obscurepassword,
                style: const TextStyle(color: Colors.white),
                cursorColor: Colors.white,
                decoration: InputDecoration(
                  hintText: "Password",
                  hintStyle: const TextStyle(color: Colors.white60, fontSize: 14),
                  border: GradientOutlineInputBorder(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF3C1A5D), Color(0xffFF00FF)],
                    ),
                    borderRadius: BorderRadius.circular(22.0),
                    width: 2.5,
                  ),
                  prefixIcon: const Icon(
                    Icons.lock_rounded,
                    color: Colors.white60,
                  ),
                  suffixIcon: InkWell(
                      onTap: () {
                        setState(() {
                          obscurepassword = !obscurepassword;
                        });
                      },
                      child: Icon(
                        obscurepassword ? Icons.visibility_off_rounded : Icons.visibility_rounded, // Toggle icon
                        color: Colors.white60,
                      )),
                ),
              ),
            ),

            // Step 4: Remember Me Checkbox
            Padding(
              padding: const EdgeInsets.fromLTRB(90, 10, 90, 0),
              child: Row(
                children: [
                  Checkbox(
                    value: rememberMe,
                    onChanged: (value) {
                      setState(() {
                        rememberMe = value ?? false;
                      });
                    },
                    checkColor: Colors.white,
                    activeColor: Colors.purple,
                  ),
                  const Text(
                    "Remember Me",
                    style: TextStyle(color: Colors.white),
                  )
                ],
              ),
            ),

            Padding(
                padding: const EdgeInsets.fromLTRB(0, 3, 40, 0),
                child: Align(
                    alignment: Alignment.bottomRight,
                    child: InkWell(
                        onTap: () {
                          showForgotPasswordDialog(context);
                        },
                        child: const Text(
                          "Forgot password?",
                          style: TextStyle(fontSize: 15, color: Colors.white),
                        )))),

            const SizedBox(height: 6),

            InkWell(
              onTap: () async {
                // User ke email aur password ko lena
                String userEmail = emailController.text.trim();
                String userPassword = passwordController.text.trim();

                if (userEmail.isEmpty || userPassword.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar( // Added const for performance
                      content: Text(
                        'Please enter both email and password',
                        style: TextStyle(color: Colors.white),
                      ),
                      backgroundColor: Colors.red,
                    ),
                  );
                  return;
                }

                try {
                  UserCredential userCredential = await FirebaseAuth.instance
                      .signInWithEmailAndPassword(
                    email: userEmail,
                    password: userPassword,
                  );

                  User? user = userCredential.user;

                  if (user != null && user.emailVerified) {
                    // Step 5: Save or clear credentials based on checkbox
                    await handleRememberMe();

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Login successful!'),
                        backgroundColor: Colors.green,
                      ),
                    );


                    if (mounted) {
                      Navigator.pushReplacement(context,
                          MaterialPageRoute(builder: (context) => tHeravox()));
                    }
                  } else {
                    await FirebaseAuth.instance.signOut();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:
                        Text('Please verify your email before logging in.'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                } on FirebaseAuthException catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(e.message ?? 'Login failed'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 90),
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.white, Colors.white],
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Center(
                    child: Text(
                      "LOGIN",
                      style: TextStyle(color: Colors.purple, fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 8),

            Padding(
                padding: const EdgeInsets.fromLTRB(0, 3, 0, 0),
                child: Align(
                    alignment: Alignment.center,
                    child: InkWell(
                        onTap: () {
                          Navigator.of(context).push(PageRouteBuilder(
                            pageBuilder: (context, animation, secondaryAnimation) =>
                            const signup(),
                            transitionsBuilder: (context, animation, secondaryAnimation, child) {
                              const begin = Offset(1.0, 0.0);
                              const end = Offset.zero;
                              var tween = Tween(begin: begin, end: end)
                                  .chain(CurveTween(curve: Curves.easeInOut));

                              return SlideTransition(
                                position: animation.drive(tween),
                                child: child,
                              );
                            },
                          ));
                          print("Navigate to Register Screen");
                        },
                        child: const Text(
                          "Don't have an account? Register",
                          style: TextStyle(fontSize: 15, color: Colors.white),
                        )))),
          ],
        ),
      ),
    );
  }
}