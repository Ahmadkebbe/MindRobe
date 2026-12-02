import 'package:material_ui/material_ui.dart';

class ManualSelectionPage extends StatefulWidget {
  const ManualSelectionPage({super.key});

  @override
  State<ManualSelectionPage> createState() => _ManualSelectionPageState();
}

class _ManualSelectionPageState extends State<ManualSelectionPage> {
  int selectedOutfit = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Choose Another Outfit')),
      body: Column(
        children: [
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              children: [
                _outfitCard(0, 'Beige Outfit'),
                _outfitCard(1, 'Black Outfit'),
                _outfitCard(2, 'Casual Outfit'),
                _outfitCard(3, 'White Outfit'),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/outfit');
              },
              child: const Text('Confirm Outfit'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _outfitCard(int number, String name) {
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedOutfit = number;
        });
      },
      child: Card(
        color: getOutfitColor(number),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
          ],
        ),
      ),
    );
  }
  Color getOutfitColor(int number) {
    if (selectedOutfit == number) {
      return const Color(0xFF7E3E16) ;
    }
    else {
      return const Color(0xFFF1DDD5);
    }
  }
}
