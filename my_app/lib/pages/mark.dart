import 'package:flutter/material.dart';

class MarkPage extends StatefulWidget{
  const MarkPage({super.key});

  @override
  State<MarkPage> createState(){
    return MarkPageState();
  }
}

class MarkPageState extends State<MarkPage>{
  
  int count = 0;
  @override
  Widget build(BuildContext context) {

    return Center(
      child: ListView(
        padding: EdgeInsets.all(20),  
        children: [
          ElevatedButton(
            onPressed: (){
              setState(() {
                count++;
              });
            },
            child: const Text('Click Me'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              elevation: 2,
            ),
          ),
          OutlinedButton(
            onPressed: (){}, 
            child: Text('Click Me'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red,
              side: BorderSide(color: Colors.red),
              ),
          ),
          Center(
            child: Text(count.toString()),
          ),
        ],
      ),
    );
  }
}