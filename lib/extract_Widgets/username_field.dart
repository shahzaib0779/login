import 'package:flutter/material.dart';

class UsernameField extends StatelessWidget {
  const UsernameField({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return TextField(
      style: theme.textTheme.labelLarge?.copyWith(fontFamily: 'Montserrat',color: theme.colorScheme.onSurface,fontWeight:FontWeight.w600) ,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.person),
        label: Text("Username", style: theme.textTheme.labelLarge?.copyWith(fontFamily: 'Montserrat',color: theme.colorScheme.onSurface,fontWeight:FontWeight.w600)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8),),
      ),
    );
  }
}