import 'package:flutter/material.dart';

class UnavailablePage extends StatelessWidget {
  const UnavailablePage({super.key});

  static const String _title = 'Other Route';
  static const String _message = 'Unavailable';

  @override
  Widget build(BuildContext context) {
    const textStyle = TextStyle(
      fontSize: 34,
      fontWeight: FontWeight.w700,
      color: Colors.red,
      letterSpacing: 0.4,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(_title),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          _message,
          textAlign: TextAlign.center,
          style: textStyle,
        ),
      ),
    );
  }
}