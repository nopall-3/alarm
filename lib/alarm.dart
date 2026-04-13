import 'package:flutter/material.dart';
import 'package:tugas1/listalarm.dart';

class AlarmPage extends StatefulWidget {
  const AlarmPage({super.key});

  @override
  State<AlarmPage> createState() => _AlarmPageState();
}

class _AlarmPageState extends State<AlarmPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text("Set Your Alarm"),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsetsGeometry.only(top: 30),
            child: Center(
              child: Icon(Icons.alarm, size: 300, color: Colors.blueAccent),
            ),
          ),
          Text("02 : 30", style: TextStyle(fontSize: 35)),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text("Set My Alarm"),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Listalarmpage()),
          );
        },
        child: Icon(Icons.alarm_add),
      ),
    );
  }
}