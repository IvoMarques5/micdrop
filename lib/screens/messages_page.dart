import 'package:flutter/material.dart';

//página de mensagens
class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        "Mensagens",
        style: TextStyle(fontSize: 22),
      ),
    );
  }
}