import 'package:flutter/material.dart';

//página inicial
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "HomePage",
        style: TextStyle(fontSize: 22),
      ),
    );
  }
}