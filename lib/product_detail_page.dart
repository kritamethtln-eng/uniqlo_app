import 'package:flutter/material.dart';
import 'model/product.dart';
class ProductDetailPage extends StatefulWidget {

  final Product product;

  const ProductDetailPage({super.key, required this.product});
 
  @override

  State<ProductDetailPage> createState() => _ProductDetailPageState();

}
 
class _ProductDetailPageState extends State<ProductDetailPage> {

  int _quantity = 1;
 
  @override

  Widget build(BuildContext context) {

    // คำนวณราคาสุทธิโดยอัตโนมัติ

    double totalPrice = widget.product.price * _quantity;
 
    return Scaffold(

      appBar: AppBar(

        backgroundColor: Colors.red,

        foregroundColor: Colors.white,

        title: const Text('Product Detail'),

      ),

      body: SingleChildScrollView(

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Image.asset(

              widget.product.imageUrl,

              width: double.infinity,

              height: 350,

              fit: BoxFit.cover,

            ),

            Padding(

              padding: const EdgeInsets.all(20.0),

              child: Column(

                crossAxisAlignment: CrossAxisAlignment.start,

                children: [

                  Text(

                    widget.product.name,

                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),

                  ),

                  const SizedBox(height: 10),

                  Text(

                    '฿${widget.product.price.toStringAsFixed(0)}',

                    style: const TextStyle(fontSize: 22, color: Colors.red, fontWeight: FontWeight.bold),

                  ),

                  const Divider(height: 30),

                  const Text(

                    'Description',

                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),

                  ),

                  const SizedBox(height: 8),

                  Text(

                    widget.product.description, // ข้อมูลภาษาอังกฤษจาก Model

                    style: const TextStyle(fontSize: 16, color: Colors.black87),

                  ),

                  const SizedBox(height: 30),

                  const Text(

                    'Quantity',

                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),

                  ),

                  const SizedBox(height: 15),

                  // ส่วนของปุ่มเพิ่ม/ลดจำนวน

                  Row(

                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [

                      IconButton(

                        onPressed: () {

                          if (_quantity > 1) setState(() => _quantity--);

                        },

                        icon: const Icon(Icons.remove_circle_outline, size: 35),

                      ),

                      Padding(

                        padding: const EdgeInsets.symmetric(horizontal: 25),

                        child: Text(

                          '$_quantity',

                          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),

                        ),

                      ),

                      IconButton(

                        onPressed: () {

                          setState(() => _quantity++);

                        },

                        icon: const Icon(Icons.add_circle_outline, size: 35, color: Colors.red),

                      ),

                    ],

                  ),

                  const Divider(height: 40),

                  // แสดงราคาสุทธิที่อัปเดตตามจำนวน

                  Row(

                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [

                      const Text(

                        'Total Amount:',

                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),

                      ),

                      Text(

                        '฿${totalPrice.toStringAsFixed(2)}',

                        style: const TextStyle(

                          fontSize: 26, 

                          fontWeight: FontWeight.bold, 

                          color: Colors.red

                        ),

                      ),

                    ],

                  ),

                ],

              ),

            ),

          ],

        ),

      ),

      bottomNavigationBar: Padding(

        padding: const EdgeInsets.all(16.0),

        child: ElevatedButton(

          onPressed: () {},

          style: ElevatedButton.styleFrom(

            backgroundColor: Colors.red,

            padding: const EdgeInsets.symmetric(vertical: 15),

          ),

          child: const Text('ADD TO CART', style: TextStyle(fontSize: 18, color: Colors.white)),

        ),

      ),

    );

  }

}
 