import 'package:flutter/material.dart';

class RichTextField extends StatelessWidget {
  const RichTextField({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return RichText(
    text: TextSpan(
      children: [
        TextSpan(
          text: "Pakistan's ",
          style: theme.textTheme.labelLarge?.copyWith(fontFamily: 'Montserrat',color: theme.colorScheme.primary,fontWeight:FontWeight.w600)
        ),
    
        TextSpan(
          text: "1st Indoor Ground Booking App",
          style: theme.textTheme.labelLarge?.copyWith(fontFamily: 'Montserrat',color: theme.colorScheme.onSurface,fontWeight:FontWeight.w600)
        ),
      ]
    )
    );
  }
}