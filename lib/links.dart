import 'package:url_launcher/url_launcher.dart';

// Contact links. An empty value hides its button everywhere.
const github = 'https://github.com/MoizRao00';
const email = ''; // TODO: contact email
const linkedin = ''; // TODO: LinkedIn profile URL
const resume = ''; // TODO: public CV link

/// Opens [url] unless it is empty or a "#" placeholder.
bool isLive(String url) => url.isNotEmpty && url != '#';

void open(String url) => launchUrl(Uri.parse(url));
