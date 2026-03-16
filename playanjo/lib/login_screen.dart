import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'services/api_service.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  Future<void> googleLogin(BuildContext context) async {

    try {

      final GoogleSignIn googleSignIn = GoogleSignIn.instance;

      await googleSignIn.initialize(
        serverClientId: dotenv.env["GOOGLE_WEB_CLIENT_ID"],
      );

      final GoogleSignInAccount user =
      await googleSignIn.authenticate();

      final auth = await user.authentication;

      final response = await ApiService.dio.post(
        "/auth/google",
        data: {
          "name": user.displayName,
          "email": user.email,
          "photo": user.photoUrl,
          "idToken": auth.idToken
        },
      );

      print(response.data);

      /// ✅ Redirect to Home Screen
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => HomeScreen(
            name: user.displayName ?? "User",
            photo: user.photoUrl ?? "",
          ),
        ),
      );

    } catch (e) {

      print("Google Login Error: $e");

    }

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.black,

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(30),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              /// Music Icon
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.greenAccent.withOpacity(.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.music_note,
                  size: 70,
                  color: Colors.greenAccent,
                ),
              ),

              const SizedBox(height: 25),

              /// App Name
              const Text(
                "PlayAnjo",
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Your Music World",
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 60),

              /// Google Button
              GestureDetector(
                onTap: () => googleLogin(context),

                child: Container(
                  height: 55,
                  width: double.infinity,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.greenAccent.withOpacity(.3),
                        blurRadius: 10,
                        spreadRadius: 1,
                      )
                    ],
                  ),

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Image.network(
                        "https://upload.wikimedia.org/wikipedia/commons/4/4a/Logo_2013_Google.png",
                        height: 24,
                      ),

                      const SizedBox(width: 15),

                      const Text(
                        "Continue with Google",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      )

                    ],
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}