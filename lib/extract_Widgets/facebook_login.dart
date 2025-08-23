import 'package:flutter/material.dart';
import 'package:login/utilities_classes/loading.dart';

class FacebookLogin extends StatelessWidget {
  const FacebookLogin({
    super.key,
    required this.theme,
  });

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(onPressed:() {
       Navigator.push(context, MaterialPageRoute(builder:(context) => LoadingPage(text: "Loading...",) ));
     },
    icon: Icon(Icons.facebook,size: 23,color: const Color.fromARGB(255, 4, 93, 248),),
                     style:ElevatedButton.styleFrom(backgroundColor:theme.colorScheme.onError ,foregroundColor:theme.colorScheme.onSurface,side: BorderSide(color: Colors.black, width: 1), ),
                     label: Text("Login with Facebook",style: theme.textTheme.labelLarge?.copyWith(fontFamily: 'Montserrat',color: theme.colorScheme.onSurface,fontWeight:FontWeight.w700,fontSize: 16,height: 2.5)),);
  }
}