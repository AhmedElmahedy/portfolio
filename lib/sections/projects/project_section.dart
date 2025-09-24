import 'package:flutter/material.dart';
import 'package:portfolio/sections/projects/project_card_stack.dart';
import 'package:portfolio/sections/projects/project_data.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Color(0xFF0D0F25),
      padding: EdgeInsets.symmetric(vertical: 60, horizontal: 20),
      child: Column(
        children: [
          ShaderMask(
            shaderCallback: (bounds) =>
                LinearGradient(colors: [Colors.pinkAccent, Colors.blueAccent])
                    .createShader(bounds),
            child: Text(
              "Projects",
              style: TextStyle(
                fontSize: 36,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(
            height: 40,
          ),
          Wrap(
              spacing: 200,
              runSpacing: 200,
              children: project
                  .map((project) => ProjectCardStack(project: project))
                  .toList()),
          SizedBox(
            height: 40,
          ),
        ],
      ),
    );
  }
}
