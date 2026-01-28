import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:gradient_borders/input_borders/gradient_outline_input_border.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:theravoxprofile/screens/login.dart';

class signup extends StatefulWidget {
  const signup({super.key});

  @override
  State<signup> createState() => _signupState();
}

class _signupState extends State<signup> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool obscurepassword = true;

  // @override
  // void dispose() {
  //   nameController.dispose();
  //   emailController.dispose();
  //   passwordController.dispose();
  //   super.dispose();
  // }
  //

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

      child: Stack(
        children: [
          Column(
            children: [
              const SizedBox(height: 20),
              Center(
                child: Text(
                  "THERAVOX",
                  style: GoogleFonts.almarai(
                    fontSize: 30,
                    color: Colors.white60,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 150),
              // Name
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 90),
                child: TextField(
                  controller: nameController,
                  style: const TextStyle(color: Colors.white),
                  cursorColor: Colors.white,
                  decoration: InputDecoration(
                    hintText: "Full Name",
                    hintStyle: const TextStyle(fontSize: 14, color: Colors.white60),
                    border: GradientOutlineInputBorder(
                      gradient: const LinearGradient(
                          colors: [Color(0xFF3C1A5D), Color(0xffFF00FF)]),
                      borderRadius: BorderRadius.circular(22.0),
                      width: 2.5,
                    ),
                    prefixIcon: const Icon(Icons.perm_identity, color: Colors.white60),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Email
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 90),
                child: TextField(
                  controller: emailController,
                  style: const TextStyle(color: Colors.white),
                  cursorColor: Colors.white,
                  decoration: InputDecoration(
                    hintText: "Email Address",
                    hintStyle: const TextStyle(color: Colors.white60, fontSize: 14),
                    border: GradientOutlineInputBorder(
                      gradient: const LinearGradient(
                          colors: [Color(0xFF3C1A5D), Color(0xffFF00FF)]),
                      borderRadius: BorderRadius.circular(22.0),
                      width: 2.5,
                    ),
                    prefixIcon: const Icon(Icons.email, color: Colors.white60),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Password
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 90),
                child: TextField(
                  controller: passwordController,
                  obscureText: obscurepassword,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  cursorColor: Colors.white,
                  cursorHeight: 25,
                  decoration: InputDecoration(
                    hintText: "Password",
                    hintStyle: const TextStyle(color: Colors.white60, fontSize: 14),
                    border: GradientOutlineInputBorder(
                      gradient: const LinearGradient(
                          colors: [Color(0xFF3C1A5D), Color(0xffFF00FF)]),
                      borderRadius: BorderRadius.circular(22.0),
                      width: 2.5,
                    ),
                    prefixIcon: const Icon(Icons.lock_rounded, color: Colors.white60),
                    suffixIcon: InkWell(
                      onTap: () {
                        setState(() {
                          obscurepassword = !obscurepassword;
                        });
                      },
                        child: Icon(
                          obscurepassword ? Icons.visibility_off_rounded : Icons.visibility_rounded, // Toggle icon
                          color: Colors.white60,
                        )
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Email/Password Signup Button
              InkWell(
                onTap: () async {
                  try {
                    UserCredential userCredential = await FirebaseAuth.instance
                        .createUserWithEmailAndPassword(
                      email: emailController.text.trim(),
                      password: passwordController.text.trim(),
                    );

                    await FirebaseAuth.instance.currentUser?.sendEmailVerification();
                    await FirebaseAuth.instance.signOut();

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'A verification email has been sent.',
                          style: TextStyle(color: Colors.white),
                        ),
                        backgroundColor: Colors.green,
                      ),
                    );
                  } on FirebaseAuthException catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(e.message ?? 'Signup failed.'),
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
                      child: Text("SIGNUP",
                          style: TextStyle(color: Colors.purple, fontSize: 15, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              // Login Link
              Padding(
                padding: const EdgeInsets.fromLTRB(29, 0, 40, 0),
                child: Align(
                  alignment: Alignment.center,
                  child: InkWell(
                    onTap: () {
                      Navigator.of(context).push(PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                        const login(),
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
                    },
                    child: const Text("Already have an account? Login",
                        style: TextStyle(fontSize: 15, color: Colors.white)),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: const [
                  Expanded(child: Divider(indent: 50)),
                  Text("  OR  ", style: TextStyle(color: Colors.white60)),
                  Expanded(child: Divider(endIndent: 50)),
                ],
              ),
              const SizedBox(height: 12),
              // Google Signup Button
              InkWell(
                onTap: () {
                },
                child: Container(
                  height: 30,
                  width: 200,
                  decoration: BoxDecoration(
                    border: GradientBoxBorder(
                      gradient:
                      const LinearGradient(colors: [Colors.purpleAccent, Colors.blue]),
                    ),
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.g_mobiledata, color: Colors.white70),
                      Text("  Signup with Google",
                          style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
        ),
    );
  }
}
