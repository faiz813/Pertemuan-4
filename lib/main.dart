import 'package:flutter/material.dart';
import 'package:pertemuan_4/widgets/chip_widget.dart';
import 'package:pertemuan_4/widgets/header_widget.dart';
import 'package:pertemuan_4/widgets/quest_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // ✅ DATA DUMMY QUEST RPG — ubah data di sini sesuai kebutuhan
  final List<Map<String, String>> questList = const [
    {
      "title": "Memburu Serigala",
      "reward": "20 Gold + 50 EXP",
    },
    {
      "title": "Menyerahkan Ramuan Penyembuh",
      "reward": "1 Health Potion + 30 EXP",
    },
    {
      "title": "Menjelajahi Gua Kegelapan",
      "reward": "50 Gold + 100 EXP + Pedang Besi",
    },
    {
      "title": "Melindungi Desa dari Goblin",
      "reward": "80 Gold + 120 EXP",
    },
    {
      "title": "Mencuri Telur Naga",
      "reward": "200 Gold + 300 EXP + Mahkota Naga",
    },
  ];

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
                    value: 80,
                  ),
                  ChipWidget(
                    color: const Color.fromARGB(255, 244, 181, 54),
                    icon: Icons.shield,
                    label: "Shield :",
                    value: 80,
                  ),
                  ChipWidget(
                    color: const Color.fromARGB(255, 7, 177, 64),
                    icon: Icons.favorite,
                    label: "Armor :",
                    value: 80,
                  ),
                ],
              ),
              SizedBox(height: 8,),
              Text("Quest list"),
              SizedBox(height: 8,),
              // ✅ Render QuestWidget secara dinamis dari questList
              Expanded(
                child: ListView.separated(
                  itemCount: questList.length,
                  separatorBuilder: (_, __) => SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    return QuestWidget(
                      title: questList[index]["title"]!,
                      reward: questList[index]["reward"]!,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
