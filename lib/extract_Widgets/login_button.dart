import 'package:flutter/material.dart';
import 'package:login/pages/home_page.dart';
import 'package:login/utilities_classes/loading.dart';

class LoginButton extends StatelessWidget {
  const LoginButton({
    super.key,
    required this.theme,
  });
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed:() {
        Navigator.push(context, MaterialPageRoute(builder:(context) => LoadingPage(text: "Loading...",pageClass:HomePage(isSnackbar: true,) ,) ));
  },
    style:ElevatedButton.styleFrom(backgroundColor:theme.colorScheme.primary,foregroundColor:theme.colorScheme.onSurface,side: BorderSide(color: Colors.black,width: 1) ),
    child: Text("Login",style: theme.textTheme.labelLarge?.copyWith(fontFamily: 'Montserrat',color: theme.colorScheme.onSurface,fontWeight:FontWeight.w700,fontSize: 16,height: 2.5)),);
  }
}