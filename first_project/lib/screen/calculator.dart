import 'package:flutter/material.dart';

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  // Functions //

  final TextEditingController _num1 = TextEditingController();
  final TextEditingController _num2 = TextEditingController();
  int total = 0;


  @override
  void initState() {
    super.initState();
    total = 15;
    
  }
  void handleincrement() {
    setState(() {
      total++;
    });
  }
  void handlesubtraction() {
    setState(() {
      total = int.parse(_num1.text) - int.parse(_num2.text);
    });
  }
  void handleaddition() {
    setState(() {
      total = int.parse(_num1.text) + int.parse(_num2.text);
    });
  }
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            TextFormField(controller: _num1,),
            TextFormField(controller: _num2,),
            ElevatedButton(onPressed: () {handleaddition();}, child: Text('Add')),
            ElevatedButton(onPressed: () {handlesubtraction();}, child: Text('Subtract')),
            ElevatedButton(onPressed: () {handleincrement();}, child: Text('Increment')),
            Text('Total: $total'),

          ],
        ),

      ),
    );
  }
}