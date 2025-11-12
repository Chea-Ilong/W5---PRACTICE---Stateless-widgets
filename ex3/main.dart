import 'package:flutter/material.dart';

enum Product {
  dart(
      name: "Dart",
      description: "the best object language",
      assetPath: "lib/W5/ex3/assets/dart.png"),
  flutter(
      name: "Flutter",
      description: "the best mobile widget library",
      assetPath: "lib/W5/ex3/assets/flutter.png"),
  firebase(
      name: "Firebase",
      description: "the best cloud database",
      assetPath: "lib/W5/ex3/assets/firebase.png");

  final String name;
  final String description;
  final String assetPath;
  const Product(
      {required this.name, required this.description, required this.assetPath});
}

void main() {
  runApp(
    const MaterialApp(
        home: Scaffold(
            backgroundColor: Colors.blue,
            body: Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  ProductCard(product: Product.dart),
                  SizedBox(height: 10),
                  ProductCard(product: Product.flutter),
                  SizedBox(height: 10),
                  ProductCard(product: Product.firebase),
                ],
              ),
            ))),
  );
}

class ProductCard extends StatelessWidget {
  final Product product;
  
  const ProductCard({
    required this.product,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Image(
                    height: 100,
                    fit: BoxFit.contain,
                    image: AssetImage(product.assetPath)),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  product.name,
                  style: TextStyle(fontSize: 40),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text(
                  product.description,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
