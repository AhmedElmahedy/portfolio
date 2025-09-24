import 'package:flutter/material.dart';

class SendButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isMobile;

  const SendButton(
      {super.key, required this.onPressed, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    final button = InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 24 : 36,
          vertical: isMobile ? 14 : 18,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: LinearGradient(
            colors: [Colors.pinkAccent, Colors.blueAccent],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.blueAccent.withOpacity(0.3),
              blurRadius: 12,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Text("Send",
        style: TextStyle(
          fontSize: isMobile ? 14 : 16,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2
        ),
        ),
      ),
    );
    return isMobile ? button : MouseRegion(
      cursor: SystemMouseCursors.click,
      child: AnimatedContainer(duration: Duration(milliseconds: 200),
      child: button),
    );
  }
}
