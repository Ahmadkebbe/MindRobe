import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Good morning!')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Your outfit is ready for today'),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: Card(
                  color: const Color(0xFFF1DDD5),
                  child: const Padding(
                    padding: EdgeInsets.all(15),
                    child: Column(
                      children: [
                        Icon(Icons.wb_sunny, color: Colors.orange, size: 30),
                        Text('18°C'),
                        Text('Mostly Sunny'),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Card(
                  color: const Color(0xFFF1DDD5),
                  child: const Padding(
                    padding: EdgeInsets.all(15),
                    child: Column(
                      children: [
                        Icon(Icons.event, color: Colors.brown, size: 30),
                        Text('Today'),
                        Text('Work Meeting'),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          const Text('Your Outfit for Today', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
          const SizedBox(height: 10),
          Card(
            color: const Color(0xFFF1DDD5),
            child: const Padding(
              padding: EdgeInsets.all(25),
              child: Column(
                children: [
                  Text(' T-Shirt + Jeans + Jacket ', style: TextStyle(fontSize: 45)),
                  Text(' Shoes ', style: TextStyle(fontSize: 45)),
                  SizedBox(height: 30),
                  Text('Perfect for your day!'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 15),
          OutlinedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/outfit');
            },
            child: const Text('I Wore This Outfit'),
          ),
          OutlinedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/choose');
            },
            child: const Text('Choose Another Outfit'),
          ),
        ],
      ),
      bottomNavigationBar: bottomNavigation(context),
    );
  }
}

Widget  bottomNavigation(BuildContext context) {
  return Row(
    children: [
      Expanded(
        child: TextButton(
          style: TextButton.styleFrom(
            backgroundColor: Colors.brown,
            foregroundColor: Colors.white,
          ),
          onPressed: () => Navigator.pushNamed(context, '/home'),
          child: const Text('Home'),
        ),
      ),
      Expanded(
        child: TextButton(
          style: TextButton.styleFrom(
            backgroundColor: Colors.brown,
            foregroundColor: Colors.white,
          ),
          onPressed: () => Navigator.pushNamed(context, '/wardrobe'),
          child: const Text('Wardrobe'),
        ),
      ),
      Expanded(
        child: TextButton(
          style: TextButton.styleFrom(
            backgroundColor: Colors.brown,
            foregroundColor: Colors.white,
          ),
          onPressed: () => Navigator.pushNamed(context, '/calendar'),
          child: const Text('Calendar'),
        ),
      ),
      Expanded(
        child: TextButton(
          style: TextButton.styleFrom(
            backgroundColor: Colors.brown,
            foregroundColor: Colors.white,
          ),
          onPressed: () => Navigator.pushNamed(context, '/laundry'),
          child: const Text('Laundry'),
        ),
      ),
      Expanded(
        child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: Colors.brown,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pushNamed(context, '/occasions'),
            child: const Text('Occasions')
        ),
      )
    ],
  );
}