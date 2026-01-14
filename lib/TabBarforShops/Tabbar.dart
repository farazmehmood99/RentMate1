import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'Shop1Record.dart';
import 'Shop2Record.dart';
import 'Shop3Record.dart';

class TabbarWidget extends StatefulWidget {
  const TabbarWidget({super.key});

  @override
  State<TabbarWidget> createState() => _TabbarWidgetState();
}

class _TabbarWidgetState extends State<TabbarWidget> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.teal,
        appBar: AppBar(
          foregroundColor: Colors.white,
          title: Text("Tenant Records", style: GoogleFonts.aclonica(color: Colors.white)),
          backgroundColor: Colors.teal,
        ),
        body: Column(
          children: [
            TabBar(
              indicatorColor: Colors.tealAccent,
              dividerHeight: 0.8,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white,
              labelStyle: GoogleFonts.aclonica(),
              tabs: [
                Tab(text: "Shop 1"),
                Tab(text: "Shop 2"),
                Tab(text: "Shop 3"),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [Shop1Record(), Shop2Record(), Shop3Record()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
