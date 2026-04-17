import 'package:flutter/material.dart';

class Calls extends StatelessWidget {
  const Calls({super.key});

  @override
  Widget build(BuildContext context) {
    List callslist = [
      {
        "name": "Martin Torff",
        "time": "5 minutes ago",
        "icon": Icons.local_phone_rounded,
        "avatar" : 'https://i.pravatar.cc/150?img=9',
        "status" : "red",
        "name_color" : "red",
      },
      {
        "name": "Alfonso Rhiel Madsen",
        "time": "7 minutes ago",
        "icon": Icons.local_phone_rounded,
        "avatar" : 'https://i.pravatar.cc/150?img=9',
        "status" : "normal_top",
        "name_color" : "normal",

      },
      {
        "name": "Carla Korsgaard",
        "time": "10 minutes ago",
        "icon": Icons.local_phone_rounded,
        "avatar" : 'https://i.pravatar.cc/150?img=9',
        "status" : "normal_down",
        "name_color" : "normal",
      },
      {
        "name": "Cristofer Passaquindici Arcand",
        "time": "12 minutes ago",
        "icon": Icons.videocam_rounded,
        "avatar" : 'https://i.pravatar.cc/150?img=9',
        "status" : "red",
        "name_color" : "red"
      },
      {
        "name": "Zaire Passaquindici Arcand",
        "time": "15 minutes ago",
        "icon": Icons.local_phone_rounded,
        "avatar" : 'https://i.pravatar.cc/150?img=9',
        "status" : "normal_down",
        "name_color" : "normal",
      },
      {
        "name": "Martin Dorwart",
        "time": "16 minutes ago",
        "icon": Icons.local_phone_rounded,
        "avatar" : 'https://i.pravatar.cc/150?img=9',
        "status" : "normal_down",
        "name_color" : "normal",
      },
      {
        "name": "Phillip Westervelt",
        "time": "18 minutes ago",
        "icon": Icons.local_phone_rounded,
        "avatar" : 'https://i.pravatar.cc/150?img=9',
        "status" : "normal_down",
        "name_color" : "normal",
      },
      {
        "name": "Terry Dokidis",
        "time": "20 minutes ago",
        "icon": Icons.videocam_rounded,
        "avatar" : 'https://i.pravatar.cc/150?img=9',
        "status" : "red",
        "name_color" : "red"
      },
      {
        "name": "Davis Westervelt",
        "time": "25 minutes ago",
        "icon": Icons.local_phone_rounded,
        "avatar" : 'https://i.pravatar.cc/150?img=9',
        "status" : "normal_top",
        "name_color" : "normal",
      },
    ];

    return Scaffold(
      body: Container(
        color: Color(0xFFFFFFFF),
        child: ListView.builder(
            itemCount: callslist.length + 2,
            itemBuilder: (context, index) {
              if (index == 0) {
                return ListTile(
                  leading: Container(
                    width: 56,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: Color(0xFF02B099)
                    ),
                    child: IconButton(
                        onPressed: () {},
                        icon: Icon(Icons.link, color: Color(0xFFFFFFFF)), iconSize: 32,),
                  ),
                  title: Text(
                    "Create call link",
                    style: TextStyle(
                        fontFamily: "Helvetica",
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3A4B55)),
                  ),
                  subtitle: Text(
                    "Share a link for your WhatsApp call",
                    style: TextStyle(
                        fontFamily: "Helvetica",
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF768289)),
                  ),
                );
              } else if (index == 1) {
                return Padding(
                  padding: EdgeInsets.only(left: 24),
                  child: Text(
                    "Recent",
                    style: TextStyle(
                        fontFamily: "Helvetica",
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF30414C)),
                  ),
                );
              } else {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 32,
                    backgroundImage: NetworkImage(callslist[index-2]["avatar"]),
                  ),
                  title: Text(
                    "${callslist[index - 2]["name"]}",
                    style: TextStyle(
                        fontFamily: "Helvetica",
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                        color : callslist[index - 2]["name_color"] == "normal" ? Color(0xFF3A4B55) : Color(0xFFFB0000),
                    ),
                  ),
                  subtitle: Row(
                    children: [
                      callslist[index-2]["status"] == "normal_top" ? Icon(Icons.call_made, size: 15, color: Color(0xFF017B6B),) : 
                      callslist[index-2]["status"] == "normal_down" ? Icon(Icons.call_received, size: 15, color: Color(0xFF017B6B),) 
                      : Icon(Icons.call_received, color: Colors.red,size: 15),
                      SizedBox(width: 3,),
                      Text(
                        "${callslist[index - 2]["time"]}",
                        style: TextStyle(
                          fontFamily: "Helvetica",
                          fontWeight: FontWeight.w400,
                          fontSize: 13,
                          color: Color(0xFF768289),
                        ),
                      ),
                    ],
                  ),
                  trailing: IconButton(onPressed: (){}, icon: Icon(callslist[index-2]["icon"], color: Color(0xFF02B099),), iconSize: 20,),
                );
              }
            }
          ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){}, 
        backgroundColor: const Color(0xFF016B5D),
        child: Icon(Icons.add_ic_call_rounded, color : Color(0xFFFBFBFB), size: 24,),
        ),
    );

  }
}
