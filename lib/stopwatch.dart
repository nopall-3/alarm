import 'package:flutter/material.dart';

class StopwatchPage extends StatefulWidget {
  const StopwatchPage({super.key});

  @override
  State<StopwatchPage> createState() => _StopwatchPageState();
}

class _StopwatchPageState extends State<StopwatchPage> {
  int jam = 15;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("StopWatch"),
        backgroundColor: Colors.blueAccent,
      ),

      body: ListView(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.only(top: 20),
            child: Text("Stopwatch", style: TextStyle(fontSize: 35)),
          ),
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(150),
              border: Border.all(color: Colors.blueAccent, width: 5),
            ),
            child: Center(child: Text("$jam : $jam")),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsetsGeometry.only(top: 300),
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      jam = 0 ;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(),
                    padding: EdgeInsetsGeometry.all(16),
                  ),
                  child: Icon(Icons.history, size: 40, color: Colors.blueAccent),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(top: 300, left: 10, right: 10),
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      jam++;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(),
                    padding: EdgeInsetsGeometry.all(16),
                  ),
                  child: Icon(
                    Icons.play_arrow,
                    size: 60,
                    color: Colors.blueAccent,
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(top: 300),
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    shape: CircleBorder(),
                    padding: EdgeInsetsGeometry.all(16),
                  ),
                  child: Icon(Icons.timer, size: 40, color: Colors.blueAccent),
                ),
              ),
            ],
          ),
        ],
      ),

      // ListView.builder(
      //   itemCount: 20,
      //   itemBuilder: (context, index) {
      //   return Text("data");
      // },),

      // ListView(
      //   children: [
      //     Text("data dummy"),
      //   ],
    );
  }
}