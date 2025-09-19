import 'package:flutter/material.dart';

void main() {
  runApp(const Cet145Store());
}

// --------------------------
// MODEL
// --------------------------
enum ProductSize { s, m, l, xl, xxl }

class Product {
  final String name;
  final String brand;
  final ProductSize size;
  final double price;
  final String frontImageUrl;
  final String backImageUrl;

  Product({
    required this.name,
    required this.brand,
    required this.size,
    required this.price,
    required this.frontImageUrl,
    required this.backImageUrl,
  });
}

// --------------------------
// MAIN APP
// --------------------------
class Cet145Store extends StatelessWidget {
  const Cet145Store({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "CET 145 STORE",
      theme: ThemeData(
        primarySwatch: Colors.orange,
      ),
      home: const HomePage(),
    );
  }
}

// --------------------------
// HOME PAGE
// --------------------------
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Product> products = [
    Product(
      name: "เสื้อยืดสีเทา",
      brand: "Polo",
      size: ProductSize.m,
      price: 799,
      frontImageUrl:
          "https://www.derndai.com/wp-content/uploads/2022/05/%E0%B9%81%E0%B8%9A%E0%B8%9A%E0%B9%80%E0%B8%AA%E0%B8%B7%E0%B9%89%E0%B8%AD%E0%B9%82%E0%B8%9B%E0%B9%82%E0%B8%A5%E0%B8%9E%E0%B8%B4%E0%B8%A1%E0%B8%9E%E0%B9%8C%E0%B8%A5%E0%B8%B2%E0%B8%A2-550x550.jpg",
      backImageUrl:
          "https://www.derndai.com/wp-content/uploads/2022/05/%E0%B9%81%E0%B8%9A%E0%B8%9A%E0%B9%80%E0%B8%AA%E0%B8%B7%E0%B9%89%E0%B8%AD%E0%B9%82%E0%B8%9B%E0%B9%82%E0%B8%A5%E0%B8%9E%E0%B8%B4%E0%B8%A1%E0%B8%9E%E0%B9%8C%E0%B8%A5%E0%B8%B2%E0%B8%A2-550x550.jpg",
    ),
    Product(
      name: "เสื้อโปโลสีเทา",
      brand: "โปโล",
      size: ProductSize.l,
      price: 900,
      frontImageUrl:
          "https://img.th.my-best.com/product_images/b778a1e7ec5511fbba791413728dcae3.png?ixlib=rails-4.3.1&q=70&lossless=0&w=800&h=800&fit=clip&s=c6b14ccc36621ac2371bd6772d2fc30c",
      backImageUrl:
          "https://png.pngtree.com/png-vector/20241210/ourlarge/pngtree-gray-polo-shirt-mockup-front-and-back-view-for-clothing-design-png-image_14654640.png",
    ),
    Product(
      name: "เสื้อโปโลสีดำ",
      brand: "โปโล",
      size: ProductSize.l,
      price: 900,
      frontImageUrl:
          "https://ae01.alicdn.com/kf/Sa9080fcb8a7f4abb9294a7425e051c26J.jpg?width=790&height=1024&hash=1814",
      backImageUrl:
          "https://ae01.alicdn.com/kf/Sa9080fcb8a7f4abb9294a7425e051c26J.jpg?width=790&height=1024&hash=1814",
    ),
     Product(
      name: "เสื้อคอปกชมพู",
      brand: "โปโล",
      size: ProductSize.l,
      price: 1200,
      frontImageUrl:
          "https://img.freepik.com/premium-psd/two-shirts-with-logo-brand-name-polo_1130573-219760.jpg?semt=ais_incoming&w=740&q=80",
      backImageUrl:
          "https://img.freepik.com/premium-psd/two-shirts-with-logo-brand-name-polo_1130573-219760.jpg?semt=ais_incoming&w=740&q=80",
    ),
    Product(
      name: "เสื้อยืด",
      brand: "โปโล",
      size: ProductSize.l,
      price: 1200,
      frontImageUrl:
          "https://st.depositphotos.com/11342704/57418/v/1600/depositphotos_574180926-stock-illustration-blue-polo-shirt-mockup-template.jpg",
      backImageUrl:
          "https://st.depositphotos.com/11342704/57418/v/1600/depositphotos_574180926-stock-illustration-blue-polo-shirt-mockup-template.jpg",
    ),
    Product(
      name: "เสื้อกีฬา",
      brand: "โปโล",
      size: ProductSize.l,
      price: 1200,
      frontImageUrl:
          "https://st.depositphotos.com/11342704/59931/v/1600/depositphotos_599315134-stock-illustration-green-polo-shirt-mockup-template.jpg",
      backImageUrl:
          "https://st.depositphotos.com/11342704/59931/v/1600/depositphotos_599315134-stock-illustration-green-polo-shirt-mockup-template.jpg",
    ),
    Product(
      name: "เสื้อกีฬา",
      brand: "โปโล",
      size: ProductSize.l,
      price: 1200,
      frontImageUrl:
          "https://st3.depositphotos.com/11342704/35586/v/450/depositphotos_355868772-stock-illustration-polo-shirt-mockup-template-design.jpg",
      backImageUrl:
          "https://st3.depositphotos.com/11342704/35586/v/450/depositphotos_355868772-stock-illustration-polo-shirt-mockup-template-design.jpg",
    ),
     Product(
      name: "เสื้อกีฬา",
      brand: "โปโล",
      size: ProductSize.l,
      price: 1200,
      frontImageUrl:
          "https://st2.depositphotos.com/11342704/50988/v/450/depositphotos_509886764-stock-illustration-blue-polo-shirt-mockup-template.jpg",
      backImageUrl:
          "https://st2.depositphotos.com/11342704/50988/v/450/depositphotos_509886764-stock-illustration-blue-polo-shirt-mockup-template.jpg",
    ),
  ];

  void _addProduct() {
    // ตอนนี้เป็น mockup, ถ้าจะทำเพิ่มสินค้าแบบฟอร์มสามารถเพิ่มหน้า Insert ได้
    setState(() {
      products.add(
        Product(
          name: "เสื้อคอปกสีดำ",
          brand: "Polo",
          size: ProductSize.s,
          price: 650,
          frontImageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ_dxwHGdTDPwTakYcblJdhOOYHURe-HY2YyA&s",
          backImageUrl: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ_dxwHGdTDPwTakYcblJdhOOYHURe-HY2YyA&s",
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "CET 145 STORE",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.orange[300],
      ),
      backgroundColor: Colors.white,
      body: products.isEmpty
          ? const Center(
              child: Text("ยังไม่มีสินค้า", style: TextStyle(fontSize: 18)),
            )
          : ListView.builder(
              itemCount: products.length,
              itemBuilder: (ctx, i) {
                final p = products[i];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.all(8),
                  child: ListTile(
                    leading: Image.network(
                      p.frontImageUrl,
                      width: 56,
                      height: 56,
                      fit: BoxFit.cover,
                    ),
                    title: Text(
                      p.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("แบรนด์: ${p.brand}"),
                        Text("ขนาด: ${p.size.name.toUpperCase()}"),
                        Text("ราคา: ${p.price} บาท",
                            style: const TextStyle(
                                color: Colors.orange,
                                fontWeight: FontWeight.bold)),
                      ],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailPage(product: p),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addProduct,
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add),
      ),
    );
  }
}

// --------------------------
// DETAIL PAGE
// --------------------------
class DetailPage extends StatelessWidget {
  final Product product;
  const DetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(product.name, style: const TextStyle(color: Colors.black)),
        centerTitle: true,
        backgroundColor: Colors.orange[300],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(product.frontImageUrl,
                height: 300, width: double.infinity, fit: BoxFit.cover),
            const SizedBox(height: 10),
            Image.network(product.backImageUrl,
                height: 300, width: double.infinity, fit: BoxFit.cover),
            const SizedBox(height: 10),
            ListTile(
              title: Text(
                "${product.name} (${product.brand})",
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("ขนาด: ${product.size.name.toUpperCase()}"),
                  Text("ราคา: ${product.price} บาท",
                      style: const TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                          fontSize: 16)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}