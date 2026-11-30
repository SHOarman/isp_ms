import 'package:url_launcher/url_launcher.dart';

/// Helpers to open the phone dialer or email client when contact links are tapped.
class LauncherHelper {
  LauncherHelper._();

  static Future<void> callPhone(String phoneNumber) async {
    final cleaned = phoneNumber.replaceAll(RegExp(r'\s+'), '');
    final uri = Uri(scheme: 'tel', path: cleaned);
    await launchUrl(uri);
  }

  static Future<void> sendEmail(String email) async {
    final uri = Uri(scheme: 'mailto', path: email.trim());
    await launchUrl(uri);
  }
}
