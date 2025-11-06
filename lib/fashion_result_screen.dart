import 'package:flutter/material.dart';
import 'fashion_item_model.dart';

class FashionResultScreen extends StatelessWidget {
  const FashionResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final FashionItem item =
        ModalRoute.of(context)!.settings.arguments as FashionItem;

    return Scaffold(
      backgroundColor: Colors.pink.shade50,
      appBar: AppBar(
        title: const Text("Fashion Result Screen"),
        backgroundColor: Colors.pinkAccent,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: const Icon(Icons.shopping_bag, color: Colors.pinkAccent),
                title: Text("Product: ${item.name}",
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text("Category: ${item.category}"),
              ),
            ),
            const SizedBox(height: 15),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: const Icon(Icons.attach_money, color: Colors.green),
                title: Text("Price: ₹${item.price.toStringAsFixed(2)}"),
              ),
            ),
            const SizedBox(height: 15),
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: ListTile(
                leading: const Icon(Icons.description, color: Colors.purple),
                title: const Text("Description"),
                subtitle: Text(item.description),
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.all(10),
              color: Colors.black87,
              width: double.infinity,
              child: const Text(
                "Product Details Submitted Successfully!",
                style: TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
              ),
            )
          ],
        ),
      ),
    );
  }
}
