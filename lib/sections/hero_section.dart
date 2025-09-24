import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'package:portfolio/core/links.dart';
import 'package:portfolio/core/url_launcher.dart';

class HeroSection extends StatefulWidget {
  const HeroSection({super.key});

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> glowAnimation;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );

    glowAnimation = Tween<double>(begin: 0.4, end: 0.9).animate(
      CurvedAnimation(parent: animationController, curve: Curves.easeInOut),
    );
    animationController.repeat(reverse: true);
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 550;
    final imageSize = isMobile ? width * 0.7 : 300.0;
    if(!mounted) return SizedBox();
    return Container(
      color: Color(0xFF0F1123),
      child: Flex(
        direction: isMobile ? Axis.vertical : Axis.horizontal,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Flexible(
            flex: isMobile ? 0 : 1,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: isMobile
                    ? CrossAxisAlignment.center
                    : CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  buildGradientText('Ahmed Elmahdy', 42,
                      [Colors.pinkAccent, Colors.blueAccent]),
                  SizedBox(
                    height: 10,
                  ),
                  buildGradientText('FLUTTER DEVELOPER', 28,
                      [Colors.cyanAccent, Colors.blueAccent]),
                  SizedBox(
                    height: 20,
                  ),
                  Text(
                    'I build beautiful, functional apps using Flutter and modern architecture.',
                    textAlign: isMobile ? TextAlign.center : TextAlign.start,
                    style: const TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  ElevatedButton.icon(
                    onPressed: () {

                      if(kIsWeb){
                        UrlLauncher.launchURL(Links.cv);
                      }else{
                        UrlLauncher.launchInBrowser(Links.cv);
                      }
                    },
                    icon: const Icon(Icons.download),
                    label: const Text("Download CV"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (!isMobile) const SizedBox(width: 40),
          Flexible(
            flex: isMobile ? 0 : 1,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: AnimatedBuilder(
                animation: glowAnimation,
                builder: (context, child) {
                  return Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                        gradient: LinearGradient(
                            colors: [
                              Colors.pinkAccent,
                              Colors.blueAccent,
                              Colors.cyanAccent,
                              Colors.deepPurpleAccent,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight),
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.blueAccent
                                  .withOpacity(glowAnimation.value),
                              blurRadius: 10 * glowAnimation.value,
                              spreadRadius: 6 * glowAnimation.value)
                        ]),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: SizedBox(
                          width: imageSize,
                          height: imageSize,
                          child: Image.asset(
                            'assets/images/picture_me.jpg',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget buildGradientText(String text, double fontSize, List<Color> colors) {
    return ShaderMask(
      shaderCallback: (bounds) =>
          LinearGradient(colors: colors).createShader(bounds),
      child: Text(
        text,
        style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.bold,
            color: Colors.white),
      ),
    );
  }
}
