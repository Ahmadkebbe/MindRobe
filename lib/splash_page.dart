import 'package:material_ui/material_ui.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        color: const Color(0xFFF1DDD5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.checkroom, size: 90, color: Colors.brown),
            const SizedBox(height: 15),
            const Text(
              'Mindrope',
              style: TextStyle(fontSize: 45, color: Colors.brown),
            ),
            const SizedBox(height: 15),
            const Text(
              'Your wardrobe has a mind of its own',
              style: TextStyle(fontSize: 18, color: Colors.brown),
            ),
            const SizedBox(height: 70),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/home');
              },
              child: const Text('Get Started'),
            ),
          ],
        ),
      ),
    );
  }
}
