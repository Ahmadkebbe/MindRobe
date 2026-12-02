import 'package:material_ui/material_ui.dart';
import 'home_page.dart';

class OutfitDetailsPage extends StatelessWidget {
  const OutfitDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Outfit Details')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            color: const Color(0xFFF1DDD5),
            child: const Padding(
              padding: EdgeInsets.all(35),
              child: Column(
                children: [
                  Text('T-Shirt + Jeans + Jacket ', style: TextStyle(fontSize: 50)),
                  SizedBox(height: 20),
                  Text('Shoes', style: TextStyle(fontSize: 50)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'Your Outfit',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),
          const Text(
            'Items Included',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Text('Jacket'),
          const Text('Shirt'),
          const Text('Jeans'),
          const Text('Shoes'),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('Mark as Worn'),
          ),
        ],
      ),
      bottomNavigationBar: bottomNavigation(context),
    );
  }
}
