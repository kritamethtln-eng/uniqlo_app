import 'package:flutter/material.dart';

import 'model/product.dart';

import 'product_detail_page.dart'; // อย่าลืมสร้างไฟล์นี้
 
void main() {

  runApp(const UniqloApp());

}
 
class UniqloApp extends StatelessWidget {

  const UniqloApp({super.key});
 
  @override

  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      home: const HomePage(),

    );

  }

}
 
class HomePage extends StatelessWidget {

  const HomePage({super.key});
 
  @override

  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        backgroundColor: Colors.red,

        iconTheme: const IconThemeData(color: Colors.white),

        title: const Text(

          'UNIQLO',

          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),

        ),

        centerTitle: true,

      ),

      body: ListView.builder(

        itemCount: Product.samples.length,

        itemBuilder: (context, index) {

          // ส่ง context เข้าไปเพื่อให้สั่ง Navigator.push ได้

          return buildProductCard(context, Product.samples[index]);

        },

      ),

    );

  }

}
 
Widget buildProductCard(BuildContext context, Product product) {

  return GestureDetector(

    onTap: () {

      // เมื่อคลิกที่บัตรสินค้า ให้ไปหน้าละเอียด

      Navigator.push(

        context,

        MaterialPageRoute(

          builder: (context) => ProductDetailPage(product: product),

        ),

      );

    },

    child: Card(

      margin: const EdgeInsets.all(10),

      elevation: 4,

      child: Row(

        children: [

          Image.asset(

            product.imageUrl,

            width: 120,

            height: 120,

            fit: BoxFit.cover,

          ),

          const SizedBox(width: 15),

          Expanded(

            child: Column(

              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(

                  product.name,

                  style: const TextStyle(

                    fontSize: 18,

                    fontWeight: FontWeight.bold,

                  ),

                ),

                Text(

                  '฿${product.price.toStringAsFixed(0)}',

                  style: const TextStyle(color: Colors.red, fontSize: 16),

                ),

              ],

            ),

          ),

          const Icon(Icons.chevron_right, color: Colors.grey),

          const SizedBox(width: 10),

        ],

      ),

    ),

  );

}
 