import 'package:flutter/material.dart';

class AddtionalItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  AddtionalItem(
      {super.key,
      required this.icon,
      required this.label,
      required this.value});
  final styles =
      TextStyle(color: Colors.black, fontSize: 15, fontWeight: FontWeight.bold);
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Icon(
            icon,
            size: 35,
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            label,
            style: styles,
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            value,
            style: styles,
          ),
        ],
      ),
    );
  }
}
