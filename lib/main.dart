import 'package:flutter/material.dart';
import 'package:tugas1/alarm.dart';
import 'package:tugas1/stopwatch.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'MyAlarm'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( backgroundColor: Colors.blueAccent,
        title: Text("My Alarm"),
        leading: Icon(Icons.circle_notifications),
      ),
      body:
          
          Column(
            children: [
              Padding(
                padding: EdgeInsetsGeometry.only(top: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset("assets/images/jam.jpg", width: 100),
                    Image.network(
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSmn3yjdzV53qI9iUp2lRAlZGQsbN2x7_YzxA&s",
                      width: 100,
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 20),
                child: Text(
                  "19 : 00 WIB",
                  style: TextStyle(
                    color: Colors.blueAccent,
                    fontSize: 60,
                    fontWeight: FontWeight.bold,
                    fontFamily: "calibri",
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.only(top: 5, bottom: 5),
                child: Text("Jam Jakarta", style: GoogleFonts.poppins()),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsetsGeometry.only(right: 10),
                    child: ElevatedButton(
                      onPressed: () {
                        debugPrint("Tombol ditekan!");

                        //pindah halaman maju
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => AlarmPage()),
                        );
                      },
                      child: Text("Buat Alarm"),
                    ),
                  ),

                  Padding(
                    padding: EdgeInsetsGeometry.only(left: 10),
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => StopwatchPage(),
                          ),
                        );
                      },
                      child: Text("Stopwatch"),
                    ),
                  ),
                ],
              ),
            ],
          ),
    );
  }
}