import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

const String appVersion = '1.0.0';
const String policyUrl = 'https://glovenorg.github.io/unitcrate/privacy-policy.html';
const String repoUrl = 'https://github.com/glovenorg/unitcrate';
const String supportUrl = 'https://github.com/glovenorg/unitcrate/issues';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: <Widget>[
          Center(
            child: Column(
              children: <Widget>[
                Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: <Color>[
                        scheme.primary,
                        Color.lerp(scheme.primary, Colors.black, 0.4)!,
                      ],
                    ),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: scheme.primary.withValues(alpha: 0.3),
                        blurRadius: 24,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.swap_horiz, color: Colors.white, size: 46),
                ),
                const SizedBox(height: 14),
                const Text(
                  'UnitCrate',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, letterSpacing: -0.4),
                ),
                const SizedBox(height: 2),
                Text(
                  'Version $appVersion',
                  style: TextStyle(fontSize: 13, color: scheme.onSurfaceVariant),
                ),
                const SizedBox(height: 6),
                Text(
                  'Fast, offline unit converter.',
                  style: TextStyle(fontSize: 14, color: scheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          _Section(
            title: 'Privacy at a glance',
            children: <Widget>[
              const _CheckRow('No accounts and no sign-in'),
              const _CheckRow('No analytics, tracking or advertising'),
              const _CheckRow('No personal data collected or shared'),
              const _CheckRow('No Android permissions requested'),
              const _CheckRow('Works entirely offline'),
            ],
          ),
          _Section(
            title: 'Privacy policy',
            children: <Widget>[
              Text(
                'Tap to read the full policy (also linked from the Google Play listing):',
                style: TextStyle(fontSize: 13.5, color: scheme.onSurfaceVariant),
              ),
              const SizedBox(height: 8),
              const _LinkText(policyUrl),
              const SizedBox(height: 12),
              Text(
                'Summary: UnitCrate performs every conversion on your device. '
                'It does not collect, transmit, sell or share any information. '
                'It contains no ads, no third-party analytics and no user accounts. '
                'Uninstalling the app removes everything, because nothing is stored off the device.',
                style: TextStyle(fontSize: 13.5, height: 1.5, color: scheme.onSurface),
              ),
            ],
          ),
          _Section(
            title: 'Permissions',
            children: <Widget>[
              Text(
                'UnitCrate declares no Android permissions. It has no internet access, '
                'cannot read your files, contacts, camera, microphone or location, '
                'and does not run background services.',
                style: TextStyle(fontSize: 13.5, height: 1.5, color: scheme.onSurface),
              ),
            ],
          ),
          _Section(
            title: 'Support',
            children: <Widget>[
              Text(
                'Questions, bug reports or privacy requests:',
                style: TextStyle(fontSize: 13.5, color: scheme.onSurfaceVariant),
              ),
              const SizedBox(height: 8),
              const _LinkText(supportUrl),
            ],
          ),
          _Section(
            title: 'Open source',
            children: <Widget>[
              Text(
                'The complete Flutter source code is public:',
                style: TextStyle(fontSize: 13.5, color: scheme.onSurfaceVariant),
              ),
              const SizedBox(height: 8),
              const _LinkText(repoUrl),
            ],
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              '© 2026 AHMED MAACHE',
              style: TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}

class _LinkText extends StatelessWidget {
  const _LinkText(this.url);

  final String url;

  Future<void> _open(BuildContext context) async {
    final messenger = ScaffoldMessenger.maybeOf(context);
    bool opened = false;
    try {
      opened = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } on Exception {
      opened = false;
    }
    if (!opened && messenger != null) {
      messenger.showSnackBar(SnackBar(content: Text('Could not open $url')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Align(
      alignment: Alignment.centerLeft,
      child: InkWell(
        borderRadius: BorderRadius.circular(6),
        onTap: () => _open(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 3),
          child: Text(
            url,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: scheme.primary,
              decoration: TextDecoration.underline,
              decorationColor: scheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      color: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.55)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              title,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 10),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _CheckRow extends StatelessWidget {
  const _CheckRow(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(Icons.check_circle, size: 18, color: scheme.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(label, style: const TextStyle(fontSize: 13.5, height: 1.4)),
          ),
        ],
      ),
    );
  }
}
