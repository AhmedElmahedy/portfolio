import 'package:flutter/material.dart';
import 'package:portfolio/responsive/responsive_layout.dart';
import 'package:portfolio/sections/about_section.dart';
import 'package:portfolio/sections/contact/contact_section.dart';
import 'package:portfolio/sections/hero_section.dart';
import 'package:portfolio/sections/navbar.dart';
import 'package:portfolio/sections/projects/project_section.dart';
import 'package:portfolio/sections/skills/skills_section.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController scrollController = ScrollController();
  late var currentSection = 'home';
  final homeKey = GlobalKey();
  final aboutKey = GlobalKey();
  final skillsKey = GlobalKey();
  final projectsKey = GlobalKey();
  final contactKey = GlobalKey();

  bool isDrawerOpen = false;

  void scrollToSection(GlobalKey key) {
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(context,
          duration: Duration(milliseconds: 200), curve: Curves.easeInOut);
      setState(() {
        isDrawerOpen = false;
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    scrollController.addListener(onScroll);
  }

  @override
  Widget build(BuildContext context) {
    var screenWidth = MediaQuery.of(context).size.width;
    var isMobile = screenWidth < 550;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!isMobile && isDrawerOpen) {
        setState(() {
          isDrawerOpen = false;
        });
      }
    });
    return Scaffold(
      backgroundColor: Color(0xff0f1123),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(50),
        child: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Color(0xff0f1123),
          title: Navbar(
            currentSection: currentSection,
            isMobile: isMobile,
            onItemSelected: scrollHandler,
            onMenuPressed: () {
              setState(() {
                isDrawerOpen = true;
              });
            },
          ),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            controller: scrollController,
            child: Column(
              children: [
                ResponsiveLayout(
                  mobile: Column(
                    children: [
                      buildSection(key: homeKey, child: HeroSection()),
                      buildSection(
                          key: aboutKey,
                          child: AboutSection(
                            onLetsTalk: () => scrollHandler("contact"),
                          )),
                      buildSection(key: skillsKey, child: SkillsSection()),
                      buildSection(key: projectsKey, child: ProjectsSection()),
                      buildSection(key: contactKey, child: ContactSection()),
                    ],
                  ),
                  desktop: Column(
                    children: [
                      buildSection(key: homeKey, child: HeroSection()),
                      buildSection(
                          key: aboutKey,
                          child: AboutSection(
                            onLetsTalk: () => scrollHandler("contact"),
                          )),
                      buildSection(key: skillsKey, child: SkillsSection()),
                      buildSection(key: projectsKey, child: ProjectsSection()),
                      buildSection(key: contactKey, child: ContactSection()),
                    ],
                  ),
                  tablet: Column(
                    children: [
                      buildSection(key: homeKey, child: HeroSection()),
                      buildSection(
                          key: aboutKey,
                          child: AboutSection(
                            onLetsTalk: () => scrollHandler("contact"),
                          )),
                      buildSection(key: skillsKey, child: SkillsSection()),
                      buildSection(key: projectsKey, child: ProjectsSection()),
                      buildSection(key: contactKey, child: ContactSection()),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (isDrawerOpen)
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: () {
                  setState(() {
                    isDrawerOpen = false;
                  });
                },
                child: Row(
                  children: [
                    Expanded(child: Container()),
                    Container(
                      width: 200,
                      height: double.infinity,
                      decoration: BoxDecoration(
                          gradient: LinearGradient(
                              colors: [Color(0xe00d0e28), Color(0xc213164d)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.4),
                              blurRadius: 12,
                            )
                          ]),
                      padding:
                          EdgeInsets.symmetric(vertical: 50, horizontal: 16),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            drawerItem("Home"),
                            drawerItem("About"),
                            drawerItem("Skills"),
                            drawerItem("Projects"),
                            drawerItem("Contact"),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
        ],
      ),
    );
  }

  Widget buildSection({required Key key, required Widget child}) {
    return Container(
      key: key,
      child: child,
    );
  }

  void scrollHandler(String section) {
    switch (section.toLowerCase()) {
      case "home":
        scrollToSection(homeKey);
        break;
      case "about":
        scrollToSection(aboutKey);
        break;
      case "skills":
        scrollToSection(skillsKey);
        break;
      case "projects":
        scrollToSection(projectsKey);
        break;
      case "contact":
        scrollToSection(contactKey);
        break;
    }
  }

  Widget drawerItem(String title) {
    return ListTile(
        title: Text(
          title,
          style: TextStyle(color: Colors.white),
        ),
        onTap: () {
          Future.delayed(Duration(milliseconds: 20), () {
            scrollHandler(title);
          });
        });
  }

  void onScroll() {
    final sectionOffsets = {
      'home': homeKey.currentContext?.findRenderObject() as RenderBox?,
      "about": aboutKey.currentContext?.findRenderObject() as RenderBox?,
      "skills": skillsKey.currentContext?.findRenderObject() as RenderBox?,
      "projects": projectsKey.currentContext?.findRenderObject() as RenderBox?,
      "contact": contactKey.currentContext?.findRenderObject() as RenderBox?,
    };
    sectionOffsets.forEach((name, box) {
      if (box != null) {
        final position = box.localToGlobal(Offset.zero).dy;
        if (position <= 100 && position + box.size.height > 100) {
          if (currentSection != name) {
            setState(() {
              currentSection = name;
            });
          }
        }
      }
    });
  }
}
