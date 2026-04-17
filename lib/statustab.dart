import 'package:flutter/material.dart';

class Status extends StatelessWidget {
  const Status({super.key});

  @override
  Widget build(BuildContext context) {
    List statuslist = [
      {
        "name": 'Martin Torff',
        "last_story": '5 minutes ago',
        "avatar": 'https://i.pravatar.cc/150?img=9'
      },
      {
        "name": 'Alfonso Rhiel Madsen',
        "last_story": '7 minutes ago',
        "avatar": 'https://i.pravatar.cc/150?img=9'
      },
      {
        "name": 'Carla Korsgaard',
        "last_story": '10 minutes ago',
        "avatar": 'https://i.pravatar.cc/150?img=9'
      },
      {
        "name": 'Cristofer Passaquindici Arcand',
        "last_story": '12 minutes ago',
        "avatar": 'https://i.pravatar.cc/150?img=9'
      },
      {
        "name": 'Zaire Passaquindici Arcand',
        "last_story": '15 minutes ago',
        "avatar": 'https://i.pravatar.cc/150?img=9'
      },
      {
        "name": 'Martin Dorwart',
        "last_story": '16 minutes ago',
        "avatar": 'https://i.pravatar.cc/150?img=9'
      },
      {
        "name": 'Phillip Westervelt',
        "last_story": '18 minutes ago',
        "avatar": 'https://i.pravatar.cc/150?img=9'
      },
      {
        "name": 'Terry Dokidis',
        "last_story": '20 minutes ago',
        "avatar": 'https://i.pravatar.cc/150?img=9'
      },
      {
        "name": 'Davis Westervelt',
        "last_story": '22 minutes ago',
        "avatar": 'https://i.pravatar.cc/150?img=9'
      },
    ];

    return Scaffold(
      body: Container(
        color: Color(0xFFFFFFFF),
        child: ListView.builder(
            itemCount: statuslist.length + 2,
            itemBuilder: (context, index) {
              if (index == 0) {
                return ListTile(
                  title: Text(
                    "My Status",
                    style: TextStyle(
                        fontFamily: "Helvetica",
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: Color(0xFF3A4B55)),
                  ),
                  leading: Stack(
                    children: [
                      CircleAvatar(
                        radius: 32,
                        backgroundImage:
                            NetworkImage('https://i.pravatar.cc/150?img=9'),
                      ),
                      Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                color: Colors.white),
                            child: Icon(
                              Icons.add_circle_outlined,
                              color: Color(0xFF02B099),
                              size: 20,
                            ),
                          )),
                    ],
                  ),
                  subtitle: Text(
                    "Tap to add status update",
                    style: TextStyle(
                      fontFamily: "Helvetica",
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: Color(0xFF768289),
                    ),
                  ),
                );
              } else if (index == 1) {
                return Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    "Recent Updates",
                    style: TextStyle(
                      fontFamily: "Helvetica",
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: Color(0xFF768289),
                    ),
                  ),
                );
              } else {
                return ListTile(
                  leading: Container(
                    padding: EdgeInsets.all(2.5),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(70),
                        color: Color(0xFF02B099)),
                    child: CircleAvatar(
                      radius: 26,
                      backgroundImage:
                          NetworkImage(statuslist[index - 2]["avatar"]),
                    ),
                  ),
                  title: Text(
                    "${statuslist[index - 2]["name"]}",
                    style: TextStyle(
                        fontFamily: "Helvetica",
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: Color(0xFF3A4B55)),
                  ),
                  subtitle: Text(
                    "${statuslist[index - 2]["last_story"]}",
                    style: TextStyle(
                      fontFamily: "Helvetica",
                      fontWeight: FontWeight.w400,
                      fontSize: 13,
                      color: Color(0xFF768289),
                    ),
                  ),
                );
              }
            }
            ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton.small(
            onPressed: (){}, 
            backgroundColor: const Color(0xFF02B099),
            child: Icon(Icons.edit_rounded, color: Color(0xFF016B5D), size: 24,),
            ),
            SizedBox(height: 8,),
            FloatingActionButton(
              onPressed: (){},
              backgroundColor: const Color(0xFF016B5D),
              child: Icon(Icons.photo_camera, color: Color(0xFFFBFBFB), size: 24,),
              ),

        ],
      ),
    );
  }
}
