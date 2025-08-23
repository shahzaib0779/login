import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:login/pages/home_page.dart';

class BookingSuccessPage extends StatefulWidget {
  @override
  _BookingSuccessPageState createState() => _BookingSuccessPageState();
}

class _BookingSuccessPageState extends State<BookingSuccessPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();

    // Card animation setup
    _controller =
        AnimationController(vsync: this, duration: Duration(milliseconds: 600));
    _scaleAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.easeOutBack);
    _controller.forward();

    // Confetti setup
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 2));
    _confettiController.play(); // start when page opens
  }

  @override
  void dispose() {
    _controller.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var textStyle = TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold,fontFamily: "Montserrat");
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 🎉 Confetti
            ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              numberOfParticles: 30,
              gravity: 0.4,
            ),
        
            // ✅ Success Card
            ScaleTransition(
              scale: _scaleAnimation,
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 10,
                child: Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check_circle,
                          color: Theme.of(context).colorScheme.primary, size: 70),
                      SizedBox(height: 20),
                      Text(
                        "Booked Successfully",
                        style: textStyle,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20,),

            ElevatedButton(onPressed:() {
              
             Navigator.pushAndRemoveUntil( context, MaterialPageRoute(builder: (context) => HomePage()),
            (Route<dynamic> route) => false,
);
            }, 
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              padding: EdgeInsets.fromLTRB(16,20,16,20),
            ),
            
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.home,color: Theme.of(context).colorScheme.onSurface,),
                Text("Back to HomePage",style:textStyle.copyWith(fontSize: 15,color: Theme.of(context).colorScheme.onSurface))

              ],
            ))
          ],
        ),
      ),
    );
  }
}
