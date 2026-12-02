import 'package:material_ui/material_ui.dart';
import 'home_page.dart';

class SpecialOccasionsPage extends StatelessWidget {
  const SpecialOccasionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Special Occasions')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Card(
            color: Color(0xFFF1DDD5),
            child: ListTile(
              leading: Text('Outfit', style: TextStyle(fontSize: 20)),
              title: Text('Mobile Application MidTerm'),
              subtitle: Text('December 9, 2026'),
              trailing: Text('Reserved'),
            ),
          ),
          Card(
            color: Color(0xFFF1DDD5),
            child: ListTile(
              leading: Text('Outfit', style: TextStyle(fontSize: 20)),
              title: Text('Graduation'),
              subtitle: Text('August 17 , 2027'),
              trailing: Text('Saved'),
            ),
          ),
        ],
      ),
      bottomNavigationBar: bottomNavigation(context),
    );
  }
}
