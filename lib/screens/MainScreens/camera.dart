import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

class CameraScreen extends StatelessWidget {
  const CameraScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: ListView(children: [
      const Padding(
        padding: EdgeInsets.only(left: 15, top: 10),
        child: Text(
          'Status',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.w500),
        ),
      ),
      const SizedBox(height: 10),
      SizedBox(
        height: 190,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: 6,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Container(
                width: 120,
                decoration: BoxDecoration(
                  image: DecorationImage(
                      image: NetworkImage(index == 0
                          ? 'https://static.vecteezy.com/system/resources/thumbnails/000/696/278/small/textured-black-background.jpg'
                          : 'https://static.vecteezy.com/system/resources/thumbnails/014/001/155/small_2x/amazing-beach-landscape-super-wide-panoramic-exotic-travel-background-luxury-travel-idyllic-couple-honeymoon-love-destination-sunny-sea-sand-sky-exotic-resort-coast-palm-lagoon-seascape-banner-photo.jpg'),
                      fit: BoxFit.fill),
                  color: const Color.fromARGB(255, 179, 174, 174),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(
                          index == 0
                              ? 'https://images.pexels.com/photos/1704488/pexels-photo-1704488.jpeg?cs=srgb&dl=pexels-sulimansallehi-1704488.jpg&fm=jpg'
                              : 'https://images.unsplash.com/photo-1532074205216-d0e1f4b87368?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Nnx8ZmVtYWxlJTIwcHJvZmlsZXxlbnwwfHwwfHx8MA%3D%3D',
                        ),
                        radius: 25,
                      ),
                      const SizedBox(height: 70),
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Text(
                          index == 0 ? 'Add\nstatus' : 'Sana Yosuf',
                          style: const TextStyle(
                              color: Colors.white, fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    ]));
  }
}
