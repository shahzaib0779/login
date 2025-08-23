import 'package:flutter/material.dart';
import 'package:login/providers/PasswordModel.dart';
import 'package:provider/provider.dart';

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
  
   @override
  Widget build(BuildContext context) {

    final toggle = Provider.of<PasswordModel>(context);

    return TextField(
      obscureText: toggle.isTextObscured,
      style: widget.theme.textTheme.labelLarge?.copyWith(fontFamily: 'Montserrat',color: widget.theme.colorScheme.onSurface,fontWeight:FontWeight.w600) ,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.lock),
        label: Text("Password", style: widget.theme.textTheme.labelLarge?.copyWith(fontFamily: 'Montserrat',color: widget.theme.colorScheme.onSurface,fontWeight:FontWeight.w600)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8),),
        suffixIcon: IconButton(onPressed: toggle.togglePassword, icon: Icon(toggle.isTextObscured? Icons.visibility_off : Icons.visibility)
        )

      ),
    );
  }
}