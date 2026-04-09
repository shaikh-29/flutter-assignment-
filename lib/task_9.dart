import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  @override
  _CalculatorPageState createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String display = "0";

  void onButtonPressed(String value) {
    setState(() {
      if (value == "C") {
        display = "0";
      } else if (value == "=") {
        try {
          display = _calculate(display);
        } catch (e) {
          display = "Error";
        }
      } else {
        if (display == "0") {
          display = value;
        } else {
          display += value;
        }
      }
    });
  }

  String _calculate(String input) {
    // VERY basic eval (only + supported for simplicity)
    List<String> parts = input.split("+");
    int sum = 0;
    for (var p in parts) {
      sum += int.tryParse(p) ?? 0;
    }
    return sum.toString();
  }

  Widget buildButton(String text) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          onPressed: () => onButtonPressed(text),
          child: Text(text, style: TextStyle(fontSize: 20)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculator")),
      body: Column(
        children: [
          // Display
          Container(
            alignment: Alignment.centerRight,
            padding: EdgeInsets.all(20),
            child: Text(
              display,
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
          ),

          Divider(),

          // Buttons
          Expanded(
            child: Column(
              children: [
                Row(children: [buildButton("7"), buildButton("8"), buildButton("9"), buildButton("+")]),
                Row(children: [buildButton("4"), buildButton("5"), buildButton("6"), buildButton("-")]),
                Row(children: [buildButton("1"), buildButton("2"), buildButton("3"), buildButton("*")]),
                Row(children: [buildButton("0"), buildButton("C"), buildButton("="), buildButton("/")]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}