import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Calculator(),
    );
  }
}

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {

  String display = '0';

  double? firstNumber;
  String? selectedOperator;
  bool newNumber = true;

  void onPress(String value) {

    setState(() {

      if (value == 'AC') {
        display = '0';
        firstNumber = null;
        selectedOperator = null;
        newNumber = true;
      }

      else if (value == '+/-') {
        if (display != '0') {
          if (display.startsWith('-')) {
            display = display.substring(1);
          } else {
            display = '-$display';
          }
        }
      }

      else if (value == '%') {
        display = formatNumber(double.parse(display) / 100);
      }

      else if (value == '+' || value == '-' ||
          value == 'x' || value == '÷') {

        firstNumber = double.parse(display);
        selectedOperator = value;
        newNumber = true;
      }

     
      else if (value == '=') {

        if (firstNumber != null && selectedOperator != null) {

          double secondNumber = double.parse(display);
          double result = 0;

          if (selectedOperator == '+') {
            result = firstNumber! + secondNumber;
          }

          else if (selectedOperator == '-') {
            result = firstNumber! - secondNumber;
          }

          else if (selectedOperator == 'x') {
            result = firstNumber! * secondNumber;
          }

          else if (selectedOperator == '÷') {
            result = secondNumber == 0
                ? 0
                : firstNumber! / secondNumber;
          }

          display = formatNumber(result);

          firstNumber = null;
          selectedOperator = null;
          newNumber = true;
        }
      }

     
      else if (value == '.') {

        if (newNumber) {
          display = '0.';
          newNumber = false;
        }

        else if (!display.contains('.')) {
          display = display + '.';
        }
      }

      else {

        if (newNumber) {
          display = value;
          newNumber = false;
        } else {
          display = display + value;
        }
      }

    });
  }
  String formatNumber(double number) {
    if (number % 1 == 0) {
      return number.toInt().toString();
    }

    return number.toString();
  }

  Widget button(
    String text, {
    Color color = const Color(0xFF505050),
    Color textColor = Colors.white,
    int flex = 1,
  }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: ElevatedButton(
          onPressed: () {
            onPress(text);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: textColor,
            shape: const StadiumBorder(),
            padding: const EdgeInsets.symmetric(vertical: 22),
          ),
          child: Text(
            text,
            style: const TextStyle(fontSize: 24),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    const orange = Color(0xFFFF9500);
    const grey = Color(0xFFD4D4D2);

    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),

          child: Column(
            children: [

              // Display
              Expanded(
                child: Container(
                  alignment: Alignment.bottomRight,
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    display,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 70,
                    ),
                  ),
                ),
              ),

              
              Row(
                children: [
                  button('AC', color: grey, textColor: Colors.black),
                  button('+/-', color: grey, textColor: Colors.black),
                  button('%', color: grey, textColor: Colors.black),
                  button('÷', color: orange),
                ],
              ),

          
              Row(
                children: [
                  button('7'),
                  button('8'),
                  button('9'),
                  button('x', color: orange),
                ],
              ),

           
              Row(
                children: [
                  button('4'),
                  button('5'),
                  button('6'),
                  button('-', color: orange),
                ],
              ),

            
              Row(
                children: [
                  button('1'),
                  button('2'),
                  button('3'),
                  button('+', color: orange),
                ],
              ),

              Row(
                children: [
                  button('0', flex: 2),
                  button('.'),
                  button('=', color: orange),
                ],
              ),

            ],
          ),
        ),
      ),
    );
  }
}
