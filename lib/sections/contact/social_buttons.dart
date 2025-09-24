import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:portfolio/core/links.dart';
import 'package:portfolio/core/url_launcher.dart';

class SocialButtons extends StatelessWidget {
  final bool isColumn;

  const SocialButtons({super.key, this.isColumn = false});

  @override
  Widget build(BuildContext context) {
    return isColumn
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: buildButtons()
                .map(
                  (btn) => Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: btn,
                  ),
                )
                .toList(),
          )
        : Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: buildButtons(),
          );
  }

  List<Widget> buildButtons() {
    return [
      buildButton(
          icon: Icons.phone,
          label: "Phone: ${Links.phone}",
          url: "tel:${Links.phone}"),
      buildButton(
          icon: FontAwesomeIcons.whatsapp,
          label: "WhatsApp",
          url: Links.whatsApp),
      buildButton(
          icon: FontAwesomeIcons.github,
          label: "GitHub",
          url: Links.gitHub),
      buildButton(
          icon: FontAwesomeIcons.linkedin,
          label: "LinkedIn",
          url: Links.linkedIn),
    ];
  }

  buildButton(
      {required IconData icon, required String label, required String url}) {
    return SizedBox(
      height: 60,
      child: ElevatedButton.icon(
        onPressed: () {
         if (kIsWeb){
           UrlLauncher.launchURL(url);
         }else{
           UrlLauncher.launchInBrowser(url);
         }
        },
        icon: Icon(
          icon,
          size: 40,
        ),
        label: Text(
          label,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
        ),
        style: ElevatedButton.styleFrom(
            foregroundColor: Colors.white,
            backgroundColor: getColorForLabel(label),
            // padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 6),
      ),
    );
  }

  Color getColorForLabel(String label) {
    switch (label) {
      case "Phone":
        return Colors.blueGrey.shade800;
      case "WhatsApp":
        return Colors.green;
      case "GitHub":
        return Colors.black;
      case "LinkedIn":
        return Colors.blueAccent;
      default:
        return Colors.teal;
    }
  }
}
