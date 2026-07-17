import 'package:flutter/material.dart';

class ArgentinaPage extends StatelessWidget {
  const ArgentinaPage({super.key});

  static const _pageTitle = 'Football Route';
  static const _countryName = 'Argentina';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(_pageTitle),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          _countryName,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}