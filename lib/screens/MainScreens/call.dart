import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

class CallScreen extends StatelessWidget {
  const CallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
                shrinkWrap: true,
                itemCount: 11,
                itemBuilder: (context, index) {
                  return index == 0
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 20,
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                'Favorites',
                                style: TextStyle(
                                    fontSize: 28, fontWeight: FontWeight.w500),
                              ),
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Row(
                                children: const [
                                  Icon(
                                    Icons.favorite,
                                    size: 38,
                                  ),
                                  SizedBox(width: 10),
                                  Text(
                                    'Add favorite',
                                    style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w500),
                                  )
                                ],
                              ),
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text('Recent',
                                  style: TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.w500)),
                            ),
                            const SizedBox(
                              height: 10,
                            )
                          ],
                        )
                      : Padding(
                          padding: const EdgeInsets.only(bottom: 20),
                          child: ListTile(
                            leading: const CircleAvatar(
                              backgroundImage: NetworkImage(
                                  'https://cdn.pixabay.com/photo/2023/02/17/16/25/man-7796384_1280.jpg'),
                              radius: 30,
                            ),
                            title: const Text('Ahmad Malik'),
                            subtitle: Row(
                              children: const [
                                Icon(
                                  Icons.call_received,
                                  color: Colors.red,
                                ),
                                Text('July 9, 4:07 PM')
                              ],
                            ),
                            trailing: const Icon(Icons.call),
                          ),
                        );
                }),
          ),
        ],
      ),
    );
  }
}
