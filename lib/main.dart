import 'package:flutter/material.dart';

void main() {
  runApp(CalcApp());
}

class CalcApp extends StatelessWidget {
  const CalcApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator App',
      home: CalcHomePage(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
    );
  }
}

class CalcHomePage extends StatefulWidget {
  const CalcHomePage({super.key});

  @override
  _CalcHomePageState createState() => _CalcHomePageState();
}

class _CalcHomePageState extends State<CalcHomePage> {
  String display = "";
  double? num1 = 0;
  String oper = '';
  bool reset = false;
  void onPressed(String value) {
    setState(() {
      if (value == 'C') {
        display = '';
        num1 = null;
        oper = '';
        reset = false;
      } else if (value == '+' || value == '-' || value == '*' || value == '/') {
        num1 = double.tryParse(display);
        display += value;
        oper = value;
        reset = true;
      } else if (value == '=') {
        if (num1 != null && oper.isNotEmpty) {
          double num2 = double.tryParse(display) ?? 0;
          double result = 0;

          switch (oper) {
            case '+':
              result = num1! + num2;
              break;
            case '-':
              result = num1! - num2;
              break;
            case '*':
              result = num1! * num2;
              break;
            case '/':
              if (num2 != 0) {
                result = num1! / num2;
              } else {
                display = 'Error';
                num1 = null;
                oper = '';
                reset = true;
                return;
              }
              break;
            default:
              display = 'Invalid Error';
          }
          display = result.toString();
          num1 = null;
          oper = '';
          reset = true;
        }
      } else {
        if (reset) {
          display = value;
          reset = false;
        } else {
          display += value;
        }
      }
    });
  }

  Widget buildButton(String label) {
    return ElevatedButton(
      onPressed: () => onPressed(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[850],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
      ),
      child: Text(label, style: TextStyle(fontSize: 24, color: Colors.white)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final btnLabels = [
      '7',
      '8',
      '9',
      '/',
      '4',
      '5',
      '6',
      '*',
      '1',
      '2',
      '3',
      '-',
      'C',
      '0',
      '=',
      '+',
    ];
    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                padding: EdgeInsets.all(20),
                alignment: Alignment.bottomRight,
                child: Text(
                  display,
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: Container(
                alignment: Alignment.bottomCenter,
                child: GridView.builder(
                  itemCount: btnLabels.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    childAspectRatio: 1.0,
                    crossAxisSpacing: 1.0,
                    mainAxisSpacing: 1.0,
                  ),
                  itemBuilder: (context, index) {
                    final label = btnLabels[index];
                    return buildButton(label);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
