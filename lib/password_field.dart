import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
  const PasswordField({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  
  bool toggleText =true;
  
  void togglePassword(){

    setState(() {
      toggleText = !toggleText;
    });
  }

   @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: toggleText,
      style: widget.theme.textTheme.labelLarge?.copyWith(fontFamily: 'Montserrat',color: widget.theme.colorScheme.onSurface,fontWeight:FontWeight.w600) ,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.lock),
        label: Text("Password", style: widget.theme.textTheme.labelLarge?.copyWith(fontFamily: 'Montserrat',color: widget.theme.colorScheme.onSurface,fontWeight:FontWeight.w600)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8),),
        suffixIcon: IconButton(onPressed: togglePassword, icon: Icon(toggleText? Icons.visibility_off : Icons.visibility)
        )

      ),
    );
  }
}