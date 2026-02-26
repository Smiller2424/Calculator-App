import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorPage(),
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String display = "0";
  double? firstNumber;
  String operator = "";
  bool shouldClear = false;

  void numberPressed(String number) {
    setState(() {
      if (display == "0" || shouldClear) {
        display = number;
        shouldClear = false;
      } else {
        display += number;
      }
    });
  }

  void operatorPressed(String op) {
    setState(() {
      firstNumber = double.parse(display);
      operator = op;
      shouldClear = true;
    });
  }

  void calculate() {
    if (firstNumber == null || operator.isEmpty) return;

    double secondNumber = double.parse(display);
    double result = 0;

    if (operator == "+") {
      result = firstNumber! + secondNumber;
    } else if (operator == "-") {
      result = firstNumber! - secondNumber;
    } else if (operator == "*") {
      result = firstNumber! * secondNumber;
    } else if (operator == "/") {
      if (secondNumber == 0) {
        setState(() {
          display = "Error";
        });
        return;
      }
      result = firstNumber! / secondNumber;
    }

    setState(() {
      display = result.toString();
      firstNumber = null;
      operator = "";
      shouldClear = true;
    });
  }

  void clear() {
    setState(() {
      display = "0";
      firstNumber = null;
      operator = "";
    });
  }

  void toggleSign() {
    setState(() {
      if (display.startsWith("-")) {
        display = display.substring(1);
      } else if (display != "0") {
        display = "-$display";
      }
    });
  }

  Widget buildButton(String text, {Color? color}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.grey[300],
            padding: const EdgeInsets.all(20),
          ),
          onPressed: () {
            if ("0123456789".contains(text)) {
              numberPressed(text);
            } else if (text == "+" ||
                text == "-" ||
                text == "*" ||
                text == "/") {
              operatorPressed(text);
            } else if (text == "=") {
              calculate();
            } else if (text == "C") {
              clear();
            } else if (text == "±") {
              toggleSign();
            }
          },
          child: Text(
            text,
            style: const TextStyle(fontSize: 24, color: Colors.black),
          ),
        ),
      ),
    );
  }

  Widget buildRow(List<String> buttons) {
    return Expanded(
      child: Row(
        children: buttons
            .map((btn) => buildButton(
                  btn,
                  color: ["+", "-", "*", "/", "="].contains(btn)
                      ? Colors.orange
                      : Colors.grey[300],
                ))
            .toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.bottomRight,
              padding: const EdgeInsets.all(24),
              child: Text(
                display,
                style: const TextStyle(
                    fontSize: 48, color: Colors.white),
              ),
            ),
          ),
          buildRow(["C", "±", "/", "*"]),
          buildRow(["7", "8", "9", "-"]),
          buildRow(["4", "5", "6", "+"]),
          buildRow(["1", "2", "3", "="]),
          buildRow(["0"]),
        ],
      ),
    );
  }
}