import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: ListView.builder(
      itemCount: 11,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(left: 10, top: 10, right: 10),
        child: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: ListTile(
            leading: const CircleAvatar(
              backgroundImage: NetworkImage(
                'https://plus.unsplash.com/premium_photo-1689568126014-06fea9d5d341?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D',
              ),
              radius: 30,
            ),
            title: const Padding(
              padding: EdgeInsets.only(bottom: 5),
              child: Text(
                'Muhammad',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ),
            subtitle: Row(
              children: const [
                Icon(Icons.call, size: 16),
                SizedBox(width: 10),
                Text('voice call', style: TextStyle(fontSize: 16)),
              ],
            ),
            trailing: const Text('7/9/25'),
          ),
        ),
      ),
    ));
  }
}
