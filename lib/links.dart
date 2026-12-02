import 'package:url_launcher/url_launcher.dart';

// Contact links. An empty value hides its button everywhere.
const github = 'https://github.com/MoizRao00';
// Joined at runtime so scrapers that grep the built JS for addresses miss it.
final email = ['itsmoiz.dev', 'gmail.com'].join('@');
const phone = '+923288720800';
const whatsapp = 'https://wa.me/923288720800';
const linkedin = 'https://www.linkedin.com/in/moizrao';

/// Opens [url] unless it is empty or a "#" placeholder.
bool isLive(String url) => url.isNotEmpty && url != '#';

void open(String url) => launchUrl(Uri.parse(url));

/// A mailto link with the visitor's name in the subject. Spaces stay %20,
/// not "+", which some mail apps show literally.
String mailto(String name, String message) => Uri(
  scheme: 'mailto',
  path: email,
  query:
      'subject=${Uri.encodeComponent('Project from $name')}&body=${Uri.encodeComponent(message)}',
).toString();
