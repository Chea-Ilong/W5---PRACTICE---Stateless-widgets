import 'package:flutter/material.dart';

enum ButtonType {
  primary(Colors.blue),
  secondary(Colors.green),
  disabled(Colors.grey);

  final Color color;
  const ButtonType(this.color);
}

enum IconPosition { left, right }

void main() {
  runApp(MaterialApp(
      home: Scaffold(
    appBar: AppBar(
      title: Text(
        "Custom Buttons",
        style: TextStyle(color: ButtonType.primary.color),
      ),
      backgroundColor: Colors.white,
    ),
    body: const Padding(
      padding: EdgeInsets.all(40),
      child: Column(
        children: [
          CustomButton(
              label: "Submit",
              icon: Icons.check,
              iconPosition: IconPosition.right,
              buttonType: ButtonType.primary),
          SizedBox(height: 20),
          CustomButton(
              label: "Time",
              icon: Icons.timer,
              iconPosition: IconPosition.right,
              buttonType: ButtonType.secondary),
          SizedBox(height: 20),
          CustomButton(
              label: "Account",
              icon: Icons.account_circle,
              buttonType: ButtonType.disabled),
        ],
      ),
    ),
  )));
}

class CustomButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final IconPosition iconPosition;
  final ButtonType buttonType;

  const CustomButton({
    super.key,
    required this.label,
    required this.icon,
    this.iconPosition = IconPosition.left,
    this.buttonType = ButtonType.primary,
  });

  @override
  Widget build(BuildContext context) {
    List<Widget> children = iconPosition == IconPosition.left
        ? [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                decoration: TextDecoration.none,
              ),
            ),
          ]
        : [
            Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                decoration: TextDecoration.none,
              ),
            ),
            const SizedBox(width: 8),
            Icon(icon, color: Colors.white),
          ];
    return Container(
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: buttonType.color,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: children,
      ),
    );
  }
}
