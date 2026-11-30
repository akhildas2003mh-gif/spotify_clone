import 'package:flutter/material.dart';
import 'package:spotify_clone/login_view.dart';
import 'package:spotify_clone/signup_for_free.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF000000),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 128),
            Image.asset(
              "assets/images/spotifywhite2.jfif",
              height: 150,
              width: 150,
            ),
            Text(
              "Millions of songs.",
              style: TextStyle(
                fontSize: 35,
                fontWeight: .bold,
                color: Colors.white,
              ),
            ),
            Text(
              "Free on Spotify.",
              style: TextStyle(
                fontSize: 35,
                fontWeight: .bold,
                color: Colors.white,
              ),
            ),
            Spacer(),
            Padding(
              padding: const EdgeInsets.only(left: 32, right: 32),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignupForFree()),
                  );
                },
                child: Text("Sign up free"),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black,
                  backgroundColor: Colors.green,
                  minimumSize: Size(.maxFinite, 55),
                ),
              ),
            ),
            SizedBox(height: 8),

            Padding(
              padding: const EdgeInsets.only(left: 32, right: 32, bottom: 48),
              child: ElevatedButton(
                onPressed: () {
                   Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginView()),
                  );
                },
                child: Text("Login"),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.black,
                  minimumSize: Size(.maxFinite, 55),
                  side: BorderSide(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
