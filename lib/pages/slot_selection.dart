import 'package:flutter/material.dart';
import 'package:login/extract_Widgets/indoor_card.dart';
import 'package:login/extract_Widgets/slot_row.dart';
import 'package:login/models/Indoor.dart';
import 'package:login/pages/payment_method.dart';
import 'package:login/providers/slot_provider.dart';
import 'package:provider/provider.dart';

class SlotSelection extends StatefulWidget {
  const SlotSelection({super.key, required this.data});
  final Indoor data;
  final int start = 12;

  @override
  State<SlotSelection> createState() => _SlotSelectionState();
}

class _SlotSelectionState extends State<SlotSelection> {
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    int amount = int.parse(widget.data.price);
    var textStyle = TextStyle(fontFamily: 'Montserrat',fontWeight: FontWeight.w500,fontSize: 15 );
    var slotHours = Provider.of<SlotProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Select Your Slots",style: textStyle.copyWith(fontWeight: FontWeight.bold,fontSize: 20),),
        backgroundColor: theme.colorScheme.primary,
      ),

      body:Center(
        child:ListView(
          children: [Column(
            children: [
              SizedBox(height: 16,),
              IndoorCard(displayEach: widget.data, textStyle: textStyle,isDetail: true,isExpand: false,),
              SizedBox(height: 16,),
              Card(
                shape: RoundedRectangleBorder(side: BorderSide(color: theme.colorScheme.onSurface),borderRadius: BorderRadiusGeometry.circular(16)),
                elevation: 5,
                shadowColor: const Color.fromARGB(255, 90, 89, 89),
                margin: EdgeInsets.only(top:30,left: 10,right: 10),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("No. of hours",style: textStyle.copyWith(fontWeight: FontWeight.w600),),
                      Container(
                        padding: EdgeInsets.all(5),
                        decoration:BoxDecoration(
                          color: theme.colorScheme.primaryFixedDim,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                             icon: Icon(Icons.remove,size: 16,), onPressed: () {slotHours.decrement();  },),
                            Text(slotHours.counter.toString(),style:textStyle,),
          
                           IconButton(
                             icon: Icon(Icons.add,size: 16,), onPressed: () {slotHours.increment();  },),
                          ],
                        ),
                      )
                  
                  
                    ],
                  ),
                ),
               
              ),
              SizedBox(height: 16,),
               Card(
                 shape: RoundedRectangleBorder(side: BorderSide(color: theme.colorScheme.onSurface),borderRadius: BorderRadiusGeometry.circular(16)),
                elevation: 5,
                shadowColor: const Color.fromARGB(255, 90, 89, 89),
                margin: EdgeInsets.only(top:30,left: 10,right: 10),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Total Amount",style: textStyle.copyWith(fontWeight: FontWeight.w600),),
                      Container(
                        padding: EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text( "PKR ${amount*slotHours.counter}",style: textStyle.copyWith(fontWeight: FontWeight.w600),)),
            ],
          ),
                )
               ),
               SizedBox(height: 20,),

               Card(
                shape: RoundedRectangleBorder(side: BorderSide(color: theme.colorScheme.onSurface),borderRadius: BorderRadiusGeometry.circular(16)),
                elevation: 5,
                shadowColor: const Color.fromARGB(255, 90, 89, 89),
                margin: EdgeInsets.only(top:30,left: 10,right: 10),
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: Column(
                    
                    children: [
                      SlotRow(start: widget.start, slotHours: slotHours, textStyle: textStyle, theme: theme),
                      SlotRow(start: widget.start+slotHours.counter, slotHours: slotHours, textStyle: textStyle, theme: theme),
                      SlotRow(start: widget.start+(slotHours.counter*2), slotHours: slotHours, textStyle: textStyle, theme: theme),
                      SlotRow(start: widget.start+(slotHours.counter*3), slotHours: slotHours, textStyle: textStyle, theme: theme),
                    ],
                  ),
                )
               ),

               SizedBox(height: 20,),
          
           ElevatedButton(
                  onPressed: () {
                    if(!slotHours.hasAnyBooking())
                    {
                       ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content:  Text("Please Select Your Slot First!",style:textStyle.copyWith(fontWeight: FontWeight.w800,color: theme.colorScheme.onSurface),),
                      backgroundColor: Color.fromARGB(255, 14, 116, 14),),
                    );

                    } 
                    else {
                     Navigator.push(context, MaterialPageRoute(builder:(context) =>PaymentMethod(textStyle: textStyle,) ));
                    }
                  
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: slotHours.hasAnyBooking()? theme.colorScheme.primary : Colors.grey ,
                    side: BorderSide(color: Colors.black, width: 1)
                  ),
                  child: Text(
                    "Proceed to Payment",
                    style: theme.textTheme.labelLarge?.copyWith(
                      fontFamily: 'Montserrat',
                      color: theme.colorScheme.onSurface,
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      height: 2.5
                    )
                  ),
                ),

                SizedBox(height: 20,),
            ],
          ),
          ],
        ),
      ) ,
    );
  }
}

