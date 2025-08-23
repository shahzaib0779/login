import 'package:flutter/material.dart';
import 'package:login/providers/payment_provider.dart';
import 'package:provider/provider.dart';

class RadioWidget extends StatelessWidget {

  final String title;
  final String logo;
  final int id;
  const RadioWidget({super.key, required this.title, required this.id, required this.logo});

  @override
  Widget build(BuildContext context) {
   final radioProvider = Provider.of<PaymentProvider>(context);
    return RadioListTile
    (value: id, groupValue: radioProvider.selectedValue, onChanged:(value) {
    
    if(value !=null)
    {
      radioProvider.getValue(value);
    }
    },
    title:Row(
      children: [
        Padding(
          padding: const EdgeInsets.only(right: 12),
          child: SizedBox(
                height: 45,
                width: 45,
                child: Image.asset(logo,fit: BoxFit.contain,),
              ),
        ),
    Text(title,style:Theme.of(context).textTheme.titleMedium?.copyWith(fontFamily: 'Montserrat',fontWeight: FontWeight.w600),),],),
    activeColor: Theme.of(context).colorScheme.primary,
  shape: RoundedRectangleBorder(side: BorderSide(color: Theme.of(context).colorScheme.onSurface),borderRadius: BorderRadiusGeometry.circular(16)),
    );


  }
}