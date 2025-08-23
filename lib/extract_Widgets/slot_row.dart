import 'package:flutter/material.dart';
import 'package:login/providers/slot_provider.dart';
import 'package:provider/provider.dart';

class SlotRow extends StatelessWidget {
  const SlotRow({
    super.key,
    required this.slotHours,
    required this.textStyle,
    required this.theme,
    required this.start,
  });

  final SlotProvider slotHours;
  final TextStyle textStyle;
  final ThemeData theme;
  final int start;

  @override
  Widget build(BuildContext context) {
    return Consumer<SlotProvider>(
      builder: (context, slotProvider, _) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "$start:00 pm - ${start + slotProvider.counter}:00 pm",
                style: textStyle.copyWith(fontWeight: FontWeight.w600),
              ),
              ElevatedButton(
                onPressed: () {
                  if (slotProvider.hasAnyBooking() && !slotProvider.isClicked(start)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content:  Text("You have already selected your slot!",style:textStyle.copyWith(fontWeight: FontWeight.w800,color: theme.colorScheme.onSurface),),
                      backgroundColor: Color.fromARGB(255, 14, 116, 14),),
                    );
                  } 
                  else {
                    slotProvider.changeClicked(start);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: slotProvider.isClicked(start)
                      ? Colors.grey
                      : theme.colorScheme.primary,
                ),
                child: Text(
                  slotProvider.isClicked(start) ? "Booked" : "Book",
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontFamily: 'Montserrat',
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    height: 2.5,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
