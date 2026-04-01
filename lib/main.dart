import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

// Warna CJM
const Color cjmBlack = Color(0xFF000000);
const Color cjmMaroon = Color(0xFF800000);
const Color cjmGold = Color(0xFFFFD700);
const Color cjmGoldDark = Color(0xFFAA8800);
const Color cjmWhite = Color(0xFFFFFFFF);

void main() {
  runApp(const PortalCJMApp());
}

class PortalCJMApp extends StatelessWidget {
  const PortalCJMApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portal CJM',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const MainMenuScreen(),
    );
  }
}

// ─────────────────────────────────────────
// MAIN MENU SCREEN
// ─────────────────────────────────────────
class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  void _openUrl(BuildContext context, String url, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WebViewScreen(url: url, title: title),
      ),
    );
  }

  void _launchExternal(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [cjmBlack, cjmMaroon, cjmBlack],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ── Judul ──
                const MagnificentTitle(),
                const SizedBox(height: 60),

                // ── Menu Icons ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    MenuIconButton(
                      label: 'Pencak Silat',
                      assetImage: 'assets/images/logo_silat.png',
                      onTap: () => _openUrl(
                        context,
                        'https://pencaksilatnationseries.com',
                        'Pencak Silat',
                      ),
                    ),
                    MenuIconButton(
                      label: 'Futsal',
                      assetImage: 'assets/images/logo_futsal.png',
                      onTap: () => _openUrl(
                        context,
                        'https://www.futsalpremierstudentleague.com',
                        'Futsal',
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 80),

                // ── Copyright ──
                Text(
                  '© by arena sport digital',
                  style: TextStyle(
                    fontSize: 12,
                    color: cjmWhite.withOpacity(0.4),
                    fontWeight: FontWeight.w200,
                    letterSpacing: -0.2,
                  ),
                ),

                const SizedBox(height: 16),

                // ── Social Media ──
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SocialButton(
                      assetImage: 'assets/images/logo_youtube.png',
                      colors: const [Color(0xFFFF0000), Color(0xFFCC0000)],
                      onTap: () => _launchExternal(
                          'https://www.youtube.com/@CendrawasihJuaraManajemen'),
                    ),
                    const SizedBox(width: 24),
                    SocialButton(
                      assetImage: 'assets/images/logo_instagram.png',
                      colors: const [
                        Color(0xFF833AB4),
                        Color(0xFFFD1D1D),
                        Color(0xFFFCB045)
                      ],
                      onTap: () => _launchExternal(
                          'https://www.instagram.com/cenderawasihjuaramanajemen/'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// JUDUL MEGAH
// ─────────────────────────────────────────
class MagnificentTitle extends StatelessWidget {
  const MagnificentTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'PORTAL',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w800,
            color: cjmGold,
            letterSpacing: 6,
          ),
        ),
        const SizedBox(height: 4),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [cjmGold, cjmGoldDark],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ).createShader(bounds),
          child: const Text(
            'CENDERAWASIH\nJUARA MANAJEMEN',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w900,
              fontStyle: FontStyle.italic,
              color: Colors.white, // wajib putih agar ShaderMask bekerja
              height: 1.25,
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Garis dekoratif emas
        Container(
          width: 300,
          height: 2,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.transparent, cjmGold, Colors.transparent],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────
// MENU ICON BUTTON
// ─────────────────────────────────────────
class MenuIconButton extends StatelessWidget {
  final String label;
  final String assetImage;
  final VoidCallback onTap;

  const MenuIconButton({
    super.key,
    required this.label,
    required this.assetImage,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 150,
        child: Column(
          children: [
            Image.asset(assetImage, width: 114, height: 114),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                fontStyle: FontStyle.italic,
                color: cjmWhite,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// SOCIAL BUTTON
// ─────────────────────────────────────────
class SocialButton extends StatelessWidget {
  final String assetImage;
  final List<Color> colors;
  final VoidCallback onTap;

  const SocialButton({
    super.key,
    required this.assetImage,
    required this.colors,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(colors: colors),
        ),
        padding: const EdgeInsets.all(10),
        child: Image.asset(assetImage),
      ),
    );
  }
}

// ─────────────────────────────────────────
// WEBVIEW SCREEN
// ─────────────────────────────────────────
class WebViewScreen extends StatefulWidget {
  final String url;
  final String title;

  const WebViewScreen({super.key, required this.url, required this.title});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  late final WebViewController _controller;
  bool _canGoBack = false;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(NavigationDelegate(
        onPageFinished: (_) async {
          final canGoBack = await _controller.canGoBack();
          setState(() => _canGoBack = canGoBack);
        },
      ))
      ..loadRequest(Uri.parse(widget.url));
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        if (_canGoBack) {
          await _controller.goBack();
        } else {
          if (context.mounted) Navigator.pop(context);
        }
      },
      child: Scaffold(
        body: Stack(
          children: [
            WebViewWidget(controller: _controller),

            // ── Floating Buttons ──
            Positioned(
              bottom: 20,
              left: 20,
              child: Row(
                children: [
                  if (_canGoBack)
                    _fab(
                      icon: Icons.arrow_back,
                      bg: cjmMaroon,
                      fg: cjmWhite,
                      onTap: () => _controller.goBack(),
                    ),
                  if (_canGoBack) const SizedBox(width: 16),
                  _fab(
                    icon: Icons.home,
                    bg: cjmGold,
                    fg: cjmBlack,
                    onTap: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fab({
    required IconData icon,
    required Color bg,
    required Color fg,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Icon(icon, color: fg),
      ),
    );
  }
}
