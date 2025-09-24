import 'package:flutter/material.dart';

class Navbar extends StatelessWidget {
  final bool isMobile;
  final void Function(String section)? onItemSelected;
  final VoidCallback? onMenuPressed;
  final String currentSection;

  const Navbar(
      {super.key,
      required this.isMobile,
      this.onItemSelected,
      this.onMenuPressed,
      required this.currentSection});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          buildLogo(),
          if (!isMobile)
            Row(
              children: [
                navbarItem("Home"),
                navbarItem("About"),
                navbarItem("Skills"),
                navbarItem('Projects'),
                navbarItem("Contact"),
              ],
            )
          else
            GestureDetector(
              onTap: () {
                onMenuPressed?.call();
              },
              child: ShaderMask(
                  shaderCallback: (bounds) => LinearGradient(
                          colors: [Colors.pinkAccent, Colors.blueAccent])
                      .createShader(bounds),
                  child: Icon(
                    Icons.menu,
                    size: 30,
                    color: Colors.white,
                  )),
            )
        ],
      ),
    );
  }

  Widget buildLogo() {
    return ShaderMask(
      shaderCallback: (bounds) =>
          LinearGradient(colors: [Colors.pinkAccent, Colors.blueAccent])
              .createShader(bounds),
      child: Row(
        children: [
          Icon(
            Icons.flutter_dash,
            color: Colors.white,
          ),
          SizedBox(
            width: 6,
          ),
          Text(
            "Ahmed",
            style: TextStyle(
                fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget navbarItem(String title) {
    var isActive = currentSection.toLowerCase() == title.toLowerCase();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12),
      child: InkWell(
        onTap: () {
          if (onItemSelected != null) {
            onItemSelected!(title);
          }
        },
        child: MouseRegion(
          cursor: SystemMouseCursors.click,
          child: Text(
            title,
            style: TextStyle(
                fontSize: 16,
                color: isActive ? Colors.cyan : Colors.white70,
                fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }
}
