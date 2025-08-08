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
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: ListTile(
          leading: const CircleAvatar(
            backgroundImage: NetworkImage(
                'https://plus.unsplash.com/premium_photo-1689568126014-06fea9d5d341?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MXx8cHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D'),
            radius: 30,
          ),
          title: const Text(
            'Aron',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
          ),
          subtitle: const Text(
            'Lorem ipsum dolor sit',
            style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
          ),
          trailing: Column(
            children: [
              const Text(
                '5:27 am',
                style: TextStyle(
                    color: Color(0xff026500),
                    fontWeight: FontWeight.w700,
                    fontSize: 14),
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                height: 20,
                width: 20,
                decoration: const BoxDecoration(
                    shape: BoxShape.circle, color: Color(0xff026500)),
                child: const Center(
                    child: Text(
                  '8',
                  style: TextStyle(color: Colors.white),
                )),
              )
            ],
          ),
        ),
      ),
    );
  }
}
