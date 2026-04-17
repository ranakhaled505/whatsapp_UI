import 'package:flutter/material.dart';

class Chats extends StatelessWidget {
  const Chats({super.key});

  @override
  Widget build(BuildContext context) {
    List chatslist = [
      {
        "name" : "Martin Torff",
        "message" : "Let's Meet", 
        "time" : '11:48',"unread" : 123,
        "avatar" : 'https://i.pravatar.cc/150?img=9',
        "check" : "none"
      },
      {
        "name" : 'Alfonso Rhiel Madsen',"message" : ' Yes, That\'s correct!',"time" : '09:21',"unread" : 0,"avatar" : 'https://i.pravatar.cc/150?img=9',"check" : "read"
      },
      {
        "name" :'Carla Korsgaard',"message" : 'Nice',"time" : '11:48',"unread" : 0,"avatar" :'https://i.pravatar.cc/150?img=9',"check" : "not_sent"
      },
      {
        "name" : 'Cristofer Passaquindici Arcand',"message" : 'It\'s going well here, What about there?',"time" : '11:48',"unread" : 0,"avatar" : 'https://i.pravatar.cc/150?img=9',"check" : "read"
      },
      {
        "name" : 'Zaire Passaquindici Arcand',"message" : 'I am still wondering, when will you grow up.',"time" : '11:48',"unread" : 0,"avatar" : 'https://i.pravatar.cc/150?img=9',"check" : "not_seen"
      },
      {
        "name" : 'Martin Dorwart',"message" : 'Thanks for the Party',"time" : '11:48',"unread" : 0,"avatar" : 'https://i.pravatar.cc/150?img=9',"check" : "none"
      },
      {
        "name" : 'Phillip Westervelt',"message" : 'We had fun last week. Lets plan another party soon !!!',"time" : '11:48',"unread" : 0,"avatar" :'https://i.pravatar.cc/150?img=9',"check" : "none"
      },
      {
        "name" : 'Terry Dokidis',"message" : 'Sorry, I couldn\'t make it for the party last week.',"time" : '11:48',"unread" : 0,"avatar" : 'https://i.pravatar.cc/150?img=9',"check" : "none"
      },
      {
        "name" : 'Davis Westervelt',"message" : 'I am travelling, will call later.',"time" : '11:48',"unread" : 0,"avatar" : 'https://i.pravatar.cc/150?img=9',"check" : "read"
      },
      {
        "name" : 'Cooper Septimus',"message" : 'When will you share the details?',"time" : '11:48',"unread" : 0,"avatar" : 'https://i.pravatar.cc/150?img=9',"check" : "read"
      },
    ];
    return Scaffold(
      body: Container(
        color: Color(0xFFFFFFFF),
        child: ListView.separated(
          separatorBuilder: (context, index) {
            return Divider(
              color: Color(0xFF3A4B55),
              height: 0.5,
              thickness: 0,
              indent: 13,
              endIndent: 13,
            );
          },
          itemCount: chatslist.length,
          itemBuilder: (context, index) {
            return ListTile(
              leading: CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage(chatslist[index]['avatar']),
              ),
              title: Text("${chatslist[index]['name']}",
              style: TextStyle(
                color: Color(0xFF3A4B55),
                fontFamily: 'Helvetica',
                fontSize: 16,
                fontWeight: FontWeight.bold
              ),
              ),
              subtitle: Row(
                    children: [
                    chatslist[index]["check"] == "read" ? Icon(Icons.done_all, size: 12, color: Color(0xFF39AACC))
                    : chatslist[index]["check"] == "not_sent" ? Icon(Icons.done, size: 12, color: Color(0xFF606D75))
                    : chatslist[index]["check"] == "unread" ? Icon(Icons.done_all, size: 12, color: Color(0xFF606D75))
                    : SizedBox(height: 0, width: 0,),
                      SizedBox(width: 3,),
                      Expanded(
                        child: Text(
                          "${chatslist[index]["message"]}",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: "Helvetica",
                            fontWeight: FontWeight.w400,
                            fontSize: 13,
                            color: Color(0xFF768289),
                          ),
                        ),
                      ),
                    ],
                  ),
              trailing: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text("${chatslist[index]['time']}",
                  style: TextStyle(
                    color: Color(0xFF3A4B55),
                    fontFamily: 'Helvetica',
                    fontSize: 13,
                    fontWeight: FontWeight.w400
                  ),
                  ),
                 chatslist[index]['unread'] > 0  ? Container(
                     height: 23,
                     width: 39,
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Color(0xFF02B099),
                        borderRadius: BorderRadius.circular(20),
                        ),
                        child: Center(
                          child: Text(
                            '${chatslist[index]['unread']}',
                            style: const TextStyle(
                              color: Color(0xFFEEF0F1),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              fontFamily: "Helvetica"
                          ),
                        ),
                      ),
                    ) : SizedBox(height: 0, width: 0,)
                ],
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){}, 
        backgroundColor: const Color(0xFF016B5D),
        child: Icon(Icons.chat, color: Color(0xFFFBFBFB), size: 24,),
        ),
    );
  }
}
