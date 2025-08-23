import 'package:flutter/material.dart';
import 'package:login/extract_Widgets/radio_widget.dart';
import 'package:login/pages/booking_success_page.dart';
import 'package:login/providers/payment_provider.dart';
import 'package:login/utilities_classes/loading.dart';
import 'package:provider/provider.dart';

class PaymentMethod extends StatefulWidget {
  final TextStyle textStyle;
  const PaymentMethod({super.key, required this.textStyle});

  @override
  State<PaymentMethod> createState() => _PaymentMethodState();
}

class _PaymentMethodState extends State<PaymentMethod> {
@override
  void initState() {
    super.initState();
     final radioProvider = Provider.of<PaymentProvider>(context, listen: false);
    radioProvider.clearSelection();
  }
  @override
  Widget build(BuildContext context) {
    var color = Theme.of(context).colorScheme.primary;
    final radioProvider = Provider.of<PaymentProvider>(context).selectedValue;
    return Scaffold(
      appBar: AppBar(
        title: Text("Select Payment Method",style: widget.textStyle.copyWith(fontSize: 20,fontWeight: FontWeight.bold),),
        backgroundColor: color,
      ),
      body:Center(
        
        child: Padding(
          padding: const EdgeInsets.only(top: 10,left: 7,right: 7),
          child: Column(
            spacing: 5,
            children: [
            RadioWidget(title: "TurfTime Wallet", id: 1,logo:"assets/images/credit.png" ,),
            RadioWidget(title: "Credit/Debit Card", id: 2,logo:"assets/images/visa.png" ,),
            RadioWidget(title: "JazzCash", id: 3,logo: "assets/images/Jazzcash.png",),
            RadioWidget(title: "EasyPaisa", id: 4,logo: "assets/images/easypaisa.jpeg",),

            SizedBox(height: 30,),
            radioProvider !=null? SizedBox(
              width: MediaQuery.of(context).size.width*0.7,
            
              child: TextField(
                keyboardType:TextInputType.phone,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(fontFamily: 'Montserrat',color: Theme.of(context).colorScheme.onSurface,fontWeight:FontWeight.w600) ,
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.numbers),
                      hintText: "03XX XXXXXXX",
                      hintStyle: TextStyle(color: Colors.grey),
                      label: Text("Account No.", style: Theme.of(context).textTheme.labelLarge?.copyWith(fontFamily: 'Montserrat',color: Theme.of(context).colorScheme.onSurface,fontWeight:FontWeight.w600)),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8),),
                    ),
                  ),
            ) : Text(""),

           Padding(
             padding: const EdgeInsets.only(top: 8.0),
             child: ElevatedButton(
               onPressed: radioProvider == null
                   ? null : () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> LoadingPage(text: "Processing...",pageClass: BookingSuccessPage(),) ));
                   },
             
               style: ElevatedButton.styleFrom(
                 backgroundColor: radioProvider == null
                     ? Colors.grey
                     :
                 color,
                 foregroundColor: Theme.of(context).colorScheme.onSurface,
                 side: const BorderSide(color: Colors.black, width: 1),
               ),

               child: Text(
                 "Confirm",
                 style: Theme.of(context).textTheme.labelLarge?.copyWith(
                       fontFamily: 'Montserrat',
                       color: Theme.of(context).colorScheme.onSurface,
                       fontWeight: FontWeight.w700,
                       fontSize: 16,
                       height: 2.5,
                     ),
               ),
             ),
           )
          ],),
        ),
      )




    );
  }
}