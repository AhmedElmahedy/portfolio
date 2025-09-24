import 'package:flutter/material.dart';
import 'package:portfolio/sections/skills/skills_model.dart';

class SkillsCard extends StatelessWidget {
  SkillsModel skills;

  SkillsCard({super.key, required this.skills});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: DecorationImage(
            image: AssetImage(skills.backgroundPath), fit: BoxFit.fill),
      ),
      padding: EdgeInsets.all(24),
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            skills.iconPath,
            fit: BoxFit.cover,
            height: 80,
            width: 80,
          ),
          SizedBox(
            height: 16,
          ),
          Text(
            skills.title,
            style: TextStyle(
                color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(
            height: 12,
          ),
          for (var tool in skills.tools)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 4),
              child: Text(
                tool,
                style: TextStyle(color: Colors.white70),
              ),
            ),
        ],
      ),
    );
  }
}
