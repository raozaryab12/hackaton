// ignore_for_file: unused_import, unnecessary_null_comparison, unused_local_variable

import 'package:ewallet/auth/sign_in_screen.dart';
import 'package:ewallet/controllers/sign_up_controller.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final SignUpController signUpController = Get.put(SignUpController());

  TextEditingController userEmail = TextEditingController();
  TextEditingController userPassword = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple[700],
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            // margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 40),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.purple, width: 2),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Logo or App Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "E",
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        color: Colors.purple[700],
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      "Aramdey Zindagi",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 50),

                // Signup title
                const Text(
                  "Signup",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                const TextField(
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.email),
                    labelText: "Email",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(22)),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                const TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.password),
                    labelText: "Password",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(22)),
                    ),
                  ),
                ),

                const SizedBox(height: 24),
                Material(
                  child: Container(
                    width: Get.width / 2,
                    height: Get.height / 18,
                    decoration: BoxDecoration(
                      // color: AppConstant.mainColor,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 5),
                    child: TextButton.icon(
                      onPressed: () async {
                        String email = userEmail.text.trim();
                        String password = userPassword.text.trim();
                        String userDeviceToken = "";

                        if (
                          email.isEmpty || password.isEmpty) {
                          Get.snackbar(
                            "Error",
                            "Please enter all details",
                            snackPosition: SnackPosition.BOTTOM,
                            // backgroundColor: AppConstant.secColor,
                            // colorText: AppConstant.textColor,
                          );
                          return;
                        }
                        // if (userPassword.text.trim() !=
                        //     userPassConfirm.text.trim()) {
                        //   Get.snackbar(
                        //     "Error",
                        //     "Password should be same",
                        //     snackPosition: SnackPosition.BOTTOM,
                        //     // backgroundColor: AppConstant.secColor,
                        //     // colorText: AppConstant.textColor,
                        //   );
                        //   return;
                        // } 
                        else {
                          UserCredential? userCredential =
                              await signUpController.signUpMethod(
                                email,
                                password,
                                userDeviceToken
                              );

                          if (userCredential != null) {
                            Get.snackbar(
                              "Verification Email Send",
                              "Please check your email",
                              snackPosition: SnackPosition.BOTTOM,
                              // backgroundColor: AppConstant.secColor,
                              // colorText: AppConstant.textColor,
                            );
                            FirebaseAuth.instance.signOut();
                            Get.offAll(() => SignInScreen());
                          }
                        }
                      },
                      label: Text(
                        "Sign Up ",
                        // style: TextStyle(color: AppConstant.textColor),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: Get.height / 35),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already Have an Account? ",
                      // style: TextStyle(color: AppConstant.mainColor),
                    ),
                    GestureDetector(
                      onTap: () => Get.offAll(() => SignInScreen()),
                      child: Text(
                        "Sign In?",
                        style: TextStyle(
                          // color: AppConstant.mainColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
