import 'package:flutter/material.dart';
import 'package:sqflite_database/core/sqldb.dart';
import 'package:sqflite_database/view/home_page.dart';
import 'package:sqflite_database/view/shopping_list_page.dart';

class AddProduct extends StatefulWidget {
  const AddProduct({super.key});

  @override
  State<AddProduct> createState() => _AddProductState();
}

Sqldb sqldb = Sqldb();
TextEditingController productName = TextEditingController();
TextEditingController quantity = TextEditingController();

class _AddProductState extends State<AddProduct> {
  GlobalKey<FormState> globalKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.blueGrey[700],
        title: Padding(
          padding: const EdgeInsets.all(10),
          child: Text(
            "Add New Item",
            style: TextStyle(
              fontSize: 16,
              color: Colors.white,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        centerTitle: true,
        leading: Icon(Icons.arrow_back_ios, color: Colors.white, size: 30),
      ),
      body: Container(
        padding: EdgeInsets.all(10),
        margin: EdgeInsets.all(20),
        child: Form(
          key: globalKey,
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: Text(
                    "Product Name:",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ),
              ),
              TextField(
                controller: productName,
                decoration: InputDecoration(
                  hint: Text('e.g: orange'),
                  hintStyle: TextStyle(color: Colors.white),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Text(
                    "Quantity:",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              TextFormField(
                autovalidateMode: AutovalidateMode.always,
                controller: quantity,
                validator: (val) {
                  if (double.tryParse(val!) == null) {
                    return 'please enter number only';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hint: Text('e.g:5'),
                  hintStyle: TextStyle(color: Colors.white),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 100),
                child: SizedBox(
                  width: double.infinity,
                  height: 60,
                  child: InkWell(
                    onTap: () async {
                      int response = await sqldb.insertData('''
                         INSERT INTO products (productName,quantity)
                         VALUES("${productName.text}","${quantity.text}")
                        ''');
                      print(response);
                      if (response > 0) {
                        Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context)=> ShoppingListPage()), (route)=>false);
                      }
                    },
                    child: Container(
                      alignment: Alignment.bottomCenter,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Colors.deepPurple[300],
                      ),
                      child: Center(
                        child: Text(
                          'Save Product',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
