import 'package:flutter/material.dart';
import 'package:portfolio/sections/projects/project_details_dailog.dart';
import 'package:portfolio/sections/projects/project_model.dart';

class ProjectCardStack extends StatefulWidget {
  final ProjectModel project;

  const ProjectCardStack({super.key, required this.project});

  @override
  State<ProjectCardStack> createState() => _ProjectCardStackState();
}

class _ProjectCardStackState extends State<ProjectCardStack> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    double imageWidth = 200;
    double imageHeight = 360;
    double stackOffset = 6;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTap: () {
          showProjectDialog(context, widget.project);
        },
        child: Container(
          width: imageWidth + widget.project.screens.length * stackOffset + 40,
          height: imageHeight + 20,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // صور الكوتشينة الخلفية
              ...widget.project.screens.asMap().entries.map(
                    (entry) {
                  final index = entry.key;
                  final image = entry.value;
                  return Positioned(
                    top: index * stackOffset,
                    left: index * stackOffset,
                    child: Transform.rotate(
                      angle: -0.05 * index,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          image,
                          fit: BoxFit.cover,
                          width: imageWidth,
                          height: imageHeight,
                        ),
                      ),
                    ),
                  );
                },
              ),

              // الصورة الرئيسية + Overlay
              Positioned(
                top: widget.project.screens.length * stackOffset,
                left: widget.project.screens.length * stackOffset,
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 300),
                  width: isHovered ? imageWidth + 20 : imageWidth,
                  height: isHovered ? imageHeight + 20 : imageHeight,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: isHovered
                        ? [
                      BoxShadow(
                        color: Colors.blueAccent.withOpacity(0.4),
                        blurRadius: 18,
                        offset: Offset(0, 6),
                      )
                    ]
                        : [],
                  ),
                  child: Stack(
                    children: [
                      // الصورة نفسها
                      ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: Image.asset(
                          widget.project.coverImage,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),

                      // Overlay عند hover
                      AnimatedOpacity(
                        opacity: isHovered ? 1.0 : 0.0,
                        duration: Duration(milliseconds: 300),
                        child: Container(
                          width: double.infinity,
                          height: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Center(
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.visibility,
                                    color: Colors.white, size: 28),
                                SizedBox(width: 8),
                                Text(
                                  "View Details",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
