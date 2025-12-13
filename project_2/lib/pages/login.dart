import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_task_2/pages/sinup.dart';
import 'package:flutter_task_2/views/my_app_view.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // مهم لتفادي overflow
      body: SafeArea(
        child: SingleChildScrollView(
          // ده اللي يشيل المشكلة بالكامل
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 35),
              Text(
                "Log in",
                style: TextStyle(fontSize: 33, fontFamily: "myfont"),
              ),
              SizedBox(height: 35),

              SvgPicture.asset("assets/icons/login.svg", width: 288),
              SizedBox(height: 35),

              // Email Input
              Container(
                decoration: BoxDecoration(
                  color: Colors.purple[100],
                  borderRadius: BorderRadius.circular(66),
                ),
                width: 266,
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  decoration: InputDecoration(
                    icon: Icon(Icons.person, color: Colors.purple[800]),
                    hintText: "Your Email :",
                    border: InputBorder.none,
                  ),
                ),
              ),

              SizedBox(height: 23),

              // Password Input
              Container(
                decoration: BoxDecoration(
                  color: Colors.purple[100],
                  borderRadius: BorderRadius.circular(66),
                ),
                width: 266,
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    suffix: Icon(Icons.visibility, color: Colors.purple[900]),
                    icon: Icon(Icons.lock, color: Colors.purple[800], size: 19),
                    hintText: "Password :",
                    border: InputBorder.none,
                  ),
                ),
              ),

              SizedBox(height: 17),

              // Login Button
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MyAppView()),
                  );
                },
                style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(Colors.purple),
                  padding: MaterialStateProperty.all(
                    EdgeInsets.symmetric(horizontal: 106, vertical: 10),
                  ),
                  shape: MaterialStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(27),
                    ),
                  ),
                ),
                child: Text("login", style: TextStyle(fontSize: 24)),
              ),

              SizedBox(height: 17),

              // Sign Up Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Don't have an account? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => SinupPage()),
                      );
                    },
                    child: Text(
                      " Sign up",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
