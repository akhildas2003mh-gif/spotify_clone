import 'package:flutter/material.dart';
import 'package:spotify_clone/dash_bord.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
 TextEditingController emailcontroler = TextEditingController();
  final formkey = GlobalKey<FormState>();
   String? eml(String? value) {
    if (value == null || value.isEmpty) {
      return "Must Fill Email";
    }
    if (value.length < 2) {
      return "Looks Like Invalid Email";
    }
    if (RegExp(r'[0-9]').hasMatch(value)) {
      return "No Number Is Allowed inside the Email";
    }
    return null;
  }
   
   

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Center(
          child: Text(
            "Log in to Spotify",
            style: TextStyle(
              fontSize: 18,
              fontWeight: .bold,
              color: Colors.white,
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 16, right: 16, top: 100),
        child: Form(
          key: formkey,
          child: Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                "Email",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: .bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 4),
              SizedBox(
                width: .maxFinite,
                child: TextFormField(style: TextStyle(color: Colors.white),
                   validator: eml,
                  controller: emailcontroler,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: .circular(5),
                      borderSide: BorderSide(color: Colors.black26),
                    ), 
                  ),
                ),
              ),
              SizedBox(height: 8),
              ElevatedButton(
                onPressed: () {
                   setState(() {
                        if (formkey.currentState!.validate()) {Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (context) => MyDashbord()),
                        );}
                      });
                },
                child: Text("Continue"),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.black,
                  backgroundColor: Colors.green,
                  minimumSize: Size(.maxFinite, 55),
                ),
              ),
              SizedBox(height: 24),
              Center(
                child: Text(
                  "Or sign up with",
                  style: TextStyle(fontSize: 12, color: Colors.white),
                ),
              ),
              SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.phone_android_outlined, color: Colors.green),
                iconAlignment: .start,
                label: Text("Phone number"),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.black,
                  minimumSize: Size(.maxFinite, 55),
                  side: BorderSide(color: Colors.grey.shade600),
                ),
              ),
              SizedBox(height: 8),
              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.network_cell),
                iconAlignment: .start,
                label: Text("Google"),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.black,
                  minimumSize: Size(.maxFinite, 55),
                  side: BorderSide(color: Colors.grey.shade600),
                ),
              ),
              SizedBox(height: 8),
              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.facebook_outlined, color: Colors.blue),
                iconAlignment: .start,
                label: Text("facebook"),
                style: ElevatedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.black,
                  minimumSize: Size(.maxFinite, 55),
                  side: BorderSide(color: Colors.grey.shade600),
                ),
              ),
              Spacer(),
              Center(
                child: Text(
                  "Don't have an account?",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: .w500,
                    color: Colors.white70,
                  ),
                ),
              ),
              SizedBox(height: 8),
              Center(
                child: Text(
                  "Sign up",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: .w500,
                    color: Colors.white70,
                  ),
                ),
              ),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
