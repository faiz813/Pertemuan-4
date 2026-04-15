import 'package:flutter/material.dart';


class QuestWidget extends StatelessWidget {
  final String title;
  final String reward;

  const QuestWidget({super.key, required this.title, required this.reward});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        
      },
      borderRadius: BorderRadius.circular(14),
      child: Ink(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.green.withAlpha(35),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.deepPurpleAccent.withAlpha(20)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(10),
              blurRadius: 10,
              offset: const Offset(0, 4)
            )
          ]
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 186, 8, 222).withAlpha(15),
                borderRadius: BorderRadius.circular(12)
              ),
              child: Icon(Icons.task_alt, color: Colors.purpleAccent,),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(title),
                  SizedBox(height: 2,),
                  Text("Reward: $reward")
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}