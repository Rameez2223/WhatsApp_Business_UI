import 'package:flutter/material.dart';
import 'package:whatsapp_business/screens/MainScreens/call.dart';
import 'package:whatsapp_business/screens/MainScreens/camera.dart';
import 'package:whatsapp_business/screens/MainScreens/chatScreen.dart';
import 'package:whatsapp_business/screens/MainScreens/status.dart';

class MainBar extends StatefulWidget {
  const MainBar({super.key});

  @override
  State<MainBar> createState() => _MainBarState();
}

class _MainBarState extends State<MainBar> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
        length: 4,
        child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            toolbarHeight: 125,
            automaticallyImplyLeading: false,
            title: Row(
              children: const [
                Text(
                  'WhatsApp',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 24,
                  ),
                ),
                Spacer(),
                Icon(
                  Icons.search,
                  size: 32,
                )
              ],
            ),
            bottom: TabBar(
              tabs: [
                Tab(
                  icon: Image.asset(
                    'assets/images/Vector.png',
                  ),
                ),
                const Tab(
                  text: ('CHAT'),
                ),
                const Tab(
                  text: 'STATUS',
                ),
                const Tab(
                  text: 'CALL',
                )
              ],
              indicatorWeight: 3,
              indicatorColor: Colors.white,
              labelStyle:
                  const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
            ),
          ),
          body: const TabBarView(children: [
            CameraScreen(),
            ChatScreen(),
            StatusScreen(),
            CallScreen()
          ]),
        ));
  }
}
