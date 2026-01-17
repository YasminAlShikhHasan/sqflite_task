import 'package:flutter/material.dart';

class ShoppingListPage extends StatefulWidget {
  const ShoppingListPage({super.key});

  @override
  State<ShoppingListPage> createState() => _ShoppingListPageState();
}

class _ShoppingListPageState extends State<ShoppingListPage> {
  int selectedIndx = 0;
  final List<Widget> option = <Widget>[
    Text('Grid'),
    Text('History'),
    Text('Settings'),
  ];
  void _onItemTapped(int index) {
    setState(() {
      selectedIndx = index;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(items: const <BottomNavigationBarItem>[
        BottomNavigationBarItem(icon:Icon(Icons.window,
        ),label: 'Grid'),
         BottomNavigationBarItem(icon:Icon(Icons.history,
        ),label: 'Grid'),
         BottomNavigationBarItem(icon:Icon(Icons.settings,
        ),label: 'Grid'),
      ],
      currentIndex: selectedIndx,
      selectedItemColor: const Color.fromARGB(255, 147, 106, 221),
      onTap: _onItemTapped,),
      
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 147, 106, 221),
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
      body: Container(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Expanded(
              child: GridView(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                ),
                children: [
                  SizedBox(
                    width: 100,
                    height: 60,
                    child: Card(
                      color: Colors.blueGrey,
                      child: Center(
                        child: Column(
                          spacing: 3,
                          children: [
                            Align(
                              alignment: Alignment.topRight,
                              child: Icon(
                                Icons.delete,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                            Text(
                              'data',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              'data',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
