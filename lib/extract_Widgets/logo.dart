import 'package:flutter/material.dart';

class Logo extends StatelessWidget {
  const Logo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container( 
      // ignore: deprecated_member_use
      decoration: BoxDecoration(boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.3),
            spreadRadius: 1,
            blurRadius: 10,
            offset: Offset(4, 4),
            ),
            ],
            borderRadius: BorderRadius.circular(100),
            
            ),
              child: Image.asset("assets/images/Cricket_Logo.png",width: 170,height: 170,fit: BoxFit.contain,));
  }
}