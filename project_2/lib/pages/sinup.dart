import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_task_2/pages/login.dart';
import 'package:flutter_task_2/views/my_app_view.dart';

class SinupPage extends StatelessWidget {
  const SinupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // مهم جدًا
      body: SafeArea(
        child: SingleChildScrollView(
          // أهم خطوة تمنع الـ Overflow
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 20),
              Text(
                "Sign up",
                style: TextStyle(
                  fontSize: 35,
                  fontFamily: "myfont",
                  color: Colors.grey[800],
                ),
              ),
              SizedBox(height: 21),
              SvgPicture.asset("assets/icons/signup.svg", height: 222),
              SizedBox(height: 27),

              // Email field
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

              // Password field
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

              // Sign up button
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
                    EdgeInsets.symmetric(horizontal: 89, vertical: 10),
                  ),
                  shape: MaterialStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(27),
                    ),
                  ),
                ),
                child: Text("Sign up", style: TextStyle(fontSize: 24)),
              ),

              SizedBox(height: 33),

              // Already have an account?
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("Already have an accout? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage()),
                      );
                    },
                    child: Text(
                      " Log in",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 17),

              SizedBox(
                width: 299,
                child: Row(
                  children: [
                    Expanded(
                      child: Divider(thickness: 0.6, color: Colors.purple[900]),
                    ),
                    Text("OR", style: TextStyle(color: Colors.purple[900])),
                    Expanded(
                      child: Divider(thickness: 0.6, color: Colors.purple[900]),
                    ),
                  ],
                ),
              ),

              // Social icons
              Container(
                margin: EdgeInsets.symmetric(vertical: 27),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _socialIcon("assets/icons/facebook.svg"),
                    SizedBox(width: 22),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => MyAppView()),
                        );
                      },
                      child: _socialIcon("assets/icons/google-plus.svg"),
                    ),
                    SizedBox(width: 22),
                    _socialIcon("assets/icons/twitter.svg"),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _socialIcon(String asset) {
    return Container(
      padding: EdgeInsets.all(13),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.purple, width: 1),
      ),
      child: SvgPicture.asset(
        asset,
        colorFilter: ColorFilter.mode(Colors.purple[400]!, BlendMode.srcATop),
        height: 27,
      ),
    );
  }
}
