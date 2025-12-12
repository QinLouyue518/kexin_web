import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '刻心 - Carved in Heart',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7CA1B4),
          primary: const Color(0xFF7CA1B4),
          surface: const Color(0xFFF9FAFB),
          background: const Color(0xFFF9FAFB),
        ),
        scaffoldBackgroundColor: const Color(0xFFF9FAFB),
        textTheme: GoogleFonts.notoSansScTextTheme(),
      ),
      home: const LandingPage(),
    );
  }
}

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Determine screen size for responsive layout
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 800;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 80),
            _HeroSection(isMobile: isMobile),
            const SizedBox(height: 120),
            _FeaturesSection(isMobile: isMobile),
            const SizedBox(height: 120),
            _ScreenshotsSection(isMobile: isMobile),
            const SizedBox(height: 100),
            const _Footer(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  final bool isMobile;

  const _HeroSection({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          // App Icon
          Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF7CA1B4).withOpacity(0.15),
                  blurRadius: 30,
                  offset: const Offset(0, 15),
                ),
              ],
            ),
            // 使用 ClipRRect 裁剪图片圆角
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Image.asset(
                'assets/images/logo.png',
                fit: BoxFit.cover,
                // 如果图片未找到，显示默认图标作为后备
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(
                    Icons.auto_awesome,
                    size: 60,
                    color: Color(0xFF7CA1B4),
                  );
                },
              ),
            ),
          )
              .animate()
              .fadeIn(duration: 800.ms)
              .slideY(begin: 0.3, end: 0, curve: Curves.easeOutBack),
          const SizedBox(height: 40),

          // App Name
          Text(
            '刻心',
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  color: const Color(0xFF2C3E50),
                  fontWeight: FontWeight.w900,
                  letterSpacing: 4,
                  fontSize: isMobile ? 48 : 64,
                ),
          )
              .animate(delay: 200.ms)
              .fadeIn(duration: 800.ms)
              .slideY(begin: 0.3, end: 0, curve: Curves.easeOut),
          const SizedBox(height: 16),

          // Slogan
          Text(
            '雕刻时光 · 铭记本心',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: const Color(0xFF7F8C8D),
                  letterSpacing: 2,
                  fontSize: isMobile ? 18 : 24,
                  fontWeight: FontWeight.w300,
                ),
          )
              .animate(delay: 400.ms)
              .fadeIn(duration: 800.ms)
              .slideY(begin: 0.3, end: 0, curve: Curves.easeOut),
          const SizedBox(height: 60),

          // Download Buttons
          Wrap(
            spacing: 24,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              _DownloadButton(
                icon: Icons.android,
                label: 'Android 下载',
                onTap: () async {
                   // Link is empty for now as requested
                   const url = 'https://github.com/QinLouyue518/kexin/releases/download/v1.0.0/app-release.apk'; 
                   if (await canLaunchUrl(Uri.parse(url))) {
                     await launchUrl(Uri.parse(url));
                   }
                },
              ),
              _DownloadButton(
                icon: Icons.desktop_windows,
                label: 'Windows 下载',
                onTap: () async {
                   // Link is empty for now as requested
                   const url = 'https://example.com/windows';
                   if (await canLaunchUrl(Uri.parse(url))) {
                     await launchUrl(Uri.parse(url));
                   }
                },
              ),
            ],
          )
              .animate(delay: 600.ms)
              .fadeIn(duration: 800.ms)
              .slideY(begin: 0.3, end: 0, curve: Curves.easeOut),
        ],
      ),
    );
  }
}

class _DownloadButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _DownloadButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  State<_DownloadButton> createState() => _DownloadButtonState();
}

class _DownloadButtonState extends State<_DownloadButton> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          transform: Matrix4.identity()..scale(_isHovered ? 1.05 : 1.0),
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          decoration: BoxDecoration(
            color: _isHovered ? const Color(0xFF7CA1B4) : Colors.white,
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF7CA1B4).withOpacity(_isHovered ? 0.4 : 0.1),
                blurRadius: _isHovered ? 20 : 10,
                offset: Offset(0, _isHovered ? 8 : 4),
              ),
            ],
            border: Border.all(
              color: const Color(0xFF7CA1B4).withOpacity(0.5),
              width: 1.5,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                widget.icon, 
                color: _isHovered ? Colors.white : const Color(0xFF7CA1B4),
                size: 24,
              ),
              const SizedBox(width: 12),
              Text(
                widget.label,
                style: TextStyle(
                  color: _isHovered ? Colors.white : const Color(0xFF7CA1B4),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeaturesSection extends StatelessWidget {
  final bool isMobile;

  const _FeaturesSection({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    final features = [
      (
        title: '五维画像',
        desc: 'AI 深度侧写你的灵魂',
        icon: Icons.psychology_outlined,
      ),
      (
        title: '时空对话',
        desc: '与过去和未来的自己对话',
        icon: Icons.hourglass_empty_rounded, 
      ),
      (
        title: '记忆星图',
        desc: '可视化你的情绪宇宙',
        icon: Icons.bubble_chart_outlined,
      ),
      (
        title: '隐私安全',
        desc: '本地存储，数据完全掌握在自己手中',
        icon: Icons.lock_outline_rounded,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: features.asMap().entries.map((entry) {
              final index = entry.key;
              final feature = entry.value;
              return _FeatureCard(
                title: feature.title,
                desc: feature.desc,
                icon: feature.icon,
                delay: 800 + (index * 150),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatefulWidget {
  final String title;
  final String desc;
  final IconData icon;
  final int delay;

  const _FeatureCard({
    required this.title,
    required this.desc,
    required this.icon,
    required this.delay,
  });

  @override
  State<_FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<_FeatureCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        width: 280,
        padding: const EdgeInsets.all(32),
        transform: Matrix4.identity()..translate(0.0, _isHovered ? -10.0 : 0.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF7CA1B4).withOpacity(_isHovered ? 0.2 : 0.05),
              blurRadius: _isHovered ? 30 : 20,
              offset: Offset(0, _isHovered ? 15 : 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                shape: BoxShape.circle,
              ),
              child: Icon(
                widget.icon,
                size: 36,
                color: const Color(0xFF7CA1B4),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2C3E50),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              widget.desc,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF95A5A6),
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    )
        .animate(delay: widget.delay.ms)
        .fadeIn(duration: 800.ms)
        .slideY(begin: 0.2, end: 0, curve: Curves.easeOut);
  }
}

class _ScreenshotsSection extends StatelessWidget {
  final bool isMobile;

  const _ScreenshotsSection({required this.isMobile});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Wrap(
            spacing: 60,
            runSpacing: 40,
            alignment: WrapAlignment.center,
            children: List.generate(3, (index) {
              return Container(
                width: 260,
                height: 462, // 260 / (9/16) ≈ 462
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(32),
                  border: Border.all(color: const Color(0xFFEEF2F5), width: 8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 40,
                      offset: const Offset(0, 20),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    color: const Color(0xFFF9FAFB),
                    child: Image.asset(
                      'assets/images/screenshot_${index + 1}.png',
                      fit: BoxFit.cover,
                      // 如果图片未找到，显示默认占位符
                      errorBuilder: (context, error, stackTrace) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.image_outlined,
                                size: 48,
                                color: Colors.grey.withOpacity(0.3),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                'App Screenshot ${index + 1}',
                                style: TextStyle(
                                  color: Colors.grey.withOpacity(0.4),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
              )
                  .animate(delay: (1400 + (index * 200)).ms)
                  .fadeIn(duration: 800.ms)
                  .slideY(begin: 0.1, end: 0, curve: Curves.easeOut);
            }),
          ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Divider(
          color: Colors.grey.withOpacity(0.1), 
          indent: 100, 
          endIndent: 100
        ),
        const SizedBox(height: 40),
        Text(
          '© 2025 刻心 Team',
          style: TextStyle(
            color: Colors.grey[400],
            fontSize: 14,
            letterSpacing: 1,
          ),
        ).animate(delay: 2000.ms).fadeIn(),
      ],
    );
  }
}
