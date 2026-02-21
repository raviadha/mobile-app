import 'package:flutter/material.dart';
import 'package:userapp/HomePage.dart';
import 'package:userapp/Splash.dart';

import 'main.dart';

class Dashboard extends StatefulWidget {

  const Dashboard({Key? key}) : super(key: key);


  @override
  State<Dashboard> createState() => _Dashboard();
}

class _Dashboard extends State<Dashboard> {
  String selectedLanguage = "English";
  int _selectedIndex = 0;
  final List<Map<String, String>> zodiacData = [
    {"name": "Aries", "symbol": "♈"},
    {"name": "Taurus", "symbol": "♉"},
    {"name": "Gemini", "symbol": "♊"},
    {"name": "Cancer", "symbol": "♋"},
    {"name": "Leo", "symbol": "♌"},
    {"name": "Virgo", "symbol": "♍"},
    {"name": "Libra", "symbol": "♎"},
    {"name": "Scorpio", "symbol": "♏"},
    {"name": "Sagittarius", "symbol": "♐"},
    {"name": "Capricorn", "symbol": "♑"},
    {"name": "Aquarius", "symbol": "♒"},
    {"name": "Pisces", "symbol": "♓"},
  ];
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   title: Row(
      //     children: [
      //       Image.asset('assets/logo.png', height: 30), // Nakshtra star logo
      //       SizedBox(width: 10),
      //       Column(
      //         crossAxisAlignment: CrossAxisAlignment.start,
      //         children: [
      //           Text('Nakshtra', style: TextStyle(fontWeight: FontWeight.bold)),
      //           Text('₹350 Wallet', style: TextStyle(fontSize: 12, color: Colors.orange)),
      //         ],
      //       ),
      //     ],
      //   ),
      //   actions: [Icon(Icons.star, color: Colors.orange)],
      //   backgroundColor: Colors.transparent,
      //   elevation: 0,
      // ),
      //backgroundColor: Color.fromRGBO(248, 98, 55, 1.0),
      // appBar: AppBar(
      //   title: Text(
      //     "Hello ",
      //     style:
      //     TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
      //   ),
      //   centerTitle: true,
      //   actions: <Widget>[
      //     Container(
      //       padding: EdgeInsets.only(right: 20.0),
      //       child: InkWell(
      //           onTap: () {
      //
      //           },
      //
      //           child:Icon(Icons.notification_important_outlined)),
      //     )
      //   ],
      // ),
      //backgroundColor: Color.fromRGBO(248, 98, 55, 1.0),
      appBar: AppBar(
        title: const Text("Dashboard"),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu), // ☰ Hamburger icon
            onPressed: () {
              Scaffold.of(context).openDrawer(); // Open drawer
            },
          ),
        ),
          actions: <Widget>[
            Container(
              padding: EdgeInsets.only(right: 20.0),
              child: InkWell(
                  onTap: () {

                  },

                  child:Icon(Icons.notification_important_outlined)),
            )
          ],
      ),
      // Drawer
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFFF87B31)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person,
                      size: 40,
                      color: Color(0xFFF87B31),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Sign In",
                    style: TextStyle(color: Colors.white, fontSize: 16),

                  ),

                  const SizedBox(height: 10),


                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.folder),
              title: const Text("Home"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.chat),
              title: const Text("Chat With Astrologer"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.chat),
              title: const Text("AI Chat"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.folder),
              title: const Text("Horoscope"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.folder),
              title: const Text("Personal Daily Prediction"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.language),
              title: const Text("Language"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.feedback),
              title: const Text("Feedback"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.feedback),
              title: const Text("Book Appointment"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.share),
              title: const Text("Share App"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.star_rate_sharp),
              title: const Text("Rate Us"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.account_box_outlined),
              title: const Text("About Us"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.feedback),
              title: const Text("Free Services"),
              onTap: () {
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile
            CircleAvatar(radius: 30, backgroundImage: AssetImage('assets/image/profile.jpg')),
            SizedBox(height: 20),
            // Prediction Card
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Colors.pink.shade50, Colors.orange.shade50]),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Row(children: [Icon(Icons.wb_sunny), SizedBox(width: 10), Text('Today\'s Personal Prediction', style: TextStyle(fontWeight: FontWeight.bold))]),
                  Text('by Dr. Vinay Vedi'),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [Icon(Icons.chat), Text('Talk'), Text('Remedies'), Icon(Icons.home), Text('Vastu')]),
                  ElevatedButton(onPressed: () {}, child: Text('View Now')),
                ],
              ),
            ),
            SizedBox(height: 20),
            // Top Astrologers
            Row(
              children: [
                Text('Top Astrologers', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Spacer(),
                TextButton(onPressed: () {}, child: Text('See All')),
              ],
            ),
            SizedBox(
              height: 120,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  //_AstrologerCard('Astro Mehta\n4.8', 'assets/astro1.jpg'),
                  //_AstrologerCard('Rahul Sharma\n4.7', 'assets/astro2.jpg'),
                  //_AstrologerCard('Gopal Shukla\n4.9', 'assets/astro3.jpg'),
                ],
              ),
            ),
            SizedBox(height: 20),
            // Daily Horoscope Grid
            Row(
              children: [
                Text('Daily Horoscope', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Spacer(),
                TextButton(onPressed: () {}, child: Text('Talk Now')),
              ],
            ),
            GridView.count(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              childAspectRatio: 0.8,
              children: List.generate(12, (i) => Container(
                margin: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      zodiacData[i]['symbol']!,
                      style: const TextStyle(fontSize: 28, color: Colors.orange),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      zodiacData[i]['name']!,
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              )),
            ),
            // Premium Services
            // Container(
            //   padding: EdgeInsets.all(20),
            //   decoration: BoxDecoration(color: Colors.orange.shade100, borderRadius: BorderRadius.circular(20)),
            //   child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            //     Column(children: [Icon(Icons.call), Text('Premium')]),
            //     Column(children: [Icon(Icons.call), Text('Services')]),
            //     Column(children: [Icon(Icons.healing), Text('Remedies')]),
            //     Column(children: [Icon(Icons.person), Text('Profile')]),
            //   ]),
            // ),
          ],
        ),
      ),
      // ================= BOTTOM BAR =================

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: const Color(0xFFF87B31),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
           BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call),
            label: 'Call',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }


}
