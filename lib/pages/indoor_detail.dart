import 'package:flutter/material.dart';
import 'package:login/extract_Widgets/bottom_navigator.dart';
import 'package:login/extract_Widgets/indoor_card.dart';
import 'package:login/models/Indoor.dart';
import 'package:login/pages/slot_selection.dart';

class IndoorDetail extends StatefulWidget {
  final Indoor details;
  final TextStyle textStyle;
  const IndoorDetail({super.key, required this.details, required this.textStyle});

  @override
  State<IndoorDetail> createState() => _IndoorDetailState();
}

class _IndoorDetailState extends State<IndoorDetail> {
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.details.name,style: widget.textStyle.copyWith(fontWeight: FontWeight.bold,fontSize: 20),),
        backgroundColor: theme.colorScheme.primary,
      ),
      body: ListView(
        padding: EdgeInsets.only(bottom: 15),
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IndoorCard(displayEach: widget.details, textStyle: widget.textStyle, isExpand: true, isDetail: true,),
             SizedBox(height: 16),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text("Indoor Images", style: widget.textStyle.copyWith(fontWeight: FontWeight.bold, fontSize: 18,),),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.9,
                    height: 250,
                    child: PageView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: widget.details.images.length,
                      itemBuilder: (context, index) {
                        return ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.network(
                            widget.details.images[index],
                            fit: BoxFit.cover,
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 16),
              Card(
                margin: EdgeInsets.all(12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.black12),
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text("Details", style: widget.textStyle.copyWith(fontSize: 18, fontWeight: FontWeight.bold),),
                    ),
                    Divider(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    ListTile(
                      leading: Icon(Icons.location_on, color: const Color.fromARGB(255, 19, 88, 22)),
                      title: Text("Location", style: widget.textStyle),
                      subtitle: Text(widget.details.location, style: widget.textStyle),
                    ),
                    Divider(color: Theme.of(context).colorScheme.primary,),
                    ListTile(
                      leading: Icon(Icons.phone, color: Colors.blue),
                      title: Text("Phone", style: widget.textStyle,),
                      subtitle: Text(widget.details.phone, style: widget.textStyle),
                    ),
                    Divider(color: Theme.of(context).colorScheme.primary,),
                    ListTile(
                      leading: Icon(Icons.attach_money, color: Colors.orange),
                      title: Text("Price", style: widget.textStyle),
                      subtitle: Text("PKR ${widget.details.price}/hour ", style: widget.textStyle),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                   Navigator.push(context, MaterialPageRoute(builder:(context) =>SlotSelection(data: widget.details) ));
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: theme.colorScheme.onSurface,
                  side: BorderSide(color: Colors.black, width: 1)
                ),
                child: Text(
                  "Select Slots",
                  style: theme.textTheme.labelLarge?.copyWith(
                    fontFamily: 'Montserrat',
                    color: theme.colorScheme.onSurface,
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    height: 2.5
                  )
                ),
              ),
            ],
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigator(textStyle: widget.textStyle),
    );
  }
}