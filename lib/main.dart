import 'package:flutter/material.dart';
import 'package:pertemuan_4/widgets/chip_widget.dart';
import 'package:pertemuan_4/widgets/header_widget.dart';
import 'package:pertemuan_4/widgets/quest_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adventure Guild',
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Adventure Guild",
            style: TextStyle(
              fontWeight: .bold,
              color: const Color.fromARGB(255, 242, 238, 237),
            ),
          ),
          backgroundColor: Colors.purpleAccent,
        ),
        body: Padding(
          padding: const EdgeInsetsGeometry.all(12),
          child: Column(
            children: [
              HeaderWidget(name: "Nama Saya", level: 10, role: "Asassin",),
              SizedBox(height: 8,),
              Row(
                spacing: 8,
                children: [
                  ChipWidget(
                    color: Colors.red,
                    icon: Icons.favorite,
                    label: "HP :",
                    value:80,
                  ),
                  ChipWidget(
                    color: const Color.fromARGB(255, 244, 181, 54),
                    icon: Icons.shield,
                    label: "Shield :",
                    value:80,
                  ),
                  ChipWidget(
                    color: const Color.fromARGB(255, 7, 177, 64),
                    icon: Icons.favorite,
                    label: "Armor :",
                    value:80,
                  ),
                ],
              ),
              Text("Quest list"),
              QuestWidget()
            ],
          ),
          ),
      ),
    );
  }
}
