import 'package:flutter/material.dart';
import 'package:sqflite_database/view/home_page.dart';

class ShoppingListPage extends StatefulWidget {
  const ShoppingListPage({super.key});

  @override
  State<ShoppingListPage> createState() => _ShoppingListPageState();
}

class _ShoppingListPageState extends State<ShoppingListPage> {
  int selectedIndx = 0;
  final List<Widget> _widgetOptions = <Widget>[
 const HomePage(),
   
];
  
  void _onItemTapped(int index) {
    setState(() {
      selectedIndx = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar:  BottomNavigationBar(
        showSelectedLabels: true,
        backgroundColor: const Color.fromARGB(255, 42, 55, 61),
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            label: 'Grid',
            icon: Icon(Icons.window,color: Colors.white,)
              
          ),
          BottomNavigationBarItem(
              label: 'History',
              backgroundColor: Colors.white,
              icon: Icon(
                Icons.history,
              color: Colors.white,)
              ),
          BottomNavigationBarItem(
            label: 'Settings',
            icon: Icon(Icons.settings,color: Colors.white,)
               
          ),
         
         
        ],
        selectedLabelStyle: TextStyle(color: Colors.purple),
        unselectedLabelStyle:TextStyle(color: Colors.white), 
        currentIndex: selectedIndx,
        onTap: (val) {
          setState(() {
            selectedIndx = val;
          });
        },
      ),
        
      
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 147, 106, 221),
        centerTitle: true,
        title: Text(
          'Shopping List',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
        ),
        actions: [
          PopupMenuButton<String>(
            onSelected: (String result) {},
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem(child: Text("data")),
            ],
          ),
        ],
      ),
      body:  IndexedStack(
          index: selectedIndx,
          children: _widgetOptions,
        ),
    );
  }
}
