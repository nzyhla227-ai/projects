import 'package:flutter/material.dart';

class CardView extends StatelessWidget {
  const CardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
    
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        
          Container(
            height: 100,
            decoration: 
            BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              image: DecorationImage(
                image: AssetImage('assets/laptop-stone-surface-sea-background.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),

        
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text("Laptop", style: TextStyle(fontSize: 14)),
                Text("120", style: TextStyle(fontSize: 12)),
              ],
            ),
          ),

          Align(
            alignment: Alignment.bottomRight,
            child: 
               Icon(Icons.favorite_border),
             
          ),
        ],
      ),
    );
  }
}
