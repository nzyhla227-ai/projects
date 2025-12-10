import 'package:flutter/material.dart';
import 'package:task_1/widget/card_view.dart';

class AppBarView extends StatelessWidget {
  const AppBarView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xff223B5A),
        title: const Text(
          'AppBar',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: const Icon(Icons.menu, color: Colors.white),
      ),
      body: Column(
        children: [
          Container(
            
            padding: const EdgeInsets.all(12),
            color: Color(0xff223B5A),
            child: TextField(
              decoration: InputDecoration(
                fillColor: Colors.white,
                filled: true,
                suffixIcon: Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide(color: Colors.white),
                ),
                hint: Text('search'),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Featured',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff223B5A),
                  ),
                ),
                Text(
                  'Categories',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff223B5A),
                  ),
                ),
                Text(
                  'Trending',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff223B5A),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),

              children: [
                
                Text(
                  "CustomScrollView",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 10),

              
                Text(
                  "CustomScrollView",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),

                SizedBox(height: 20),

                GridView.builder(
                  shrinkWrap: true, 
                  physics:
                      NeverScrollableScrollPhysics(), 
                  itemCount: 10,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.75,
                  ),
                  itemBuilder: (context, index) {
                    return CardView(); 
                  },
                ),
              ],
            ),
          ),
         SizedBox(height: 20),
         SizedBox(
          height: 150,
           child: ListView.builder(
              scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) {
           
             
            return CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/laptop-stone-surface-sea-background.jpg'),
            );
           },),
         ),
          SizedBox(height: 20),
          BottomNavigationBar(
            unselectedItemColor: Colors.grey,
            selectedItemColor: Colors.blue,
            items: 
         
          [
            BottomNavigationBarItem(
              icon: Icon(Icons.home,color: Color(0xff146AB7),),
              label: 'Home',
              
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.explore,color: Color(0xffE39F3F),),
              label: 'Explore',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart,color: Color(0xffDF9B40),),
              label: 'Cart',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person,color: Color(0xff8E8F91),),
              label: 'Profile',
            ),
          ],
          ),
        ],
      ),
    );
  }
}
