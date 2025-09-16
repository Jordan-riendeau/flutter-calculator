import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Modern Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _input = '';
  String _output = '';

  final List<String> _buttons = [
    '7', '8', '9', '÷',
    '4', '5', '6', '×',
    '1', '2', '3', '-',
    '0', '.', '=', '+',
    'C', 'x²'
  ];

  void _onButtonTap(String value) {
    setState(() {
      if (value == 'C') {
        _input = '';
        _output = '';
      } else if (value == '=') {
        _calculate();
      } else if (value == 'x²') {
        _square();
      } else {
        if (_output.isNotEmpty) {
          _input = '';
          _output = '';
        }
        _input += value;
      }
    });
  }

  void _calculate() {
    String exp = _input.replaceAll('×', '*').replaceAll('÷', '/');
    try {
      final result = _eval(exp);
      _output = result.toString();
    } catch (e) {
      _output = 'Error';
    }
  }

  void _square() {
    try {
      final num = double.parse(_input);
      final result = num * num;
      _output = result.toString();
    } catch (e) {
      _output = 'Error';
    }
  }

  // Simple eval function for basic arithmetic
  num _eval(String exp) {
    // Only supports +, -, *, /, decimals
    List<String> tokens = exp.split(RegExp(r'([+\-*/])')).where((e) => e.isNotEmpty).toList();
    num total = double.parse(tokens[0]);
    int i = 1;
    while (i < tokens.length) {
      String op = exp[exp.indexOf(tokens[i]) - 1];
      num val = double.parse(tokens[i]);
      switch (op) {
        case '+': total += val; break;
        case '-': total -= val; break;
        case '*': total *= val; break;
        case '/': total /= val; break;
      }
      i++;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Modern Calculator'),
        toolbarHeight: 40,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
              child: Text(
                _input,
                style: const TextStyle(fontSize: 22, color: Colors.black87),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Container(
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: Text(
                _output,
                style: const TextStyle(fontSize: 28, color: Colors.indigo, fontWeight: FontWeight.bold),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Divider(height: 16),
            Expanded(
              child: GridView.builder(
                itemCount: _buttons.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 6,
                  crossAxisSpacing: 6,
                  childAspectRatio: 1.1,
                ),
                itemBuilder: (context, index) {
                  final value = _buttons[index];
                  Color color;
                  if (value == 'C') {
                    color = Colors.redAccent;
                  } else if (value == '=') {
                    color = Colors.green;
                  } else if ('÷×+-'.contains(value)) {
                    color = Colors.indigo;
                  } else {
                    color = Colors.grey[800]!;
                  }
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color,
                      foregroundColor: Colors.white,
                      textStyle: const TextStyle(fontSize: 18),
                      minimumSize: const Size(36, 36),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      padding: EdgeInsets.zero,
                    ),
                    onPressed: () => _onButtonTap(value),
                    child: Text(value),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
