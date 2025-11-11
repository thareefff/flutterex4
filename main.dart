import 'package:flutter/material.dart'; void main() { 
runApp(MyApp()); 
24CS2016 – Building Applications using Flutter 	URK22CS2007 
} 
class Product { String name; double price; int quantity; 
Product({required this.name, required this.price, required this.quantity}); 
} 
class MyApp extends StatelessWidget { MyApp({super.key}); final List<Product> products = [ 
Product(name: 'Fotail skincare', price: 1200.0, quantity: 2), 
Product(name: 'MamaEarth skincare', price: 2000.0, quantity: 1), 
Product(name: 'Rice and Sushi', price: 1575.0, quantity: 3), 
Product(name: 'Burgers and Fries', price: 300.0, quantity: 1), 
Product(name: 'Hat', price: 2500.0, quantity: 4), 
Product(name: 'Sunglasses', price: 500.0, quantity: 10), 
Product(name: 'Vintage Dress', price: 5000.0, quantity: 1), 
Product(name: 'Mobile phone', price: 40000.0, quantity: 2), 
Product(name: 'Apple Laptop', price: 60000.0, quantity: 1), 
Product(name: 'Apple Ipad', price: 70000.0, quantity: 3), // Add more products as needed 
]; 
 
 
@override 
Widget build(BuildContext context) { return MaterialApp( 	
 		3 
title: 'Product Order History', theme: ThemeData( primarySwatch: Colors.blue, 
), 
home: Scaffold( 
appBar: AppBar( 
title: Text('Product Order History Page'), 
backgroundColor: const Color.fromARGB(255, 231, 171, 245), // Purple color 
), 
body: ListView.builder( 
itemCount: products.length + 1, // Add 1 for the divider at the end itemBuilder: (context, index) { 
if (index == products.length) { // Add a divider at the end return Divider( 
thickness: 2, color: Colors.grey, indent: 16, endIndent: 16, 
); } 
final product = products[index]; return Column( 
children: [ 
ListTile( leading: CircleAvatar( 
 
child: Text(product.name[0]), 
), 
title: Text(product.name), subtitle: Text( 
'Price: \$${product.price.toStringAsFixed(2)}\nQuantity: ${product.quantity}'), trailing: TextButton( style: TextButton.styleFrom( 
backgroundColor: 
const Color.fromARGB(255, 231, 171, 245), // Purple color 
foregroundColor: Colors.white, // Text color 
), 
onPressed: () { 
showDialog( context: context, 
builder: (context) => AlertDialog( title: Text('Product Order Details'), content: Text( 
"${product.name} ordered at \$${product.price.toStringAsFixed(2)}\nQuantity: ${product.quantity}"), 
actions: [ 
TextButton( onPressed: () => Navigator.pop(context), child: Text('Close'), 
), 
], 
)); 
}, 
child: Text('Click to Order more!'), 
), 
onTap: () { 
ScaffoldMessenger.of(context).showSnackBar( 
SnackBar( content: Text('You clicked on ${product.name}'), duration: Duration(seconds: 2), 
), 
); 
} 
} 
