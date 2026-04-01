import 'package:flutter/material.dart';

class MessagesPage extends StatelessWidget {
  const MessagesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Messages')),
      body: ListView.builder(
        itemCount: 8,
        itemBuilder: (context, i) => ListTile(
          leading: CircleAvatar(child: Text('D${i+1}')),
          title: Text('Dr. Message ${i+1}'),
          subtitle: const Text('Last message preview...'),
          onTap: () {},
        ),
      ),
    );
  }
}
