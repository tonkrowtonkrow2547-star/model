enum Size { s, m, l, xl, xxl }
extension SizeName on Size { String get label => name.toUpperCase(); }

class Product {
  final String id;
  String name;
  Size size;
  double price;
  String imageUrl;   // รูปที่ 1
  String imageUrl2;  // รูปที่ 2

  Product({
    required this.id,
    required this.name,
    required this.size,
    required this.price,
    required this.imageUrl,
    required this.imageUrl2,
  });

  Product copyWith({
    String? name,
    Size? size,
    double? price,
    String? imageUrl,
    String? imageUrl2,
  }) {
    return Product(
      id: id,
      name: name ?? this.name,
      size: size ?? this.size,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      imageUrl2: imageUrl2 ?? this.imageUrl2,
    );
  }
}