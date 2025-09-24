import 'package:url_launcher/url_launcher.dart';

class UrlLauncher {
  static Future<void> launchURL(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, webOnlyWindowName: "_blank");
    } else {
      print("Could not launch $url");
    }
  }

  static Future<void> launchInBrowser(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } else {
      print("Could not launch $url");
    }
  }
}
