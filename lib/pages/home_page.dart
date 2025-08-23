import 'package:flutter/material.dart';
import 'package:login/extract_Widgets/bottom_navigator.dart';
import 'package:login/extract_Widgets/indoor_card.dart';
import 'package:login/providers/Indoor_Details.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
   final bool isSnackbar;
  const HomePage({super.key, this.isSnackbar = false});
  
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  
  @override
  void initState() {
    super.initState();
    Provider.of<IndoorDetails>(context,listen: false).getIndoorDetails(context);
     if (widget.isSnackbar) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar( SnackBar( backgroundColor: const Color.fromARGB(255, 14, 116, 14), content: Text('Login SuccessFully!',style:TextStyle(fontFamily: 'Montserrat',fontWeight: FontWeight.w800,color: Colors.black),),
        duration: Duration(seconds: 1),// show only 3 seconds
          ),
        );
      });
    }
  }
  
  @override
  Widget build(BuildContext context) {

    final indoorData = Provider.of<IndoorDetails>(context).indoorData;
    var textStyle = TextStyle(fontFamily: 'Montserrat',fontWeight: FontWeight.w500,fontSize: 15 );
    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome Back! Shahzaib",style: textStyle.copyWith(fontSize: 20,fontWeight: FontWeight.bold),),
      backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: Center(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(
              top:30,
              bottom: 30,
              left: 8
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SizedBox(
                    height: 45,
                    width: MediaQuery.of(context).size.width * 0.8,
                    child: SearchBar(
                      hintText: "Search Indoor",
                      hintStyle: WidgetStatePropertyAll(textStyle.copyWith(color: Colors.grey)),
                      textStyle: WidgetStatePropertyAll(textStyle),
                      leading: Icon(Icons.search_sharp,size: 20,color: const Color.fromARGB(255, 0, 100, 0),),
                      padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 16, vertical: 1)),                
                    ),
                  ),
                  IconButton(onPressed:() {
                  }, icon:
                   Icon(Icons.filter_alt,),color: const Color.fromARGB(255, 0, 100, 0),
                   style: ButtonStyle(backgroundColor:WidgetStatePropertyAll(Colors.white),
                   shadowColor: WidgetStatePropertyAll(Colors.grey),elevation:WidgetStatePropertyAll(6)),
                  ),     
                ],
              ),
            ),
             Expanded(
               child: ListView.builder(
                      itemCount: indoorData.length,
                      itemBuilder: (context,index){
                      final displayEach = indoorData[index];
                      return  IndoorCard(displayEach: displayEach, textStyle: textStyle);
                    } 
                ),
             )
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigator(textStyle: textStyle),
    );
  }
}
