import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData.dark().copyWith(
        primaryColor: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xFF1c1c1c),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF505050),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.all(24.0),
            textStyle: const TextStyle(
              fontSize: 24.0,
              fontWeight: FontWeight.bold,
            ),
            shape: const CircleBorder(),
          ),
        ),
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = "0";

  void _onButtonPressed(String buttonText) {
    setState(() {
      if (buttonText == "=") {
        _display = "hello world";
      } else if (buttonText == "C") {
        _display = "0";
      } else {
        if (_display == "0" || _display == "hello world") {
          _display = buttonText;
        } else {
          _display += buttonText;
        }
      }
    });
  }

  Widget _buildButton(String buttonText, {Color? backgroundColor, Color? foregroundColor}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? const Color(0xFF505050),
            foregroundColor: foregroundColor ?? Colors.white,
          ),
          child: Text(buttonText),
          onPressed: () => _onButtonPressed(buttonText),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.symmetric(
                  vertical: 24.0,
                  horizontal: 22.0,
                ),
                child: Text(
                  _display,
                  style: const TextStyle(
                    fontSize: 64.0,
                    fontWeight: FontWeight.w300,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16.0),
              child: Column(
                children: [
                  Row(
                    children: <Widget>[
                      _buildButton("C", backgroundColor: Colors.grey[700]),
                      _buildButton("+/-", backgroundColor: Colors.grey[700]),
                      _buildButton("%", backgroundColor: Colors.grey[700]),
                      _buildButton("/", backgroundColor: Colors.orange),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: <Widget>[
                      _buildButton("7"),
                      _buildButton("8"),
                      _buildButton("9"),
                      _buildButton("*", backgroundColor: Colors.orange),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: <Widget>[
                      _buildButton("4"),
                      _buildButton("5"),
                      _buildButton("6"),
                      _buildButton("-", backgroundColor: Colors.orange),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: <Widget>[
                      _buildButton("1"),
                      _buildButton("2"),
                      _buildButton("3"),
                      _buildButton("+", backgroundColor: Colors.orange),
                    ],
                  ),
                   const SizedBox(height: 10),
                  Row(
                    children: <Widget>[
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(6.0),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                                shape: const StadiumBorder(),
                                backgroundColor: const Color(0xFF505050)
                            ),
                            child: const Text("0", style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold)),
                            onPressed: () => _onButtonPressed("0"),
                          ),
                        ),
                      ),
                      _buildButton("."),
                      _buildButton("=", backgroundColor: Colors.orange),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}