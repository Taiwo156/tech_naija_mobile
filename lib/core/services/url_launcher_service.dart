import 'package:url_launcher/url_launcher.dart' show canLaunchUrl;
import 'package:url_launcher/url_launcher_string.dart' show launchUrlString;

class UrlLauncherService {
  Future<void> launchYoutube(String urlString) async {
    final bool isAppInstalled = await canLaunchUrl(Uri.parse('youtube://'));

    if (isAppInstalled) {
      await launchUrlString(urlString, mode: .externalNonBrowserApplication);
    } else {
      await launchUrlString(urlString, mode: .inAppBrowserView);
    }
  }

  Future<void> launchUrl(String url) async {
    await launchUrlString(url, mode: .inAppBrowserView);
  }
}
