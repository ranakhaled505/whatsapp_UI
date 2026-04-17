import 'package:flutter/material.dart';
import 'package:flutter_application_4/callstab.dart';
import 'package:flutter_application_4/chatstab.dart';
import 'package:flutter_application_4/statustab.dart';

class WhatsApp extends StatefulWidget {
  const WhatsApp({super.key});
  @override
  State<WhatsApp> createState() => _WhatsAppState();
}

class _WhatsAppState extends State<WhatsApp> with SingleTickerProviderStateMixin{
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this, initialIndex: 0);
  }
  
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF017B6B),
        title: Text("WhatsApp",
        style: TextStyle(
          color: Color(0xFFFFFFFF),
          fontSize: 20,
          fontWeight: FontWeight.w400,
          fontFamily: 'Helvetica'
        ),
        ),
        actions: [
          IconButton(onPressed:() {} , icon: Icon(Icons.camera_alt_outlined, color: Color(0xFFEEF0F1),), iconSize: 27,),
          IconButton(onPressed:() {} , icon: Icon(Icons.search, color: Color(0xFFEEF0F1),), iconSize: 27,),
          IconButton(onPressed:() {} , icon: Icon(Icons.more_vert, color: Color(0xFFEEF0F1),), iconSize: 27,),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48.0),
          child: Row(
            children: [
              SizedBox(
                width: 54,
                child: IconButton(
                  icon: const Icon(Icons.groups, color: Color(0xFFEEF0F1), size: 30,),
                  onPressed: () {},  
                ),
              ),
              Expanded(
                child: TabBar(
                  indicatorColor: Color(0xFFEEF0F1),
                  indicatorWeight: 3,
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: Color(0xFFEEF0F1),
                  unselectedLabelColor: Colors.white70,
                  controller: _tabController,
                  
                  tabs: [
                  Tab(
                  child: Text("Chats",
                  style: TextStyle(
                    color: Color(0xFFEEF0F1),
                    fontFamily: 'Helvetica',
                    fontSize: 16,
                    fontWeight: FontWeight.bold
                  ),
                  ),),
                  Tab(child: Text("Status",
                  style: TextStyle(
                    color: Color(0xFFEEF0F1),
                    fontFamily: 'Helvetica',
                    fontSize: 16,
                    fontWeight: FontWeight.bold
                  ),
                  ),),
                  Tab(child: Text("Calls",
                  style: TextStyle(
                    color: Color(0xFFEEF0F1),
                    fontFamily: 'Helvetica',
                    fontSize: 16,
                    fontWeight: FontWeight.bold
                  ),
                  ),),
                ]
                ),
              ),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          Chats(),
          Status(),
          Calls(),
        ]
        ),
    );
  }
}
