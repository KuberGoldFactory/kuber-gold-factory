import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import '../main.dart';

/// Responsive, dark/light & bilingual footer for Kuber Gold Factory website.
class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key});

  Future<void> _openExternal(String url) async {
    final uri = Uri.parse(url);
    await launchUrl(uri, webOnlyWindowName: '_blank');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.of(context).size.width;
    final isCompact = width < 820;

    return ValueListenableBuilder<bool>(
      valueListenable: isHindiNotifier,
      builder: (context, isHindi, _) {
        final bgColor = isDark ? AppColors.obsidian : const Color(0xFF141414);
        final mutedColor = Colors.white.withOpacity(0.68);
        final subtleBorder = AppColors.gold.withOpacity(0.22);

        return Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: bgColor,
            border: Border(top: BorderSide(color: subtleBorder, width: 1)),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1120),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: isCompact ? 22 : 40,
                  vertical: isCompact ? 36 : 48,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Main 3-Column Responsive Grid
                    Wrap(
                      spacing: 40,
                      runSpacing: 32,
                      alignment: WrapAlignment.spaceBetween,
                      children: [
                        // Column 1: Brand & Factory Address
                        SizedBox(
                          width: isCompact ? double.infinity : 340,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isHindi ? 'कुबेर गोल्ड फॅक्टरी' : 'KUBER GOLD FACTORY',
                                style: const TextStyle(
                                  fontFamily: 'Hero',
                                  color: AppColors.gold,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 2.2,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                isHindi
                                    ? 'उत्कृष्ट निर्माण और आधुनिक डिजिटल नवाचार का संगम।'
                                    : 'Manufacturing excellence meets digital innovation — from factory precision to doorstep services.',
                                style: TextStyle(
                                  fontFamily: 'Hero',
                                  color: mutedColor,
                                  fontSize: 13,
                                  height: 1.55,
                                ),
                              ),
                              const SizedBox(height: 14),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Padding(
                                    padding: EdgeInsets.only(top: 2),
                                    child: Icon(
                                      Icons.location_on_outlined,
                                      size: 15,
                                      color: AppColors.gold,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      'Service Address: Shop No 9, Trupti Park, Survey Number 850 / 851, Lonar Aali, Ravivar Peth, Tehsil Haveli, Dist Pune.',
                                      style: TextStyle(
                                        fontFamily: 'Hero',
                                        color: Colors.white.withOpacity(0.58),
                                        fontSize: 12,
                                        height: 1.5,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Column 2: Quick Navigation
                        SizedBox(
                          width: isCompact ? 160 : 200,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isHindi ? 'त्वरित लिंक' : 'QUICK LINKS',
                                style: const TextStyle(
                                  fontFamily: 'Hero',
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.8,
                                ),
                              ),
                              const SizedBox(height: 14),
                              _FooterLink(
                                label: isHindi ? 'डैशबोर्ड' : 'Dashboard',
                                onTap: () => context.go('/'),
                              ),
                              _FooterLink(
                                label: isHindi ? 'मुख्य आधार' : 'Business Pillars',
                                onTap: () => context.go('/services'),
                              ),
                              _FooterLink(
                                label: isHindi ? 'विज़न' : 'About Vision',
                                onTap: () => context.go('/about'),
                              ),
                              _FooterLink(
                                label: isHindi ? 'सोने के भाव' : 'Live Market Rates',
                                onTap: () => context.go('/gold-rates'),
                              ),
                              _FooterLink(
                                label: isHindi ? 'डीलर नेटवर्क' : 'Dealer Network',
                                onTap: () => context.go('/dealer-network'),
                              ),
                              _FooterLink(
                                label: isHindi ? 'कुबेर गोल्ड एनालिटिक्स' : 'Kuber Gold Analytics (Vlog)',
                                onTap: () => context.go('/kuberg-analytics'),
                              ),
                              _FooterLink(
                                label: isHindi ? 'संपर्क सहायता' : 'Contact Support',
                                onTap: () => context.go('/contact'),
                              ),
                            ],
                          ),
                        ),

                        // Column 3: Legal & Direct Support
                        SizedBox(
                          width: isCompact ? 220 : 260,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isHindi ? 'कानूनी एवं सहायता' : 'LEGAL & SUPPORT',
                                style: const TextStyle(
                                  fontFamily: 'Hero',
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.8,
                                ),
                              ),
                              const SizedBox(height: 14),
                              _FooterLink(
                                label: isHindi ? 'गोपनीयता नीति' : 'Privacy Policy',
                                onTap: () => _openExternal(
                                  'https://kubergoldfactory.com/privacy-policy',
                                ),
                              ),
                              _FooterLink(
                                label: isHindi ? 'सेवा की शर्तें' : 'Terms of Service',
                                onTap: () => _openExternal(
                                  'https://kubergoldfactory.com/terms',
                                ),
                              ),
                              _FooterLink(
                                label: isHindi ? 'खाता हटाएं' : 'Delete Account',
                                onTap: () => _openExternal(
                                  'https://kubergoldfactory.com/delete-account',
                                ),
                              ),
                              const SizedBox(height: 8),
                              _FooterLink(
                                icon: Icons.chat_outlined,
                                label: 'WhatsApp: +91 75883 80084',
                                accent: true,
                                onTap: () => _openExternal('https://wa.me/917588380084'),
                              ),
                              _FooterLink(
                                icon: Icons.mail_outline_rounded,
                                label: 'infra@kubergoldfactory.com',
                                onTap: () =>
                                    _openExternal('mailto:infra@kubergoldfactory.com'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),
                    Divider(color: Colors.white.withOpacity(0.12), height: 1),
                    const SizedBox(height: 18),

                    // Bottom Copyright Row
                    Wrap(
                      spacing: 16,
                      runSpacing: 8,
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          '© ${DateTime.now().year} Kuber Gold Factory. All rights reserved.',
                          style: TextStyle(
                            fontFamily: 'Hero',
                            color: Colors.white.withOpacity(0.55),
                            fontSize: 12,
                          ),
                        ),
                        Text(
                          'Ravivar Peth, Pune • India',
                          style: TextStyle(
                            fontFamily: 'Hero',
                            color: AppColors.gold.withOpacity(0.75),
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _FooterLink extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final bool accent;

  const _FooterLink({
    required this.label,
    required this.onTap,
    this.icon,
    this.accent = false,
  });

  @override
  State<_FooterLink> createState() => _FooterLinkState();
}

class _FooterLinkState extends State<_FooterLink> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final baseColor = widget.accent
        ? AppColors.gold
        : Colors.white.withOpacity(_hovered ? 1.0 : 0.7);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, size: 14, color: baseColor),
                const SizedBox(width: 7),
              ],
              Flexible(
                child: Text(
                  widget.label,
                  style: TextStyle(
                    fontFamily: 'Hero',
                    color: _hovered ? AppColors.gold : baseColor,
                    fontSize: 13,
                    fontWeight: widget.accent ? FontWeight.w700 : FontWeight.w400,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
