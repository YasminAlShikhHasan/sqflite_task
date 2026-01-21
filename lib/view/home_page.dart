import 'package:flutter/material.dart';
import 'package:sqflite_database/core/sqldb.dart';
import 'package:sqflite_database/view/add_product.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Sqldb sqlDb = Sqldb();
  List products = [];
  Future readData() async {
    List<Map> response = await sqlDb.readData("SELECT * FROM products");
    products.addAll(response);
    if (this.mounted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    readData();
    print(products);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed('addProduct');
        },
        backgroundColor: const Color.fromARGB(255, 147, 106, 221),
        child: Center(child: Icon(Icons.add, color: Colors.white, size: 30)),
      ),

      body: Container(
        padding: EdgeInsets.all(10),
        child: GridView.builder(
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
          ),
          itemBuilder: (context, i) {
            return (products.isNotEmpty)
                ? SizedBox(
                    width: 100,
                    height: 60,
                    child: Card(
                      color: const Color.fromARGB(255, 42, 55, 61),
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
                                    setState(() {});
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
                              " ${products[i]['productName']}",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Text(
                              "${products[i]['quantity']}",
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
                  )
                : Container();
          },
        ),
      ),
    );
  }
}
