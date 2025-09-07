// ignore_for_file: prefer_const_constructors
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sonny/addpage/cart._page.dart';
import 'package:sonny/models/sonny_angel.dart';
import 'package:sonny/providers/shop.dart';

class TradePopupWidget extends StatelessWidget {
  final SonnyAngel sonnyAngel;

  const TradePopupWidget(this.sonnyAngel, {super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(0),
        side: const BorderSide(
          color: Colors.black, 
          width: 2)
      ),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: SizedBox(
          width: 211,
          height: 329,
          child: Column(
            children: <Widget>[
              // Row for "Trade Completed!" banner and plus icon
              Row(
                // If no "Trade Completed!" banner, then align plus button to the right
                mainAxisAlignment: sonnyAngel.traded ? MainAxisAlignment.spaceBetween : MainAxisAlignment.end,
                children: [
                  if (sonnyAngel.traded)
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                        color: const Color(0xFFE9A5AA),
                        child: const Text(
                          'TRADE COMPLETED!',
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),

                  GestureDetector(
                    onTap: () {},   // Add function to add to Hive
                    child: IconButton(
                      icon: const Icon(Icons.add, color: Color(0xFFE9A5AA),
                      size: 30,),
                      onPressed: () {
                        // Add to cart
                        final shop = context.read<Shop>();
                        shop.addToCart(sonnyAngel);

                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => CartPage())
                        );
                      } 
                    ),
                  ),
                ],
              ),

              Flexible( // Ensures the image fits within the popup
                flex: 1,
                child: Image.asset('assets/images/${sonnyAngel.image}',
                                      fit: BoxFit.contain)
              ),
              
              // Doesn't work with const keyword (??)
              Text(sonnyAngel.name.toUpperCase(),    // TA Aaleyah said to leave linter warning
                    style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15
                          ),
                    textAlign: TextAlign.center
                    ),
              const Text('TRADE WANTED',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Color(0xFFE9A5AA)
                ),
              ),
              Text('Contact: 206-XXX-XXXX',
                    style: TextStyle(
                            fontSize: 13
                          ),
                    textAlign: TextAlign.center
                  ),
              Text('Email: sonny@uw.edu',
                    style: TextStyle(
                            fontSize: 13
                          ),
                    textAlign: TextAlign.center
                  )
            ]
          ),
        ),
      ),
    );
  }
}