import 'package:flutter/material.dart';

class LogoText extends StatelessWidget {
  const LogoText({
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
            text: "TurfTime",
            style: theme.textTheme.headlineMedium?.copyWith(fontFamily: 'Montserrat',fontWeight: FontWeight.w800,color: theme.colorScheme.primary)
          ),
    
          TextSpan(
            text: " Booking App",
            style: theme.textTheme.headlineMedium?.copyWith(fontFamily: 'Montserrat',fontWeight: FontWeight.w800,color: theme.colorScheme.onSurface)
          ),
        ]
      )
      );
  }
}