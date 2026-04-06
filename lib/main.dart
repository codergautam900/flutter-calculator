import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({Key? key}) : super(key: key);

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String display = '0';
  String previousValue = '';
  String operation = '';
  bool shouldResetDisplay = false;

  void handleNumberPress(String number) {
    setState(() {
      if (shouldResetDisplay) {
        display = number;
        shouldResetDisplay = false;
      } else {
        if (display == '0') {
          display = number;
        } else {
          display += number;
        }
      }
    });
  }

  void handleDecimalPress() {
    setState(() {
      if (!display.contains('.')) {
        display += '.';
        shouldResetDisplay = false;
      }
    });
  }

  void handleOperation(String op) {
    setState(() {
      previousValue = display;
      operation = op;
      shouldResetDisplay = true;
    });
  }

  void handleEquals() {
    setState(() {
      if (previousValue.isNotEmpty && operation.isNotEmpty) {
        double num1 = double.parse(previousValue);
        double num2 = double.parse(display);
        double result = 0;

        switch (operation) {
          case '+':
            result = num1 + num2;
            break;
          case '-':
            result = num1 - num2;
            break;
          case '×':
            result = num1 * num2;
            break;
          case '÷':
            if (num2 != 0) {
              result = num1 / num2;
            } else {
              display = 'Error';
              return;
            }
            break;
          case '%':
            result = num1 % num2;
            break;
        }

        display = result.toString();
        if (display.endsWith('.0')) {
          display = display.substring(0, display.length - 2);
        }
        previousValue = '';
        operation = '';
        shouldResetDisplay = true;
      }
    });
  }

  void handleClear() {
    setState(() {
      display = '0';
      previousValue = '';
      operation = '';
      shouldResetDisplay = false;
    });
  }

  void handleBackspace() {
    setState(() {
      if (display.length > 1) {
        display = display.substring(0, display.length - 1);
      } else {
        display = '0';
      }
    });
  }

  Widget buildButton(
    String label,
    VoidCallback onPressed, {
    Color? backgroundColor,
    Color? textColor,
  }) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? Colors.grey[700],
            foregroundColor: textColor ?? Colors.white,
            padding: const EdgeInsets.all(20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            label,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculator'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        color: Colors.grey[900],
        child: Column(
          children: [
            // Display
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.all(20),
                color: Colors.grey[850],
                child: Text(
                  display,
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            // Buttons
            Expanded(
              flex: 2,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Row(
                      children: [
                        buildButton(
                          'C',
                          handleClear,
                          backgroundColor: Colors.red,
                        ),
                        buildButton(
                          '←',
                          handleBackspace,
                          backgroundColor: Colors.orange,
                        ),
                        buildButton(
                          '%',
                          () => handleOperation('%'),
                          backgroundColor: Colors.blue,
                        ),
                        buildButton(
                          '÷',
                          () => handleOperation('÷'),
                          backgroundColor: Colors.blue,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        buildButton('7', () => handleNumberPress('7')),
                        buildButton('8', () => handleNumberPress('8')),
                        buildButton('9', () => handleNumberPress('9')),
                        buildButton(
                          '×',
                          () => handleOperation('×'),
                          backgroundColor: Colors.blue,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        buildButton('4', () => handleNumberPress('4')),
                        buildButton('5', () => handleNumberPress('5')),
                        buildButton('6', () => handleNumberPress('6')),
                        buildButton(
                          '-',
                          () => handleOperation('-'),
                          backgroundColor: Colors.blue,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        buildButton('1', () => handleNumberPress('1')),
                        buildButton('2', () => handleNumberPress('2')),
                        buildButton('3', () => handleNumberPress('3')),
                        buildButton(
                          '+',
                          () => handleOperation('+'),
                          backgroundColor: Colors.blue,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ElevatedButton(
                              onPressed: () => handleNumberPress('0'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.grey[700],
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.all(20),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                '0',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                        buildButton('.', handleDecimalPress),
                        buildButton(
                          '=',
                          handleEquals,
                          backgroundColor: Colors.green,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
