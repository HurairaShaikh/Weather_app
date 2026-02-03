import 'package:flutter/material.dart';

class HourlyItem extends StatelessWidget {
  final String time;
  final IconData icon;
  final String value;
  HourlyItem(
      {super.key,
      required this.time,
      required this.icon,
      required this.value});
  final styles =
      TextStyle(color: Colors.black, fontSize: 15, fontWeight: FontWeight.bold);
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100,
      child: Card(
        elevation: 10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            SizedBox(
              height: 10,
            ),
            Text(
              time,
              style: styles,
            ),
            SizedBox(
              height: 10,
            ),
            Icon(
              icon,
              size: 45,
            ),
            SizedBox(
              height: 10,
            ),
            Text(
              value,
              style: styles,
            ),
            SizedBox(
              height: 10,
            )
          ],
        ),
      ),
    );
  }
}
