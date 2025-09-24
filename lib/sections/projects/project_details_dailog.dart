import 'package:flutter/material.dart';
import 'package:portfolio/sections/projects/get_hub+button.dart';
import 'package:portfolio/sections/projects/project_model.dart';
import 'package:flutter/gestures.dart';

void showProjectDialog(BuildContext context, ProjectModel project) {
  showDialog(
    context: context,
    builder: (context) => Dialog(
      backgroundColor: const Color(0xFF0F1123),
      insetPadding: const EdgeInsets.all(20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        width: MediaQuery.of(context).size.width * 0.85,
        
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // عنوان المشروع
            ShaderMask(
              shaderCallback: (bounds) => const LinearGradient(
                colors: [Colors.cyanAccent, Colors.purpleAccent],
              ).createShader(bounds),
              child: Text(
                project.title,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 16),
            // وصف المشروع (اختياري)
            RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.white70, fontSize: 16),
                children: [
                  TextSpan(text: "Overview: "),
                  TextSpan(
                    text: project.description,
                    style: const TextStyle(
                      color: Colors.cyanAccent,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // الصور جنب بعض
            Expanded(
              child: ScrollConfiguration(
                behavior: const MaterialScrollBehavior().copyWith(
                  scrollbars: true,
                  dragDevices: {
                    PointerDeviceKind.touch,
                    PointerDeviceKind.mouse,
                  },
                ),
                child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount: project.screens.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemBuilder: (context, index) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        project.screens[index],
                        fit: BoxFit.contain,
                        height: 300,
                      ),
                    );
                  },
                ),
              ),
            ),
            SizedBox(
              height: 40,
            ),
            Align(
                alignment: Alignment.centerRight,
                child: GitHubButton(url: project.link))
            // ElevatedButton.icon(
            //   autofocus: true,
            //   onPressed: () async {
            //     final url = project.link;
            //     if (await canLaunchUrl(Uri.parse(url))) {
            //       launchUrl(Uri.parse(url),
            //           mode: LaunchMode.externalApplication);
            //     }
            //   },
            //   icon: Icon(Icons.code),
            //   label: Text("View on GitHub"),
            //   style: ElevatedButton.styleFrom(
            //     backgroundColor: Colors.black87,
            //     foregroundColor: Colors.white,
            //   ),
            // ),
          ],
        ),
      ),
    ),
  );
}
