import 'package:flutter/material.dart';
import 'package:login/models/Indoor.dart';
import 'package:login/pages/indoor_detail.dart';

class IndoorCard extends StatelessWidget {
  const IndoorCard({
    super.key,
    required this.displayEach,
    required this.textStyle,
    this.isExpand = false,
    this.isDetail = false,

  });

  final Indoor displayEach;
  final TextStyle textStyle;
  final bool isExpand;
  final bool isDetail;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12,left: 15,right: 15,top: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).colorScheme.onSurface),
        borderRadius: BorderRadius.circular(30),
       boxShadow: [
        BoxShadow(
       // ignore: deprecated_member_use
       color: Colors.green.withOpacity(0.12), // light green glow
       blurRadius: 10,
       spreadRadius: 2,
       offset: Offset(0, 4)
     ),
                         ],
      ),   
      child: ExpansionTile(title: Text(displayEach.name,style: textStyle.copyWith
      (fontWeight: FontWeight.w800),),
      tilePadding: EdgeInsets.all(7),
      childrenPadding: EdgeInsets.only(
        left: 10,
        right: 10,
        bottom: 10,
      ),
      subtitle: Text("Location: ${displayEach.location}",style: textStyle,),
      initiallyExpanded: isExpand,
      leading: CircleAvatar(backgroundImage: NetworkImage(displayEach.poster_image),),
      expansionAnimationStyle: AnimationStyle(curve: Curves.easeIn,duration: Duration(milliseconds: 200)),
      children: [
        Text(displayEach.description,style: textStyle.copyWith(fontSize: 15),),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
          isDetail? Text(""):  TextButton(onPressed:() {
              Navigator.push(context, MaterialPageRoute(builder: (context)=> IndoorDetail(details: displayEach,textStyle: textStyle,) ) );
            },
               style: ButtonStyle(
               backgroundColor : WidgetStateProperty.all<Color>(const Color.fromARGB(255, 14, 116, 14)),
               foregroundColor: WidgetStateProperty.all<Color>(Colors.black),
                ),
               child: Text("Book Now",style: textStyle.copyWith(fontWeight: FontWeight.bold)),
            ),
          ],
        )
      ],
                          ),
    );
  }
}
