import 'package:flutter/material.dart';
import 'package:login/extract_Widgets/facebook_login.dart';
import 'package:login/extract_Widgets/login_button.dart';
import 'package:login/extract_Widgets/logo.dart';
import 'package:login/extract_Widgets/logo_text.dart';
import 'package:login/extract_Widgets/password_field.dart';
import 'package:login/providers/Indoor_Details.dart';
import 'package:login/providers/PasswordModel.dart';
import 'package:login/providers/ThemeProvider.dart';
import 'package:login/extract_Widgets/richtext_field.dart';
import 'package:login/extract_Widgets/username_field.dart';
import 'package:login/providers/payment_provider.dart';
import 'package:login/providers/slot_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (context) => ThemeProvider()),
      ChangeNotifierProvider(create: (context) => PasswordModel()),
      ChangeNotifierProvider(create: (context) => IndoorDetails()),
      ChangeNotifierProvider(create: (context) => PaymentProvider()),
      ChangeNotifierProvider(create: (context) => SlotProvider()),

    ],
    child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
   final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Turf Time',
      theme: themeProvider.currentTheme.copyWith(dividerColor: Colors.transparent),
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(

      body:
      Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(0, 20, 20, 0),
                child: IconButton(
                  icon: Icon(
                    themeProvider.isDarkMode
                        ? Icons.light_mode
                        : Icons.dark_mode,
                  ),
                  onPressed: () {
                    themeProvider.toggleTheme();
                  },
                ),
              ),
            ],
          ),

          Row( mainAxisAlignment:MainAxisAlignment.center,
           children: [
            Logo(),],),
          Padding(
            padding: const EdgeInsets.fromLTRB(0,10,0,0),
            child: LogoText(theme: theme),
          ),

            RichTextField(theme: theme),

            Padding(
              padding: const EdgeInsets.fromLTRB(50,20,50,8),
              child: UsernameField(theme: theme),
            ),

             Padding(
              padding: const EdgeInsets.fromLTRB(50,20,50,8),
              child: PasswordField(theme: theme),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(90,20,90,8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LoginButton(theme: theme)
              
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 10,bottom: 10),
              child: Text("OR",style:theme.textTheme.labelLarge?.copyWith(fontFamily: 'Montserrat',color: theme.colorScheme.onSurface,fontWeight:FontWeight.w600),),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(90,0,90,8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  FacebookLogin(theme: theme),
                ],
              
              ),
            )
        ],
      ),
    );
  }
}