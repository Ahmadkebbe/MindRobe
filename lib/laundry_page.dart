import 'package:material_ui/material_ui.dart';
import 'home_page.dart';

class LaundryPage extends StatefulWidget {
  const LaundryPage({super.key});

  @override
  State<LaundryPage> createState() => _LaundryPageState();
}

class _LaundryPageState extends State<LaundryPage> {
  List<String> laundryItems = ['White Shirt', 'Blue Jeans', 'Beige Jacket'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Laundry')),
      body: ListView(
        children: [
          const Text('In Laundry', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
          for (int i = 0; i < laundryItems.length; i++)
            Card(
              color: const Color(0xFFF1DDD5),
              child: ListTile(
                title: Text(laundryItems[i]),
                trailing: IconButton(
                  icon: const Icon(Icons.bubble_chart , color: Colors.brown),
                  onPressed: () {
                    setState(() {
                      laundryItems.removeAt(i);
                    });
                  },
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: bottomNavigation(context),
    );
  }
}
