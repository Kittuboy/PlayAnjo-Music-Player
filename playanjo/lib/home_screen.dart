import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  final String name;
  final String photo;

  const HomeScreen({
    super.key,
    required this.name,
    required this.photo,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  int currentIndex = 0;

  final List music = [

    {
      "title": "Blinding Lights",
      "artist": "The Weeknd",
      "image": "https://picsum.photos/300"
    },

    {
      "title": "Believer",
      "artist": "Imagine Dragons",
      "image": "https://picsum.photos/301"
    },

    {
      "title": "Shape of You",
      "artist": "Ed Sheeran",
      "image": "https://picsum.photos/302"
    },

    {
      "title": "Closer",
      "artist": "Chainsmokers",
      "image": "https://picsum.photos/303"
    },

    {
      "title": "Faded",
      "artist": "Alan Walker",
      "image": "https://picsum.photos/304"
    },

    {
      "title": "Animals",
      "artist": "Martin Garrix",
      "image": "https://picsum.photos/305"
    },

    {
      "title": "Stay",
      "artist": "Justin Bieber",
      "image": "https://picsum.photos/306"
    },

    {
      "title": "Thunder",
      "artist": "Imagine Dragons",
      "image": "https://picsum.photos/307"
    },

  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.black,

      /// APPBAR
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text(
          "PlayAnjo",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      /// DRAWER
      drawer: Drawer(

        backgroundColor: Colors.black,

        child: Column(

          children: [

            const SizedBox(height: 60),

            CircleAvatar(
              radius: 45,
              backgroundImage: NetworkImage(widget.photo),
            ),

            const SizedBox(height: 12),

            Text(
              widget.name,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18
              ),
            ),

            const SizedBox(height: 30),

            drawerItem(Icons.library_music,"Library"),
            drawerItem(Icons.favorite,"Liked Songs"),
            drawerItem(Icons.settings,"Settings"),
            drawerItem(Icons.logout,"Logout"),

          ],
        ),
      ),

      /// MUSIC GRID
      body: GridView.builder(

        padding: const EdgeInsets.all(15),

        itemCount: music.length,

        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(

          maxCrossAxisExtent: 220,

          crossAxisSpacing: 15,

          mainAxisSpacing: 15,

          childAspectRatio: 0.72,

        ),

        itemBuilder: (context,index){

          final m = music[index];

          return Container(

            decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.6),
                      blurRadius: 8,
                      offset: const Offset(0,4)
                  )
                ]
            ),

            child: Column(

              children: [

                /// IMAGE
                Expanded(

                  flex: 6,

                  child: ClipRRect(

                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(18),
                      topRight: Radius.circular(18),
                    ),

                    child: Image.network(

                      m["image"],

                      width: double.infinity,

                      fit: BoxFit.cover,

                      errorBuilder: (context,error,stackTrace){

                        return Container(

                          color: Colors.grey,

                          child: const Icon(
                            Icons.music_note,
                            color: Colors.white,
                            size: 40,
                          ),

                        );

                      },

                    ),

                  ),

                ),

                /// TEXT AREA
                Expanded(

                  flex: 4,

                  child: Padding(

                    padding: const EdgeInsets.all(10),

                    child: Column(

                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [

                        Text(
                          m["title"],
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),

                        const SizedBox(height:4),

                        Text(
                          m["artist"],
                          style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 12
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),

                        const Spacer(),

                        const Align(
                          alignment: Alignment.bottomRight,
                          child: Icon(
                            Icons.play_circle_fill,
                            color: Colors.greenAccent,
                            size: 28,
                          ),
                        )

                      ],

                    ),

                  ),

                )

              ],

            ),

          );

        },

      ),

      /// BOTTOM NAV
      bottomNavigationBar: BottomNavigationBar(

        backgroundColor: Colors.black,

        selectedItemColor: Colors.greenAccent,

        unselectedItemColor: Colors.white54,

        currentIndex: currentIndex,

        onTap: (i){

          setState(() {

            currentIndex = i;

          });

        },

        items: const [

          BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: "Home"
          ),

          BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: "Search"
          ),

          BottomNavigationBarItem(
              icon: Icon(Icons.library_music),
              label: "Library"
          ),

          BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: "Profile"
          ),

        ],

      ),

    );

  }

  /// Drawer Item
  Widget drawerItem(icon,title){

    return ListTile(

      leading: Icon(icon,color: Colors.white),

      title: Text(
        title,
        style: const TextStyle(color: Colors.white),
      ),

      onTap: () {},

    );

  }

}