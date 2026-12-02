import 'package:material_ui/material_ui.dart';
import 'home_page.dart';
class WardrobePage extends StatelessWidget {
  const WardrobePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Wardrobe')),
      body: GridView.count(
        padding: const EdgeInsets.all(15),
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        children: const [
          WardrobeItem(name: 'T_Shirt'),
          WardrobeItem(name: 'Jeans'),
          WardrobeItem(name: 'Jacket'),
          WardrobeItem(name: 'Shoes'),
          WardrobeItem(name: 'Bag'),
        ],
      ),
      bottomNavigationBar: bottomNavigation(context),
    );
  }
}

class WardrobeItem extends StatelessWidget {
  final String name;

  const WardrobeItem({
    super.key,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFF1DDD5),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 10),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
