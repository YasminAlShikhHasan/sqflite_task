import 'package:flutter/material.dart';
import 'package:sqflite_database/core/sqldb.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Sqldb sqlDb = Sqldb();
  bool isLoading = true;
  List products = [];
  Future readData() async {
    List<Map> response = await sqlDb.readData("SELECT * FROM notes");
    products.add(response);
    isLoading = false;
    if (this.mounted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    readData();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed('addProduct');
        },
        backgroundColor: Colors.purple[800],
        child: Center(child: Icon(Icons.add, color: Colors.white, size: 30)),
      ),
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent[100],
        title: Text('HOME PAGE', style: TextStyle(color: Colors.white)),
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          ),
          itemBuilder: (context, i) {
            return SizedBox(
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
                        child: IconButton(
                          onPressed: () async {
                            int response = await sqlDb.deleteData('''
                     DELETE FROM PRODUCTS WHERE id =${products[i]['id']}
''');
                            if (response > 0) {
                              print(response);
                              products.removeWhere(
                                (element) =>
                                    (element['id'] == products[i]['id']),
                              );
                              setState(() {
                                
                              });
                            }
                          },
                          icon: Icon(
                            Icons.delete,
                            color: Colors.white,
                            size: 20,
                          ),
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
            );
          },
        ),
      ),
    );
  }
}
