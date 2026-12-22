import 'package:flutter/widgets.dart';

class GridviewPage extends StatelessWidget {
  const new({super.key,
  required this.children,
  });
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return  GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      childAspectRatio: 1,
      children: children,
    );
  }
}