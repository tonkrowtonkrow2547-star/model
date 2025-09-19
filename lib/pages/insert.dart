import 'package:flutter/material.dart';
import '../models/product.dart';

class InsertPage extends StatefulWidget {
  const InsertPage({super.key});

  @override
  State<InsertPage> createState() => _InsertPageState();
}

class _InsertPageState extends State<InsertPage> {
  final _form = GlobalKey<FormState>();

  final _name = TextEditingController();
  final _price = TextEditingController();
  final _img1 = TextEditingController(text: 'https://picsum.photos/seed/new1/600/400');
  final _img2 = TextEditingController(text: 'https://picsum.photos/seed/new2/600/400');

  Size? _size;

  @override
  void dispose() {
    _name.dispose();
    _price.dispose();
    _img1.dispose();
    _img2.dispose();
    super.dispose();
  }

  void _save() {
    if (!_form.currentState!.validate()) return;
    if (_size == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('กรุณาเลือกไซส์เสื้อ')),
      );
      return;
    }

    final p = Product(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: _name.text.trim(),
      size: _size!,                                  // <-- ใช้เฉพาะ Size
      price: double.parse(_price.text),
      imageUrl: _img1.text.trim(),
      imageUrl2: _img2.text.trim(),
    );
    Navigator.pop(context, p);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มสินค้าใหม่')),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'ชื่อสินค้า'),
              validator: (v) => v == null || v.trim().isEmpty ? 'กรุณากรอกชื่อสินค้า' : null,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<Size>(
              value: _size,
              decoration: const InputDecoration(labelText: 'ไซส์เสื้อ'),
              items: Size.values
                  .map((s) => DropdownMenuItem(value: s, child: Text(s.label)))
                  .toList(),
              onChanged: (v) => setState(() => _size = v),
              validator: (v) => v == null ? 'เลือกไซส์' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _price,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'ราคา (บาท)'),
              validator: (v) {
                final x = double.tryParse(v ?? '');
                if (x == null || x <= 0) return 'กรอกราคามากกว่า 0';
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _img1,
              decoration: const InputDecoration(labelText: 'ลิงก์รูปที่ 1'),
              validator: (v) => v == null || v.trim().isEmpty ? 'กรอกลิงก์รูปแรก' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _img2,
              decoration: const InputDecoration(labelText: 'ลิงก์รูปที่ 2'),
              validator: (v) => v == null || v.trim().isEmpty ? 'กรอกลิงก์รูปที่สอง' : null,
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save),
              label: const Text('บันทึก'),
            ),
          ],
        ),
      ),
    );
  }
}