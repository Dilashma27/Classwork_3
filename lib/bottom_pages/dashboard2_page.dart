import 'package:classwork_3/pages/area_of_circle_page.dart';
import 'package:classwork_3/pages/arithmetic_page.dart';
import 'package:classwork_3/pages/simple_interest_page.dart';
import 'package:classwork_3/pages/student_details_page.dart';
import 'package:material_ui/material_ui.dart';

class Dashboard2Page extends StatefulWidget {
  const Dashboard2Page({super.key});

  @override
  State<Dashboard2Page> createState() => _Dashboard2PageState();
}

class _Dashboard2PageState extends State<Dashboard2Page> {
  int _selectedIndex = 0;

  static const Color _barColor = Color.fromARGB(255, 84, 175, 236);

  static const List<String> _titles = [
    'Arithmetic',
    'Area of Circle',
    'Simple Interest',
    'Students',
  ];

  final List<Widget> _pages = const [
    ArithmeticPage(),
    AreaOfCirclePage(),
    SimpleInterestPage(),
    StudentDetailsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        centerTitle: true,
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: NavigationBar(
        height: 72,
        backgroundColor: _barColor,
        indicatorColor: Colors.white.withValues(alpha: 0.35),
        indicatorShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        selectedIndex: _selectedIndex,
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined, color: Colors.black87),
            selectedIcon: Icon(Icons.calculate, color: Colors.white),
            label: 'Arithmetic',
          ),
          NavigationDestination(
            icon: Icon(Icons.circle, color: Colors.black87),
            selectedIcon: Icon(Icons.circle_outlined, color: Colors.white),
            label: 'Area',
          ),
          NavigationDestination(
            icon: Icon(Icons.percent, color: Colors.black87),
            selectedIcon: Icon(Icons.percent, color: Colors.white),
            label: 'Interest',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups_outlined, color: Colors.black87),
            selectedIcon: Icon(Icons.groups, color: Colors.white),
            label: 'Students',
          ),
        ],
      ),
    );
  }
}