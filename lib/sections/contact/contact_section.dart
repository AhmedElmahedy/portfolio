import 'package:flutter/material.dart';
import 'package:portfolio/sections/contact/contact_form.dart';
import 'package:portfolio/sections/contact/social_buttons.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    // final isMobile = MediaQuery.of(context).size.width < 900 ;
    return LayoutBuilder(builder: (context, constrained){
      final isMobile = constrained.maxWidth < 950 ;
      return Container(
        color: Color(0XFF0F1123),
        padding: EdgeInsets.symmetric(vertical: 60, horizontal: 24),
        width: double.infinity,
        child: Column(
          children: [
            ShaderMask(
              shaderCallback: (bounds) =>
                  LinearGradient(colors: [Colors.pinkAccent, Colors.blueAccent])
                      .createShader(bounds),
              child: Text(
                "Contact",
                style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
            ),
            SizedBox(height: 40,),
            isMobile ? Column(
              children: [
                ContactForm(),
                SizedBox(height: 32,),
                SizedBox(
                    width: 400,
                    child: SocialButtons(isColumn: true,)),
              ],
            ):  Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Contact Form
                Flexible(
                  flex: 2,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 480),
                    child:  ContactForm(),
                  ),
                ),

                const SizedBox(width: 40),

                /// Social Buttons
                Flexible(
                  flex: 1,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 350),
                    child:  SocialButtons(isColumn: true),
                  ),
                ),
              ],
            ),

          ],
        ),
      );
    }
    );

  }
}
