
import 'package:flutter/material.dart';
import 'package:my_app/pages/mark.dart';
import 'package:my_app/pages/home.dart';
import 'package:my_app/pages/message.dart';
import 'package:my_app/pages/favorite.dart';

void main()=> runApp(MyApp());

class MyApp extends StatefulWidget{
  const MyApp({super.key});

  @override
  State<MyApp> createState() {
    return MyAppState();
  }
}

class MyAppState extends State<MyApp>{

  final List pages = [
    HomePage(),
    MessagePage(),
    FavoritePage(),
    MarkPage(),
  ];
  Color bg = Colors.white;

  int pageIndex = 0;

  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'flutter Listview',
      home: Scaffold(
        backgroundColor: bg,
        appBar: AppBar(
          title: Text('listview'),
        ),
        body: pages[pageIndex],
        bottomNavigationBar: NavigationBar(
          selectedIndex: pageIndex,
          onDestinationSelected: (int index){
            setState(() {
              pageIndex = index;
            });
          },
          destinations: [
            NavigationDestination(
              icon: Icon(Icons.home),
              label: 'Home'
            ),
            NavigationDestination(
              icon: Icon(Icons.message),
              label: 'Messages'
            ),
            NavigationDestination(
              icon: Icon(Icons.heart_broken),
              label: 'Favorites'
            ),
            NavigationDestination(
              icon: Icon(Icons.mark_as_unread),
              label: 'Mark as Unread'
            ),
            
          ]),
      ),
    );
  }
}