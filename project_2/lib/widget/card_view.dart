import 'package:flutter/material.dart';

class CardView extends StatefulWidget {
  final String image;
  final String title;
  final String price;
  const CardView({
    super.key,
    required this.image,
    required this.title,
    required this.price,
  });

  @override
  State<CardView> createState() => _CardViewState();
}

bool iPpressed = false;

class _CardViewState extends State<CardView> {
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
          ClipRRect(
            borderRadius: BorderRadius.circular((15)),
            child: Image.asset(
              widget.image, //
              // 'assets/laptop-stone-surface-sea-background.jpg',
              height: 100,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          // Container(
          //   height: 100,
          //   decoration:
          //   BoxDecoration(
          //     color: Colors.grey.shade300,
          //     borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
          //     image: DecorationImage(
          //       image: AssetImage('assets/laptop-stone-surface-sea-background.jpg'),
          //       fit: BoxFit.cover,
          //     ),
          //   ),
          // ),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,

                  //
                  style: TextStyle(fontSize: 14),
                ),
                Text("\$${widget.price}", style: TextStyle(fontSize: 12)),
              ],
            ),
          ),

          Align(
            alignment: Alignment.bottomRight,
            child: IconButton(
              onPressed: () {
                setState(() {
                  if (iPpressed == false) {
                    iPpressed = true;
                  } else {
                    iPpressed = false;
                  }
                });
              },
              icon: Icon(
                Icons.favorite_border,
                color: iPpressed ? Colors.yellow : Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
