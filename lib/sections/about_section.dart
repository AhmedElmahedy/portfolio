import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  final VoidCallback onLetsTalk;

  const AboutSection({super.key, required this.onLetsTalk});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 550;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 60),
      color: Color(0xff1a1c2e),
      width: double.infinity,
      child: Column(
        crossAxisAlignment:
            isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          ShaderMask(
            shaderCallback: (bounds) =>
                LinearGradient(colors: [Colors.pinkAccent, Colors.blueAccent])
                    .createShader(bounds),
            child: Text(
              "About Me",
              style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
          ),
          SizedBox(
            height: 24,
          ),
          Text(
            "I'm Ahmed Elmahdy, a passionate Flutter developer who loves building clean, fast, and functional apps with beautiful UI.\n"
            "Graduating in 2025, I've built multiple apps using BLoC, Clean Architecture, and integrated real APIs.\n\n"
            "I enjoy solving UI challenges, optimizing performance, and making apps feel smooth and modern.",
            style: TextStyle(
              color: Colors.white70,
              fontSize: 16,
              height: 1.6,
            ),
            textAlign: isMobile ? TextAlign.center : TextAlign.start,
          ),
          SizedBox(
            height: 32,
          ),
          Align(
            alignment: isMobile ? Alignment.center : Alignment.centerLeft,
            child: ElevatedButton(
              onPressed: onLetsTalk,
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30))),
              child: Text("Let's Talk"),
            ),
          )
        ],
      ),
    );
  }
}
