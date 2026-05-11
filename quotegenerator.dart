import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QuoteGenerator(),
    ),
  );
}

class QuoteGenerator extends StatefulWidget {
  @override
  _QuoteGeneratorState createState() => _QuoteGeneratorState();
}

class _QuoteGeneratorState extends State<QuoteGenerator> {
  List<String> quotes = [
    "Dream big and dare to fail.",
    "Stay hungry, stay foolish.",
    "Success is not final, failure is not fatal.",
    "Believe you can and you're halfway there.",
    "Push yourself, because no one else will.",
    "Great things never come from comfort zones.",
    "Your limitation—it’s only your imagination.",
    "Don’t stop until you’re proud.",
    "Work hard in silence, let success make the noise.",
    "The future depends on what you do today."
  ];

  String currentQuote = "Click the button for a quote";

  void generateQuote() {
    final random = Random();

    setState(() {
      currentQuote = quotes[random.nextInt(quotes.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade100,
      appBar: AppBar(
        title: Text("Random Quote Generator"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.format_quote,
                size: 80,
                color: Colors.deepPurple,
              ),

              SizedBox(height: 30),

              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Text(
                  currentQuote,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: Colors.deepPurple.shade900,
                  ),
                ),
              ),

              SizedBox(height: 40),

              ElevatedButton.icon(
                onPressed: generateQuote,
                icon: Icon(Icons.refresh),
                label: Text("Generate Quote"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  padding: EdgeInsets.symmetric(
                    horizontal: 25,
                    vertical: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
