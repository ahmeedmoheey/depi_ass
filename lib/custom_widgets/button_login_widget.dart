import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../screens/home_screen.dart';
import '../utils/constant_manager.dart';
import '../utils/text_styles.dart';

class ButtonLoginWidget extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;

  const ButtonLoginWidget({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
  });

  Future<void> login(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      try {
        UserCredential user = await FirebaseAuth.instance
            .signInWithEmailAndPassword(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );

        print("Login success: ${user.user?.email}");

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      } on FirebaseAuthException catch (e) {
        String errorMessage;
        switch (e.code) {
          case "wrong-password":
            errorMessage = "Incorrect password. Please try again.";
            break;
          case "invalid-email":
            errorMessage = "The email address is not valid.";
            break;
          case "user-disabled":
            errorMessage = "This user account has been disabled.";
            break;
          case "user-not-found":
            errorMessage = "No user found for that email.";
            break;
          default:
            errorMessage = "Error: ${e.message}";
        }

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMessage)),
        );
      } catch (e) {
        print("Something went wrong: $e");
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text("Something went wrong. Please try again.")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => login(context),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(width: 1, color: Colors.white),
        ),
        child: Center(
          child: Text(ConstantManager.logIn, style: TextStyles.buttonText),
        ),
      ),
    );
  }
}
