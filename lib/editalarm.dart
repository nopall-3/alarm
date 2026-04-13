import 'package:flutter/material.dart';

class Editalarm extends StatefulWidget {
  const Editalarm({super.key});

  @override
  State<Editalarm> createState() => _EditalarmState();
}

class _EditalarmState extends State<Editalarm> {
  bool istoggle = false;
  bool istoggle2 = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Text("Set Your Alarm"),
      ),
      body: Column(
        children: [
          Padding(padding: EdgeInsetsGeometry.only(top: 30), child: Center()),
          Text(
            "10 : 80",
            style: TextStyle(
              color: Colors.blueAccent,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "10 : 80",
            style: TextStyle(
              color: Colors.blueAccent,
              fontSize: 50,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "10 : 80",
            style: TextStyle(
              color: Colors.blueAccent,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
          Padding(padding: EdgeInsetsGeometry.only(top: 30)),
          Column(
            children: [
              InkWell(
                child: ListTile(
                  leading: Text(
                    "Repeat",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: Text(
                    "Edit   >",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(top: 10),
                child: InkWell(
                  child: ListTile(
                    leading: Text(
                      "Repeat",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing:
                        // Icon(Icons.toggle_off),
                        Switch(
                          value: istoggle,
                          onChanged: (value) => setState(() {
                            istoggle = value;
                          }),
                        ),
                    ),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(top: 10),
                child: InkWell(
                  child: ListTile(
                    leading: Text(
                      "Repeat",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing: Text(
                      "Edit   >",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(top: 10),
                child: InkWell(
                  child: ListTile(
                    leading: Text(
                      "Repeat",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing: Text(
                      "Edit   >",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(top: 10),
                child: InkWell(
                  child: ListTile(
                    leading: Text(
                      "Repeat",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing: Text(
                      "Edit   >",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsGeometry.only(top: 10),
                child: InkWell(
                  child: ListTile(
                    leading: Text(
                      "Repeat",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    trailing:
                        // Icon(Icons.toggle_off),
                        Switch(
                          value: istoggle2,
                          onChanged: (value) => setState(() {
                            istoggle2 = value;
                          }),
                        ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}