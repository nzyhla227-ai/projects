import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff22456F),
        centerTitle: true,
        title: const Text(
          'Profile',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.edit, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            height: 200,
            width: double.infinity,
            // color: Colors.blue,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  'assets/images/WhatsApp Image 2025-12-07 at 00.50.50_fd2a74c4.jpg',
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: CircleAvatar(
              radius: 62,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('assets/images/1745264464753.jpg'),
              ),
            ),
          ),
          SizedBox(height: 16),
          Text(
            'Alaa Nazih',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          SizedBox(height: 24),
          Text('Flutter Developer', style: TextStyle(fontSize: 18)),
          SizedBox(height: 24),
          Text('BaniSuef, Egypt', style: TextStyle(fontSize: 18)),
          SizedBox(height: 24),
          Container(
            height: 40,
            padding: EdgeInsets.only(right: 20.0, left: 20),
            margin: EdgeInsets.only(left: 16.0, right: 16.0),
            decoration: BoxDecoration(
              color: Color(0xffD8EEFB),
              border: Border.all(color: Color(0xffDDEBF4)),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Padding(padding: EdgeInsets.all( 16.0),),
                Icon(
                  Icons.email,
                  size: 30,
                  color: const Color.fromARGB(255, 19, 68, 109),
                ),
                SizedBox(width: 30),
                Text('alaa.nazih@gmail.com'),
              ],
            ),
          ),
          SizedBox(height: 16),
          Divider(color: Color(0xffE5E5E3), thickness: 1),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.only(left: 16.0, right: 16.0),
            margin: EdgeInsets.only(left: 16.0, right: 16.0),
            height: 50,
            decoration: BoxDecoration(
              color: Color(0xffFFFFFF),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: ListView(
              shrinkWrap: true,
              children: [
                ListTile(
                  leading: Icon(Icons.settings, color: Color(0xff828282)),
                  title: Text('Account Settings'),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Color(0xff828282),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          Container(
            padding: EdgeInsets.only(left: 16.0, right: 16.0),
            margin: EdgeInsets.only(left: 16.0, right: 16.0),
            height: 50,
            decoration: BoxDecoration(
              color: Color(0xffFFFFFF),
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: ListView(
              shrinkWrap: true,
              children: [
                ListTile(
                  leading: Icon(Icons.settings, color: Color(0xff828282)),
                  title: Text('Notifications'),
                  trailing: Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: Color(0xff828282),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
