import 'package:flutter/material.dart';
import 'package:portfolio/sections/skills/skills_card.dart';
import 'package:portfolio/sections/skills/skills_data.dart';
import 'package:portfolio/sections/skills/skills_model.dart';

class SkillsSection extends StatelessWidget {
  SkillsSection({super.key});


  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 550;
    return Container(
      color: Color(0xFF0f1123),
      padding: EdgeInsets.symmetric(vertical: 60, horizontal: 24),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ShaderMask(
            shaderCallback: (bounds) =>
                LinearGradient(colors: [Colors.pinkAccent, Colors.blueAccent])
                    .createShader(bounds),
            child: Text(
              "Skills",
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(height: 40,),
          LayoutBuilder(builder: (context, constaints){
            return Wrap(
            spacing: 20,
              runSpacing: 20,
              alignment: WrapAlignment.center,
              children: skills.map((skills) =>
                SizedBox(
                  width: isMobile ? constaints.maxWidth * 0.9 : 300,
                  child: SkillsCard(skills: skills),
                ),).toList()
            );
          })
        ],
      ),
    );
  }
}
