import 'package:flutter/material.dart';

class DramacoolAppPreview extends StatelessWidget {
  const DramacoolAppPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HiAnime - Watch Anime TV',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: Colors.deepPurple,
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      home: const Scaffold(
        body: Center(child: Text('HiAnime - Watch Anime TV - Setup Complete')),
      ),
    );
  }
}
