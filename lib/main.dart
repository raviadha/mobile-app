import 'package:flutter/material.dart';
import 'package:userapp/Splash.dart';

import 'Second.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Splash(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;
  //NakshtraHome
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home")),
      body: Center(
        child: ElevatedButton(
            onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const NakshtraHome(),
              ),
            );
          },
          child: const Text("Open Second Screen"),
        ),
      ),
    );
  }
}


class NakshtraHome extends StatelessWidget {
  const NakshtraHome({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Row(
          children: [
            Image.asset('assets/logo.png', height: 30), // Nakshtra star logo
            SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Nakshtra', style: TextStyle(fontWeight: FontWeight.bold)),
                Text('₹350 Wallet', style: TextStyle(fontSize: 12, color: Colors.orange)),
              ],
            ),
          ],
        ),
        actions: [Icon(Icons.star, color: Colors.orange)],
        backgroundColor: Colors.transparent,
        elevation: 0,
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
                  _AstrologerCard('Astro Mehta\n4.8', 'assets/astro1.jpg'),
                  _AstrologerCard('Rahul Sharma\n4.7', 'assets/astro2.jpg'),
                  _AstrologerCard('Gopal Shukla\n4.9', 'assets/astro3.jpg'),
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
                    Icon(Icons.whatshot, color: Colors.orange), // Zodiac icons
                    Text(['Aries', 'Taurus', 'Gemini', 'Cancer', 'Leo', 'Virgo', 'Libra', 'Scorpio', 'Sagittarius', 'Capricorn', 'Aquarius', 'Pisces'][i], style: TextStyle(fontSize: 10)),
                  ],
                ),
              )),
            ),
            // Premium Services
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.orange.shade100, borderRadius: BorderRadius.circular(20)),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
                Column(children: [Icon(Icons.call), Text('Premium')]),
                Column(children: [Icon(Icons.call), Text('Services')]),
                Column(children: [Icon(Icons.healing), Text('Remedies')]),
                Column(children: [Icon(Icons.person), Text('Profile')]),
              ]),
            ),
          ],
        ),
      ),

    );
  }
}
Widget _AstrologerCard(String text, String image) => Container(
  width: 100,
  margin: EdgeInsets.only(right: 16),
  child: Column(
    children: [
      CircleAvatar(radius: 30, backgroundImage: AssetImage(image)),
      SizedBox(height: 8),
      Text(text, textAlign: TextAlign.center, style: TextStyle(fontSize: 12)),
    ],
  ),
);
