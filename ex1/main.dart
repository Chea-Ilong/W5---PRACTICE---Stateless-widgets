import 'package:flutter/material.dart';
import 'dart:ui';

void main() {
  runApp(MaterialApp(
    home: Scaffold(
      backgroundColor: Colors.grey,
      appBar: AppBar(
        title: const Text(
          "My Hobbies",
          style: TextStyle(color: Colors.black),
        ),
        backgroundColor: Colors.white,
      ),
      body: const Padding(
        padding: EdgeInsets.all(40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HobbyCard(
              hobbyTitle: "Travelling",
              hobbyIcon: Icons.travel_explore,
              hobbyColor: Colors.green,
            ),
            SizedBox(height: 10),
            HobbyCard(
              hobbyTitle: "Skating",
              hobbyIcon: Icons.skateboarding,
            ),
          ],
        ),
      ),
    ),
  ));
}

class HobbyCard extends StatelessWidget {
  final String hobbyTitle;
  final IconData hobbyIcon;
  final Color hobbyColor;

  const HobbyCard({
    super.key,
    required this.hobbyTitle,
    required this.hobbyIcon,
    this.hobbyColor = Colors.blue,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
            color: hobbyColor, borderRadius: BorderRadius.circular(20)),
        padding: EdgeInsets.all(20),
        child: Row(
          children: [
            SizedBox(width: 30),
            Icon(hobbyIcon, color: Colors.white, size: 30),
            SizedBox(width: 20),
            Text(
              hobbyTitle,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
              ),
            ),
          ],
        ));
  }
}
