import 'package:flutter/material.dart';

void main() {
  runApp(const BeratliKilerApp());
}

class Product {
  final int id;
  final String name;
  final double price;
  final String description;
  final String unit;
  final String imageUrl;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.description,
    required this.unit,
    required this.imageUrl,
  });
}

final List<Product> catalog = [
  Product(id: 1, name: "Mardin Derik Zeytinyağı", price: 250, unit: "Litre", description: "Mardin Derik yöresinin tescilli, soğuk sıkım zeytinyağı.", imageUrl: 'assets/olive_oil.jpg'),
  Product(id: 2, name: "Kızıltepe Mercimeği", price: 120, unit: "Kg", description: "Mezopotamya güneşinde kurutulmuş kırmızı mercimek.", imageUrl: 'assets/lentils.jpg'),
  Product(id: 3, name: "Afyon Kaymağı", price: 300, unit: "Kg", description: "Manda sütünden elde edilen tescilli Afyon kaymağı.", imageUrl: 'assets/cream_afyon.jpg'),
  Product(id: 4, name: "Bolu Manda Kaymağı", price: 280, unit: "Kg", description: "Geleneksel yöntemlerle hazırlanan Bolu manda kaymağı.", imageUrl: 'assets/cream_bolu.jpg'),
  Product(id: 5, name: "Geleneksel Tane Sumak", price: 180, unit: "Kg", description: "Fonksiyonel gastronomi ürünü, doğal tane sumak.", imageUrl: 'assets/sumac.jpg'),
  Product(id: 6, name: "Sıfır Atık Meyve Sirkesi", price: 65, unit: "Litre", description: "Sürdürülebilir mutfak prensibiyle üretilmiş doğal sirke.", imageUrl: 'assets/vinegar.jpg'),
  Product(id: 7, name: "Osmanlı Keşkül-ü Fukara", price: 90, unit: "Adet", description: "Saray mutfağı reçetelerine uygun geleneksel sütlü tatlı.", imageUrl: 'assets/keskul.jpg'),
  Product(id: 8, name: "Demirhindi Şerbeti", price: 85, unit: "Litre", description: "Özel baharatlarla hazırlanan geleneksel Osmanlı şerbeti.", imageUrl: 'assets/sherbet.jpg'),
];

List<Product> cartItems = [];

class BeratliKilerApp extends StatelessWidget {
  const BeratliKilerApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF4b3621),
        scaffoldBackgroundColor: const Color(0xFFfdf5e6),
        appBarTheme: const AppBarTheme(backgroundColor: Color(0xFF4b3621), foregroundColor: Colors.white),
      ),
      home: const DiscoverScreen(),
    );
  }
}

class DiscoverScreen extends StatefulWidget {
  const DiscoverScreen({super.key});
  @override
  State<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState extends State<DiscoverScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("🏰 Beratlı Kiler", style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CartScreen())).then((_) => setState((){})),
              ),
              if (cartItems.isNotEmpty)
                Positioned(
                  right: 8, top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text('${cartItems.length}', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold), textAlign: TextAlign.center),
                  ),
                )
            ],
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.65, crossAxisSpacing: 10, mainAxisSpacing: 10),
        itemCount: catalog.length,
        itemBuilder: (context, index) {
          final product = catalog[index];
          return Card(
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ProductDetailScreen(product: product))).then((_) => setState((){})),
                    child: ClipRRect(borderRadius: const BorderRadius.vertical(top: Radius.circular(12)), child: Image.asset(product.imageUrl, fit: BoxFit.cover, width: double.infinity)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Text(product.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
                      Text("${product.price} TL", style: const TextStyle(color: Color(0xFF7e262c), fontWeight: FontWeight.bold)),
                      const SizedBox(height: 5),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4b3621), foregroundColor: Colors.white),
                        onPressed: () => setState(() { cartItems.add(product); }),
                        child: const Text("Ekle"),
                      )
                    ],
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}

class ProductDetailScreen extends StatefulWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});
  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset(widget.product.imageUrl, width: double.infinity, height: 300, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.product.name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  Text("${widget.product.price} TL / ${widget.product.unit}", style: const TextStyle(fontSize: 20, color: Color(0xFF7e262c), fontWeight: FontWeight.bold)),
                  const Divider(height: 30),
                  Text(widget.product.description, style: const TextStyle(fontSize: 16, height: 1.5)),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity, height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF7e262c), foregroundColor: Colors.white),
                      onPressed: () { setState(() { cartItems.add(widget.product); }); ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Sepete Eklendi!"))); },
                      child: const Text("SEPETE EKLE"),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    double total = cartItems.fold(0, (sum, item) => sum + item.price);
    return Scaffold(
      appBar: AppBar(title: const Text("Sepetim")),
      body: cartItems.isEmpty 
          ? const Center(child: Text("Sepet boş."))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) => ListTile(
                      leading: ClipRRect(borderRadius: BorderRadius.circular(5), child: Image.asset(cartItems[index].imageUrl, width: 50, height: 50, fit: BoxFit.cover)),
                      title: Text(cartItems[index].name),
                      subtitle: Text("${cartItems[index].price} TL"),
                      trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => setState(() { cartItems.removeAt(index); })),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 50)),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CheckoutScreen())),
                    child: Text("ÖDEMEYE GEÇ (${total.toStringAsFixed(2)} TL)"),
                  ),
                )
              ],
            ),
    );
  }
}

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Güvenli Ödeme")),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            const Icon(Icons.lock_outline, size: 50, color: Color(0xFF4b3621)),
            const SizedBox(height: 20),
            const TextField(decoration: InputDecoration(labelText: "Kart Sahibi Ad Soyad", border: OutlineInputBorder(), prefixIcon: Icon(Icons.person))),
            const SizedBox(height: 15),
            const TextField(decoration: InputDecoration(labelText: "Kart Numarası", border: OutlineInputBorder(), prefixIcon: Icon(Icons.credit_card)), keyboardType: TextInputType.number),
            const SizedBox(height: 15),
            const Row(
              children: [
                Expanded(child: TextField(decoration: InputDecoration(labelText: "AA/YY", border: OutlineInputBorder()))),
                SizedBox(width: 15),
                Expanded(child: TextField(decoration: InputDecoration(labelText: "CVC", border: OutlineInputBorder()), keyboardType: TextInputType.number)),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4b3621), foregroundColor: Colors.white),
                onPressed: () {
                  
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      title: const Column(
                        children: [
                          Icon(Icons.check_circle, color: Colors.green, size: 50),
                          SizedBox(height: 10),
                          Text("Sipariş Onaylandı"),
                        ],
                      ),
                      content: const Text("Ödemeniz başarıyla alındı. Beratlı Kiler lezzetleri hazırlanıyor!", textAlign: TextAlign.center),
                      actions: [
                        Center(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF4b3621)),
                            onPressed: () {
                              cartItems.clear();
                              Navigator.of(context).popUntil((r) => r.isFirst);
                            },
                            child: const Text("Tamam", style: TextStyle(color: Colors.white)),
                          ),
                        ),
                      ],
                    ),
                  );
                },
                child: const Text("ÖDEMEYİ TAMAMLA", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}