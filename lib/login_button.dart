import 'package:flutter/material.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed:() {
      
      ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: theme.colorScheme.primary,
        content: Text('Login SuccessFully!',style:theme.textTheme.labelLarge?.copyWith(fontFamily: 'Montserrat',fontWeight: FontWeight.w800,color: theme.colorScheme.onSurface),),
        duration: Duration(seconds: 2),));
  },
    style:ElevatedButton.styleFrom(backgroundColor:theme.colorScheme.primary,foregroundColor:theme.colorScheme.onSurface, ),
    child: Text("Login",style: theme.textTheme.labelLarge?.copyWith(fontFamily: 'Montserrat',color: theme.colorScheme.onSurface,fontWeight:FontWeight.w700,fontSize: 16,height: 2.5)),);
  }
}