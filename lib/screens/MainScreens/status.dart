import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';

class StatusScreen extends StatelessWidget {
  const StatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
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
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 10),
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
          const SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: [
                const Text(
                  'Channels',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
                Container(
                  height: 30,
                  width: 80,
                  decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(50)),
                  child: const Center(
                    child: Text(
                      'Explore',
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundImage: NetworkImage(
                    'https://www.pngmart.com/files/22/Channel-PNG-Clipart.png'),
                radius: 25,
              ),
              title: const Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Text(
                  'The New York Times',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w500),
                ),
              ),
              subtitle: Row(
                children: const [
                  Icon(Icons.image),
                  SizedBox(
                    width: 5,
                  ),
                  Text(
                    'A New York Times Ma...',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w300),
                  )
                ],
              ),
              trailing: Column(
                children: [
                  const Text(
                    '1:21 PM',
                    style: TextStyle(color: Colors.green),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 30,
                    width: 40,
                    decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(20)),
                    child: const Center(
                        child: Text(
                      '812',
                      style: TextStyle(color: Colors.white),
                    )),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundImage: NetworkImage(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSAV9Zg7I46_g4dfx-AY0GYgUiUU8HK7qHC2A&s'),
                radius: 25,
              ),
              title: const Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Text(
                  'Discovery',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w500),
                ),
              ),
              subtitle: Row(
                children: const [
                  Icon(Icons.image),
                  SizedBox(
                    width: 5,
                  ),
                  Text(
                    'Discover New Areas...',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w300),
                  )
                ],
              ),
              trailing: Column(
                children: [
                  const Text(
                    '11:21 PM',
                    style: TextStyle(color: Colors.green),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 30,
                    width: 40,
                    decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(20)),
                    child: const Center(
                        child: Text(
                      '812',
                      style: TextStyle(color: Colors.white),
                    )),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundImage: NetworkImage(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBR0UC4vhw1yiBQWE3v7Sx1vplQIh5IrEbJA&s'),
                radius: 25,
              ),
              title: const Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Text(
                  'Good Morning',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w500),
                ),
              ),
              subtitle: Row(
                children: const [
                  Icon(Icons.image),
                  SizedBox(
                    width: 5,
                  ),
                  Text(
                    'Benefits of Times...',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w300),
                  )
                ],
              ),
              trailing: Column(
                children: [
                  const Text(
                    '03:21 PM',
                    style: TextStyle(color: Colors.green),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 30,
                    width: 40,
                    decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(20)),
                    child: const Center(
                        child: Text(
                      '2',
                      style: TextStyle(color: Colors.white),
                    )),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundImage: NetworkImage(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQzVFHxyKkrB_a3RcLTjCgdLstYikghYURUTg&s'),
                radius: 25,
              ),
              title: const Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Text(
                  'AI Newa',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w500),
                ),
              ),
              subtitle: Row(
                children: const [
                  Icon(Icons.image),
                  SizedBox(
                    width: 5,
                  ),
                  Text(
                    'AI the future of...',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w300),
                  )
                ],
              ),
              trailing: Column(
                children: [
                  const Text(
                    '12:03 PM',
                    style: TextStyle(color: Colors.green),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 30,
                    width: 40,
                    decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(20)),
                    child: const Center(
                        child: Text(
                      '99',
                      style: TextStyle(color: Colors.white),
                    )),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundImage: NetworkImage(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRqEESDL932cfDqLsjogCjzjmIGxjAfWxUKgA&s'),
                radius: 25,
              ),
              title: const Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Text(
                  'Craft',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w500),
                ),
              ),
              subtitle: Row(
                children: const [
                  Icon(Icons.image),
                  SizedBox(
                    width: 5,
                  ),
                  Text(
                    'Think about for your ...',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w300),
                  )
                ],
              ),
              trailing: Column(
                children: [
                  const Text(
                    '11:41 PM',
                    style: TextStyle(color: Colors.green),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 30,
                    width: 40,
                    decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(20)),
                    child: const Center(
                        child: Text(
                      '12',
                      style: TextStyle(color: Colors.white),
                    )),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundImage: NetworkImage(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSFYk1fqR9EJYJxwXmGIWLOobbMJZTMXKS5-w&s'),
                radius: 25,
              ),
              title: const Padding(
                padding: EdgeInsets.only(bottom: 8),
                child: Text(
                  "Let's Talk",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.w500),
                ),
              ),
              subtitle: Row(
                children: const [
                  Icon(Icons.image),
                  SizedBox(
                    width: 5,
                  ),
                  Text(
                    'Sign of a Rich Man...',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w300),
                  )
                ],
              ),
              trailing: Column(
                children: [
                  const Text(
                    '10:21 AM',
                    style: TextStyle(color: Colors.green),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    height: 30,
                    width: 40,
                    decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(20)),
                    child: const Center(
                        child: Text(
                      '13',
                      style: TextStyle(color: Colors.white),
                    )),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Row(
              children: const [
                Text(
                  'Find channels to follow',
                  style: TextStyle(fontSize: 22),
                ),
              ],
            ),
          ),
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundImage: NetworkImage(
                        'https://img.freepik.com/premium-vector/tv-channel-logo-design-template_883220-307.jpg?semt=ais_hybrid&w=740'),
                    radius: 25,
                  ),
                  title: const Text(
                    'Funny Stickers',
                    style: TextStyle(fontSize: 22),
                  ),
                  subtitle: const Text('44k  followers'),
                  trailing: Container(
                    height: 40,
                    width: 70,
                    decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(30)),
                    child: const Center(
                        child: Text(
                      'Follow',
                    )),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundImage: NetworkImage(
                        'https://bcassetcdn.com/public/blog/wp-content/uploads/2021/11/06183243/NBC-1.png'),
                    radius: 25,
                  ),
                  title: const Text(
                    'Funny Clips',
                    style: TextStyle(fontSize: 22),
                  ),
                  subtitle: const Text('208k  followers'),
                  trailing: Container(
                    height: 40,
                    width: 70,
                    decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(30)),
                    child: const Center(
                        child: Text(
                      'Follow',
                    )),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundImage: NetworkImage(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT29VAMEFrYQaqfPIX8WzbkPZy9ZcT9oY_FsA&s'),
                    radius: 25,
                  ),
                  title: const Text(
                    'Girls Dance Videos',
                    style: TextStyle(fontSize: 22),
                  ),
                  subtitle: const Text('116k  followers'),
                  trailing: Container(
                    height: 40,
                    width: 70,
                    decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(30)),
                    child: const Center(
                        child: Text(
                      'Follow',
                    )),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundImage: NetworkImage(
                        'https://marketplace.canva.com/EAE9ud9Qpdg/1/0/1600w/canva-yellow-purple-white-professional-fun-haver-youtube-channel-logo-Va-DnOtvo0k.jpg'),
                    radius: 25,
                  ),
                  title: const Text(
                    'Only Stickers',
                    style: TextStyle(fontSize: 22),
                  ),
                  subtitle: const Text('100k  followers'),
                  trailing: Container(
                    height: 40,
                    width: 70,
                    decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(30)),
                    child: const Center(
                        child: Text(
                      'Follow',
                    )),
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
