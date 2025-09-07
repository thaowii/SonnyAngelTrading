// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:sonny/models/sonny_angel.dart';

class PopupWidget extends StatelessWidget {
  final SonnyAngel sonnyAngel;

  const PopupWidget(this.sonnyAngel, {super.key});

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
              Flexible( // Ensures the image fits within the popup
                flex: 1,
                child: Image.asset('assets/images/${sonnyAngel.image}',
                                   fit: BoxFit.contain,
                                   semanticLabel: '${sonnyAngel.name} Sonny Angel',)
              ),

              // If the Sonny Angel is limited edition, display the
              // 'LIMITED EDITION' text. If not, this Text widget does
              // not load
              if (sonnyAngel.limitedEdition)
                const Text(
                  'LIMITED EDITION',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                
              // Doesn't work with const keyword (??)
              Text(sonnyAngel.name.toUpperCase(),    // TA Aaleyah said to leave linter warning
                   style: TextStyle(
                            color: Color(0xFFE9A5AA),
                            fontWeight: FontWeight.bold,
                            fontSize: 15
                          ),
                    textAlign: TextAlign.center
                   ),
              Text(sonnyAngel.desc,
                   style: TextStyle(
                            fontSize: 13
                          ),
                    textAlign: TextAlign.center
                  )
            ]
          ),
        ),
      )
    );
  }
}