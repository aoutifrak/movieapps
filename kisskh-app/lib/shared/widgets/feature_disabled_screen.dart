import 'package:flutter/material.dart';

class FeatureDisabledScreen extends StatelessWidget {
  final String feature;

  const FeatureDisabledScreen({super.key, required this.feature});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(feature)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            '$feature are currently disabled by the app configuration.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
