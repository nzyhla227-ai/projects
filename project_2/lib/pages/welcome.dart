import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_task_2/pages/login.dart';
import 'package:flutter_task_2/pages/sinup.dart';

class Welcomepage extends StatelessWidget {
  const Welcomepage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: Container(
          color: Colors.white,
          width: double.infinity,
          height: double.infinity,
          child: Stack(
            children: [
               Center(
                 child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 35,
                      ),
                    
                      Text("Welcome", style: TextStyle(fontSize: 33, fontFamily: "myfont"),),
                      SizedBox(
                        height: 35,
                      ),
                    
                      SvgPicture.asset("assets/icons/chat.svg", width: 288,),
                      SizedBox(
                        height: 35,
                      ),
                    
                      ElevatedButton(
                        onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => LoginPage()),
                        );
                      },
                        
                        style: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all(Colors.purple),
                          padding: WidgetStateProperty.all(
                              EdgeInsets.symmetric(horizontal: 79, vertical: 10)),
                          shape: WidgetStateProperty.all(RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(27))),
                        ),
                        child: Text(
                          "login",
                          style: TextStyle(fontSize: 24),
                        ),
                      ),
                      SizedBox(
                        height: 22,
                      ),
                    
                      ElevatedButton(
                        onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SinupPage()),
                        );
                      },
                        
                        style: ButtonStyle(
                          backgroundColor:
                              WidgetStateProperty.all(Colors.purple[100]),
                          padding: WidgetStateProperty.all(
                              EdgeInsets.symmetric(horizontal: 77, vertical: 13)),
                          shape: WidgetStateProperty.all(RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(27))),
                        ),
                        child: Text(
                          "SIGNUP",
                          style: TextStyle(fontSize: 17, color: Colors.grey[850]),
                        ),
                      ),
                    ],
                  ),
               ),
              
              Positioned(
                left: 0,
                child: Image.asset("assets/images/main_top.png",width: 125,)),
              Positioned(
                bottom: 0,
                child: Image.asset("assets/images/main_bottom.png",width: 100,)),
              ]
              
          ),
        ),
      ),
    );
  }
}