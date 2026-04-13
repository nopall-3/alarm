import 'package:tugas1/editalarm.dart';
import 'package:flutter/material.dart';

class Listalarmpage extends StatefulWidget {
  const Listalarmpage({super.key});

  @override
  State<Listalarmpage> createState() => _ListalarmpageState();
}

class _ListalarmpageState extends State<Listalarmpage> {
  bool isSwitched = false;
  bool isSwitched2 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text("List Alarms"),
      ),
      body: ListView.builder(
        itemCount: 5,
        itemBuilder: (context, index) {
          return Card(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsetsGeometry.all(5),
                  child: Card(
                    elevation: 10.0,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => Editalarm()),
                        );
                      },
                      child: ListTile(
                        leading: Icon(Icons.alarm_sharp),
                        title: Text("02 : 50"),
                        subtitle: Text("Everyday"),
                        trailing:
                            // Icon(Icons.toggle_off),
                            Switch(
                              value: isSwitched,
                              onChanged: (value) => setState(() {
                                isSwitched = value;
                              }),
                            ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}