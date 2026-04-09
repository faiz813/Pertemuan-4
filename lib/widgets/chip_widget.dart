import 'package:flutter/material.dart';



class ChipWidget extends StatelessWidget {
  final Color color;
  final String label;
  final IconData icon;
  final int value;

  const ChipWidget({super.key, required this.color, required this.label, required this.icon, required this.value });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: color.withAlpha(35),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.amber.withAlpha(60))
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color.fromARGB(255, 237, 114, 106),),
          SizedBox(width: 7,),
          Text(label),
          Text(value.toString(), style: const TextStyle(fontWeight: .bold),),
          
        ],
      ),
    );
  }
}