import 'package:flutter/material.dart';

class DonationContainer extends StatelessWidget {
  DonationContainer(
      {required this.color,
      required this.text,
      required this.icon,
      required this.contentColor,
      @required this.onTap});
  Color color;
  Color contentColor;
  String text;
  IconData icon;
  void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: color,
            border: Border.all(color: Colors.blue),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                text,
                style: TextStyle(
                    color: contentColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 15),
              ),
              SizedBox(height: 8),
              Icon(
                icon,
                color: contentColor,
                size: 35,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
