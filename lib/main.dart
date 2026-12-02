import 'package:material_ui/material_ui.dart';
import 'splash_page.dart';
import 'home_page.dart';
import 'wardrobe_page.dart';
import 'calendar_page.dart';
import 'outfit_details_page.dart';
import 'laundry_page.dart';
import 'special_occasions_page.dart';
import 'manual_selection_page.dart';

void main() {
  runApp(const MindropeApp());
}

class MindropeApp extends StatelessWidget {
  const MindropeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mindrope',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        scaffoldBackgroundColor: const Color(0xFFFFF7F3),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFFF7F3),
          foregroundColor: Colors.brown,
          elevation: 0,
        ),
      ),
      home: const SplashPage(),
      routes: {
        '/home': (context) => const HomePage(),
        '/wardrobe': (context) => const WardrobePage(),
        '/calendar': (context) => const CalendarPage(),
        '/outfit': (context) => const OutfitDetailsPage(),
        '/laundry': (context) => const LaundryPage(),
        '/occasions': (context) => const SpecialOccasionsPage(),
        '/choose': (context) => const ManualSelectionPage(),
      },
    );
  }
}

