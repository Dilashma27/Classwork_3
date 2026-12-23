import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatefulWidget {
  const new({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  final TextEditingController _num1Controller = TextEditingController();
  final TextEditingController _num2Controller = TextEditingController();

  String result = '';

  void calculate(String operation) {
    double num1 = double.parse(_num1Controller.text);
    double num2 = double.parse(_num2Controller.text);

    double answer = 0;

    if (operation == '+') {
      answer = num1 + num2;
    } else if (operation == '-') {
      answer = num1 - num2;
    } else if (operation == '*') {
      answer = num1 * num2;
    } else if (operation == '/') {
      if (num2 == 0) {
        setState(() {
          result = 'Cannot divide by zero';
        });
        return;
      }

      answer = num1 / num2;
    }

    setState(() {
      result = 'Result: $answer';
    });
  }

  @override
  void dispose() {
    _num1Controller.dispose();
    _num2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: const Text(''),
      //   backgroundColor: Colors.blue,
      //   foregroundColor: Colors.white,
      // ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: _num1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter first number',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: _num2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter second number',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton(
                  onPressed: () {
                    calculate('+');
                  },
                  child: const Text('Addition (+)'),
                ),

                ElevatedButton(
                  onPressed: () {
                    calculate('-');
                  },
                  child: const Text('Subtraction (-)'),
                ),

                ElevatedButton(
                  onPressed: () {
                    calculate('*');
                  },
                  child: const Text('Multiplication (*)'),
                ),

                ElevatedButton(
                  onPressed: () {
                    calculate('/');
                  },
                  child: const Text('Division (/)'),
                ),
              ],
            ),

            const SizedBox(height: 30),

            Text(
              result,
              style: const TextStyle(
                fontSize: 22,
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
