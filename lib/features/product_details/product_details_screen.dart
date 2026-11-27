import 'package:flutter/material.dart';

class ProductDetailsScreen extends StatelessWidget {
 final Map product;
  ProductDetailsScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product["name"])),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              product["name"],
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text("Price: ${product["price"]} EGP", style: TextStyle(fontSize: 18)),
            SizedBox(height: 10),
            Text("Brand: ${product["brand"]}", style: TextStyle(fontSize: 16)),
            SizedBox(height: 10),
            Text("Category: ${product["category"]}", style: TextStyle(fontSize: 16)),
            SizedBox(height: 15),
            Text("Description: ${product["description"]}",style: TextStyle(fontSize: 16,),),
          ],
        ),
      ),
    );
  }
}