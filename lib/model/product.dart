class Product {
  String name;
  String imageUrl;
  double price; // เพิ่มตัวแปรราคา
  String description; // เพิ่มตัวแปรรายละเอียด (ภาษาอังกฤษ)
  // แก้ Constructor ให้รับค่าครบทั้ง 4 ตัว
  Product(this.name, this.imageUrl, this.price, this.description);
  static List<Product> samples = [
    Product(
      'AIRism T-Shirt (White)', 
      'assets/images/76_1_2_1_0375_0375.jpg', 
      590.0, 
      'Smooth and quick-drying AIRism fabric with a clean, matte texture. Perfect for hot weather.'
    ),
    Product(
      'AIRism Long Sleeve', 
      'assets/images/55001-men-long-sleeve-shirt-black-nologo-07-scaled.jpg', 
      790.0, 
      'High-performance long sleeve shirt featuring AIRism technology for ultimate comfort and breathability.'
    ),
    Product(
      'Casual AIRism Top', 
      'assets/images/A2A233.jpg', 
      590.0, 
      'Comfortable casual top made from stretch fabric. Designed for a sleek and modern look.'
    ),
    Product(
      'Basic Cotton T-Shirt', 
      'assets/images/basic_tshirt_front.jpg', 
      390.0, 
      '100% premium cotton material. Soft to the touch and durable for everyday wear.'
    ),
    Product(
      'Graphic Tee', 
      'assets/images/download.png', 
      590.0, 
      'Stylish graphic print on high-quality fabric. A versatile piece for any casual outfit.'
    ),
    Product(
      'Active Wear Shirt', 
      'assets/images/product-tshirt-01.png', 
      490.0, 
      'Quick-dry technology keeps you fresh during workouts. Lightweight and flexible.'
    ),
    Product(
      'Premium AIRism Tee', 
      'assets/images/PZnhTOtr5D3rd9oc9sC5ZlNzVt4dRMUwXU4VQnUJ9UsM83d.jpg', 
      990.0, 
      'Our highest quality AIRism fabric. Silky smooth texture with a premium finish.'
    ),
    Product(
      'Fashion Top', 
      'assets/images/types-of-tops-2.jpg', 
      690.0, 
      'Modern design with a comfortable fit. Great for layering or wearing on its secretary.'
    ),
    Product(
      'Essential T-Shirt', 
      'assets/images/unnamed.jpg', 
      390.0, 
      'The essential basic tee every wardrobe needs. Clean lines and comfortable fit.'
    ),
    Product(
      'Oversized AIRism Tee', 
      'assets/images/zu.jpg', 
      590.0, 
      'Trendy oversized silhouette with AIRism performance. Stay cool and stylish.'
    ),
  ];
}
 