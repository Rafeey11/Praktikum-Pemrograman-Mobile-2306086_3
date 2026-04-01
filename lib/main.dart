import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}


class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text('Daftar Produk'),
        ),
        body: Container(
          margin: EdgeInsets.all(10),
          child: ListView(
            children: [
              // Produk Pertama
              ProductItem(
                name: 'Teh Botol',
                photo: 'https://picsum.photos/id/30/367/267',
                price: 10000,
              ),
              SizedBox(height: 10),
              // Produk Kedua
              ProductItem(
                name: 'Kopi Susu',
                photo: 'https://picsum.photos/id/43/367/267',
                price: 15000,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// 2. Stateful Widget KHUSUS untuk item produk
class ProductItem extends StatefulWidget {
  final String name;
  final String photo;
  final int price;

  // Constructor
  ProductItem({required this.name, required this.photo, required this.price});

  @override
  _ProductItemState createState() => _ProductItemState();
}

class _ProductItemState extends State<ProductItem> {
  int qty = 0;

  @override
  Widget build(BuildContext context) {
    // Logika perhitungan: Mengambil harga dari widget.price
    int totalHarga = qty * widget.price;
    
    return Card(
      elevation: 3,
      child: Padding(
        padding: EdgeInsets.all(10),
        child: Row(
          children: [
            // Bagian Kiri: Gambar dan Deskripsi Produk
            Expanded(
              flex: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.name,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  SizedBox(height: 8),
                  Image.network(
                    widget.photo,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Harga Satuan : Rp ${widget.price}',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  Text(
                    'Total: Rp $totalHarga',
                    style: TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            // Bagian Kanan: Counter Jumlah Produk
            Expanded(
              flex: 8,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    icon: Icon(Icons.remove_circle_outline, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        if (qty > 0) qty--;
                      });
                    },
                  ),
                  Text(
                    qty.toString(),
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: Icon(Icons.add_circle_outline, color: Colors.green),
                    onPressed: () {
                      setState(() {
                        qty++;
                      });
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}