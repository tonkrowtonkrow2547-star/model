import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/home.dart';

void main() {
  runApp(const Cet145Store());
}

enum ProductType { polo, tShirt }
enum ProductSize { s, m, l, xl, xxl }

class Product {
  String name;
  String brand;
  ProductType type;
  ProductSize size;
  String chestSize;
  String frontImageUrl;
  String backImageUrl;
  double price;

  Product({
    required this.name,
    required this.brand,
    required this.type,
    required this.size,
    required this.chestSize,
    required this.frontImageUrl,
    required this.backImageUrl,
    required this.price,
  });
}

class Cet145Store extends StatelessWidget {
  const Cet145Store({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CET STORE 145',
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Product> _products = [
    Product(
      name: "เสื้อยืดสีเทา",
      brand: "N",
      type: ProductType.tShirt,
      size: ProductSize.m,
      chestSize: "38",
      frontImageUrl: "https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/39970ae8-b7f3-4616-8f51-1140a9c5b1c6/AS+M+NK+DF+ACD25+TOP+SS+HBR.png", // 🔹 ใส่ URL รูปด้านหน้า
      backImageUrl: "https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/488ea9f1-6925-4f3b-a7cc-affbb648a85b/AS+M+NK+DF+ACD25+TOP+SS+HBR.png",  // 🔹 ใส่ URL รูปด้านหลัง
      price: 799,
    ),
    Product(
      name: "เสื้อยืดบาเซโลน่า",
      brand: "N",
      type: ProductType.tShirt,
      size: ProductSize.l,
      chestSize: "40",
      frontImageUrl: "https://static.nike.com/a/images/t_PDP_936_v1/f_auto,q_auto:eco/fc7059f3-6f2d-4c38-a39f-1c5c1e876e74/FCB+M+NK+T90+REMIX+TEE.png",
      backImageUrl: "https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/4d72cee8-1d54-4776-adaf-659ab6003e07/FCB+M+NK+T90+REMIX+TEE.png",
      price: 1800,
    ),
    Product(
      name: "เสื้อลิเวอร์พูล 25/26",
      brand: "N",
      type: ProductType.polo,
      size: ProductSize.s,
      chestSize: "36",
      frontImageUrl: "https://assets.adidas.com/images/w_383,h_383,f_auto,q_auto,fl_lossy,c_fill,g_auto/491ba500514f4157819c4f8956b0df68_9366/%E0%B9%80%E0%B8%AA%E0%B8%B7%E0%B9%89%E0%B8%AD%E0%B9%81%E0%B8%82%E0%B9%88%E0%B8%87%E0%B9%80%E0%B8%81%E0%B8%A3%E0%B8%94%E0%B8%99%E0%B8%B1%E0%B8%81%E0%B9%80%E0%B8%95%E0%B8%B0%E0%B8%8A%E0%B8%B8%E0%B8%94%E0%B9%80%E0%B8%AB%E0%B8%A2%E0%B9%89%E0%B8%B2-liverpool-fc-25-26.jpg",
      backImageUrl: "https://assets.adidas.com/images/h_2000,f_auto,q_auto,fl_lossy,c_fill,g_auto/e364eae59a87467088854737dfb51cad_9366/Liverpool_FC_25-26_JY4237_HM3_hover.jpg",
      price: 850,
    ),
    Product(
      name: "เสื้อยืดสีชมพู",
      brand: "N",
      type: ProductType.tShirt,
      size: ProductSize.xl,
      chestSize: "42",
      frontImageUrl: "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_500,h_500/global/632144/65/mod01/fnd/THA/fmt/png/%E0%B9%80%E0%B8%AA%E0%B8%B7%E0%B9%89%E0%B8%AD%E0%B8%A2%E0%B8%B7%E0%B8%94%E0%B8%97%E0%B8%A3%E0%B8%87%E0%B9%82%E0%B8%AD%E0%B9%80%E0%B8%A7%E0%B8%AD%E0%B8%A3%E0%B9%8C%E0%B9%84%E0%B8%8B%E0%B8%AA%E0%B9%8C%E0%B9%81%E0%B8%95%E0%B9%88%E0%B8%87%E0%B8%88%E0%B8%B5%E0%B8%9A-DARE-TO-%E0%B8%AA%E0%B8%B3%E0%B8%AB%E0%B8%A3%E0%B8%B1%E0%B8%9A%E0%B8%9C%E0%B8%B9%E0%B9%89%E0%B8%AB%E0%B8%8D%E0%B8%B4%E0%B8%87",
      backImageUrl: "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_2000,h_2000/global/632144/65/mod02/fnd/THA/fmt/png/%E0%B9%80%E0%B8%AA%E0%B8%B7%E0%B9%89%E0%B8%AD%E0%B8%A2%E0%B8%B7%E0%B8%94%E0%B8%97%E0%B8%A3%E0%B8%87%E0%B9%82%E0%B8%AD%E0%B9%80%E0%B8%A7%E0%B8%AD%E0%B8%A3%E0%B9%8C%E0%B9%84%E0%B8%8B%E0%B8%AA%E0%B9%8C%E0%B9%81%E0%B8%95%E0%B9%88%E0%B8%87%E0%B8%88%E0%B8%B5%E0%B8%9A-DARE-TO-%E0%B8%AA%E0%B8%B3%E0%B8%AB%E0%B8%A3%E0%B8%B1%E0%B8%9A%E0%B8%9C%E0%B8%B9%E0%B9%89%E0%B8%AB%E0%B8%8D%E0%B8%B4%E0%B8%87",
      price: 650,
    ),
    Product(
      name: "เสื้อโปโลเขียว",
      brand: "N",
      type: ProductType.polo,
      size: ProductSize.l,
      chestSize: "40",
      frontImageUrl: "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_500,h_500/global/632146/35/mod01/fnd/THA/fmt/png/%E0%B9%81%E0%B8%88%E0%B9%87%E0%B8%84%E0%B9%80%E0%B8%81%E0%B9%87%E0%B8%95%E0%B8%81%E0%B8%B5%E0%B8%AC%E0%B8%B2%E0%B8%97%E0%B8%A3%E0%B8%87%E0%B8%84%E0%B8%A3%E0%B8%AD%E0%B8%9B%E0%B9%80%E0%B8%82%E0%B9%89%E0%B8%B2%E0%B8%A3%E0%B8%B9%E0%B8%9B-DARE-TO-%E0%B8%AA%E0%B8%B3%E0%B8%AB%E0%B8%A3%E0%B8%B1%E0%B8%9A%E0%B8%9C%E0%B8%B9%E0%B9%89%E0%B8%AB%E0%B8%8D%E0%B8%B4%E0%B8%87",
      backImageUrl: "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_2000,h_2000/global/632146/35/mod04/fnd/THA/fmt/png/%E0%B9%81%E0%B8%88%E0%B9%87%E0%B8%84%E0%B9%80%E0%B8%81%E0%B9%87%E0%B8%95%E0%B8%81%E0%B8%B5%E0%B8%AC%E0%B8%B2%E0%B8%97%E0%B8%A3%E0%B8%87%E0%B8%84%E0%B8%A3%E0%B8%AD%E0%B8%9B%E0%B9%80%E0%B8%82%E0%B9%89%E0%B8%B2%E0%B8%A3%E0%B8%B9%E0%B8%9B-DARE-TO-%E0%B8%AA%E0%B8%B3%E0%B8%AB%E0%B8%A3%E0%B8%B1%E0%B8%9A%E0%B8%9C%E0%B8%B9%E0%B9%89%E0%B8%AB%E0%B8%8D%E0%B8%B4%E0%B8%87",
      price: 900,
    ),
    Product(
      name: "เสื้อยืดกล้ามขาว",
      brand: "N",
      type: ProductType.tShirt,
      size: ProductSize.m,
      chestSize: "38",
      frontImageUrl: "https://static.nike.com/a/images/c_limit,w_592,f_auto/t_product_v1/084c3dfe-e72c-4c0b-aa54-a1ee80198f17/AS+M+NP+DF+TOP+SL+TIGHT.png",
      backImageUrl: "https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/a9979986-0266-4bd1-b1b0-c949c0f3b15a/AS+M+NP+DF+TOP+SL+TIGHT.png",
      price: 550,
    ),
    Product(
      name: "เสื้อบราซิล",
      brand: "N",
      type: ProductType.polo,
      size: ProductSize.xxl,
      chestSize: "44",
      frontImageUrl: "https://static.nike.com/a/images/c_limit,w_592,f_auto/t_product_v1/4d8cd5c8-12b2-42ac-9bdd-93549d1c5674/CBF+M+NK+DF+STAD+JSY+SS+HM.png",
      backImageUrl: "https://static.nike.com/a/images/t_PDP_1728_v1/f_auto,q_auto:eco/5c7ebf6b-971b-4cb6-bdb6-1b056460445e/CBF+M+NK+DF+STAD+JSY+SS+HM.png",
      price: 1000,
    ),
    Product(
      name: "เสื้อยืดสีดำ",
      brand: "N",
      type: ProductType.tShirt,
      size: ProductSize.s,
      chestSize: "36",
      frontImageUrl: "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_500,h_500/global/632144/01/mod01/fnd/THA/fmt/png/%E0%B9%80%E0%B8%AA%E0%B8%B7%E0%B9%89%E0%B8%AD%E0%B8%A2%E0%B8%B7%E0%B8%94%E0%B8%97%E0%B8%A3%E0%B8%87%E0%B9%82%E0%B8%AD%E0%B9%80%E0%B8%A7%E0%B8%AD%E0%B8%A3%E0%B9%8C%E0%B9%84%E0%B8%8B%E0%B8%AA%E0%B9%8C%E0%B9%81%E0%B8%95%E0%B9%88%E0%B8%87%E0%B8%88%E0%B8%B5%E0%B8%9A-DARE-TO-%E0%B8%AA%E0%B8%B3%E0%B8%AB%E0%B8%A3%E0%B8%B1%E0%B8%9A%E0%B8%9C%E0%B8%B9%E0%B9%89%E0%B8%AB%E0%B8%8D%E0%B8%B4%E0%B8%87",
      backImageUrl: "https://images.puma.com/image/upload/f_auto,q_auto,b_rgb:fafafa,w_2000,h_2000/global/632144/01/mod02/fnd/THA/fmt/png/%E0%B9%80%E0%B8%AA%E0%B8%B7%E0%B9%89%E0%B8%AD%E0%B8%A2%E0%B8%B7%E0%B8%94%E0%B8%97%E0%B8%A3%E0%B8%87%E0%B9%82%E0%B8%AD%E0%B9%80%E0%B8%A7%E0%B8%AD%E0%B8%A3%E0%B9%8C%E0%B9%84%E0%B8%8B%E0%B8%AA%E0%B9%8C%E0%B9%81%E0%B8%95%E0%B9%88%E0%B8%87%E0%B8%88%E0%B8%B5%E0%B8%9A-DARE-TO-%E0%B8%AA%E0%B8%B3%E0%B8%AB%E0%B8%A3%E0%B8%B1%E0%B8%9A%E0%B8%9C%E0%B8%B9%E0%B9%89%E0%B8%AB%E0%B8%8D%E0%B8%B4%E0%B8%87",
      price: 600,
    ),
  ];

  
  Widget _buildBrandLogo() {
    return const CircleAvatar(
      backgroundColor: Colors.orange,
      child: Text(
        "N",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
    );
  }

  void _navigateToAddProduct() async {
    final newProduct = await Navigator.push<Product>(
      context,
      MaterialPageRoute(builder: (context) => const AddProductPage()),
    );
    if (newProduct != null) {
      setState(() {
        _products.add(newProduct);
      });
    }
  }

  void _editProduct(int index) async {
    final updatedProduct = await Navigator.push<Product>(
      context,
      MaterialPageRoute(
        builder: (context) => AddProductPage(product: _products[index]),
      ),
    );
    if (updatedProduct != null) {
      setState(() {
        _products[index] = updatedProduct;
      });
    }
  }

  void _deleteProduct(int index) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("ยืนยันการลบ"),
        content: Text("คุณต้องการลบ \"${_products[index].name}\" ใช่หรือไม่?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("ยกเลิก"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("ลบ", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      setState(() {
        _products.removeAt(index);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orangeAccent,
        title: const Align(
          alignment: Alignment.centerRight,
          child: Text(
            "CET STORE 145",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      body: _products.isEmpty
          ? const Center(child: Text("ยังไม่มีสินค้า กรุณาเพิ่มใหม่"))
          : ListView.builder(
              itemCount: _products.length,
              itemBuilder: (context, index) {
                final product = _products[index];
                return Card(
                  child: ListTile(
                    leading: product.frontImageUrl.isEmpty
                        ? Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Center(
                              child: Text("No Img",
                                  style: TextStyle(
                                      fontSize: 10, color: Colors.grey)),
                            ),
                          )
                        : Image.network(product.frontImageUrl,
                            width: 60, height: 60, fit: BoxFit.cover),
                    title: Text(product.name),
                    subtitle: Row(
                      children: [
                        _buildBrandLogo(),
                        const SizedBox(width: 8),
                        Text("${product.brand} - ${product.type.name.toUpperCase()}"),
                      ],
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              ProductDetailPage(product: product),
                        ),
                      );
                    },
                    trailing: PopupMenuButton<String>(
                      onSelected: (value) {
                        if (value == "edit") {
                          _editProduct(index);
                        } else if (value == "delete") {
                          _deleteProduct(index);
                        }
                      },
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: "edit",
                          child: Row(
                            children: [
                              Icon(Icons.edit, color: Colors.blue),
                              SizedBox(width: 8),
                              Text("แก้ไข"),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: "delete",
                          child: Row(
                            children: [
                              Icon(Icons.delete, color: Colors.red),
                              SizedBox(width: 8),
                              Text("ลบ"),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orangeAccent,
        onPressed: _navigateToAddProduct,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class AddProductPage extends StatefulWidget {
  final Product? product;
  const AddProductPage({super.key, this.product});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _chestController;
  late TextEditingController _priceController;
  late TextEditingController _frontImageController;
  late TextEditingController _backImageController;

  late String _selectedBrand;
  late ProductType _selectedType;
  late ProductSize _selectedSize;

  final List<String> _brands = ['N']; // โลโก้เดียว

  @override
  void initState() {
    super.initState();
    final product = widget.product;
    _nameController = TextEditingController(text: product?.name ?? "");
    _chestController = TextEditingController(text: product?.chestSize ?? "");
    _priceController =
        TextEditingController(text: product?.price.toString() ?? "");
    _frontImageController =
        TextEditingController(text: product?.frontImageUrl ?? "");
    _backImageController =
        TextEditingController(text: product?.backImageUrl ?? "");

    _selectedBrand = product?.brand ?? 'N';
    _selectedType = product?.type ?? ProductType.polo;
    _selectedSize = product?.size ?? ProductSize.m;
  }

  void _saveProduct() {
    if (_formKey.currentState!.validate()) {
      final product = Product(
        name: _nameController.text,
        brand: _selectedBrand,
        type: _selectedType,
        size: _selectedSize,
        chestSize: _chestController.text,
        frontImageUrl: _frontImageController.text,
        backImageUrl: _backImageController.text,
        price: double.tryParse(_priceController.text) ?? 0,
      );
      Navigator.pop(context, product);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.product != null;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orangeAccent,
        title: Text(isEditing ? "แก้ไขสินค้า" : "เพิ่มสินค้าใหม่"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: "ชื่อสินค้า"),
                validator: (value) =>
                    value!.isEmpty ? "กรุณากรอกชื่อสินค้า" : null,
              ),
              DropdownButtonFormField<String>(
                value: _selectedBrand,
                decoration: const InputDecoration(labelText: "แบรนด์"),
                items: _brands.map((brand) {
                  return DropdownMenuItem(
                    value: brand,
                    child: Text(brand),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => _selectedBrand = value!);
                },
              ),
              DropdownButtonFormField<ProductType>(
                value: _selectedType,
                decoration: const InputDecoration(labelText: "ประเภท"),
                items: ProductType.values.map((type) {
                  return DropdownMenuItem(
                    value: type,
                    child: Text(type.name.toUpperCase()),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => _selectedType = value!);
                },
              ),
              DropdownButtonFormField<ProductSize>(
                value: _selectedSize,
                decoration: const InputDecoration(labelText: "ขนาดไซส์"),
                items: ProductSize.values.map((size) {
                  return DropdownMenuItem(
                    value: size,
                    child: Text(size.name.toUpperCase()),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() => _selectedSize = value!);
                },
              ),
              TextFormField(
                controller: _chestController,
                decoration: const InputDecoration(labelText: "ขนาดอก"),
                validator: (value) =>
                    value!.isEmpty ? "กรุณากรอกขนาดอก" : null,
              ),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(labelText: "ราคา"),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? "กรุณากรอกราคา" : null,
              ),
              TextFormField(
                controller: _frontImageController,
                decoration: const InputDecoration(labelText: "ลิงก์รูปด้านหน้า"),
              ),
              TextFormField(
                controller: _backImageController,
                decoration: const InputDecoration(labelText: "ลิงก์รูปด้านหลัง"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveProduct,
                style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                child: Text(isEditing ? "บันทึกการแก้ไข" : "บันทึกสินค้า"),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class ProductDetailPage extends StatelessWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  /// โลโก้ร้านเดียว
  Widget _buildBrandLogo() {
    return const CircleAvatar(
      backgroundColor: Colors.black,
      child: Text(
        "N",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orangeAccent,
        title: Text(product.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                product.frontImageUrl.isEmpty
                    ? Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: Text("ใส่รูปด้านหน้า",
                              style: TextStyle(color: Colors.grey)),
                        ),
                      )
                    : Image.network(product.frontImageUrl,
                        width: 150, height: 150, fit: BoxFit.cover),
                product.backImageUrl.isEmpty
                    ? Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: Text("ใส่รูปด้านหลัง",
                              style: TextStyle(color: Colors.grey)),
                        ),
                      )
                    : Image.network(product.backImageUrl,
                        width: 150, height: 150, fit: BoxFit.cover),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                _buildBrandLogo(),
                const SizedBox(width: 10),
                Text("แบรนด์: ${product.brand}",
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 10),
            Text("ชื่อสินค้า: ${product.name}",
                style: const TextStyle(fontSize: 18)),
            Text("ประเภท: ${product.type.name.toUpperCase()}",
                style: const TextStyle(fontSize: 18)),
            Text("ไซส์: ${product.size.name.toUpperCase()}",
                style: const TextStyle(fontSize: 18)),
            Text("ขนาดอก: ${product.chestSize}",
                style: const TextStyle(fontSize: 18)),
            Text("ราคา: ${product.price.toStringAsFixed(2)} บาท",
                style: const TextStyle(
                    fontSize: 18,
                    color: Colors.orange,
                    fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}