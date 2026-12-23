import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const new({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  final TextEditingController pController = TextEditingController();
  final TextEditingController rController = TextEditingController();
  final TextEditingController tController = TextEditingController();

  String result = '';

  void calculateInterest() {
    if (pController.text.isEmpty ||
        rController.text.isEmpty ||
        tController.text.isEmpty) {
      setState(() {
        result = 'Please enter all values';
      });
    } else {
      double p = double.parse(pController.text);
      double r = double.parse(rController.text);
      double t = double.parse(tController.text);

      double si = (p * r * t) / 100;

      setState(() {
        result = 'Simple Interest = ${si.toStringAsFixed(2)}';
      });
    }
  }

  @override
  void dispose() {
    pController.dispose();
    rController.dispose();
    tController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text('Simple Interest'),
      //   backgroundColor: Colors.blue,
      //   foregroundColor: Colors.white,
      // ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: pController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Principal Amount',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: rController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Rate of Interest',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: tController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Time',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: calculateInterest,
                child: const Text('Calculate Interest'),
              ),
            ),

            const SizedBox(height: 25),

            Text(
              result,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
