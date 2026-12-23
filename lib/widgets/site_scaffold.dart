import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../main.dart';

class SiteScaffold extends StatefulWidget {
  final Widget child;
  const SiteScaffold({super.key, required this.child});

  @override
  State<SiteScaffold> createState() => _SiteScaffoldState();
}

class _SiteScaffoldState extends State<SiteScaffold> with SingleTickerProviderStateMixin {
  bool _menuOpen = false;
  bool _hasOpenedDrawer = false;
  bool _hintVisible = true;
  late AnimationController _hintController;
  late Animation<double> _pulseScale;

  static const Map<String, Map<bool, String>> _translations = {
    'Home': {false: 'Home', true: 'होम'},
    'About': {false: 'About', true: 'हमारे बारे में'},
    'Gold Rates': {false: 'Gold Rates', true: 'सोने के भाव'},
    'Dealer Network': {false: 'Dealer Network', true: 'नेटवर्क'},
    'Kuber Gold Analytics': {false: 'Kuber Gold Analytics', true: 'कुबेर गोल्ड एनालिटिक्स'},
    'Contact': {false: 'Contact', true: 'संपर्क'},
    'Dashboard': {false: 'Dashboard', true: 'डैशबोर्ड'},
    'Services': {false: 'Services', true: 'सेवाएं'},
    'About Vision': {false: 'About Vision', true: 'विज़न'},
    'Contact Support': {false: 'Contact Support', true: 'सहायता'},
    'Search Ecosystem...': {false: 'Search Ecosystem...', true: 'खोजें...'},
    'Business Pillars': {false: 'Business Pillars', true: 'मुख्य आधार'},
    'Kuber Gold Factory': {false: 'Kuber Gold Factory', true: 'कुबेर गोल्ड फॅक्टरी'},
    'Explore ↑': {false: 'Explore ↑', true: 'एक्सप्लोर ↑'},
    'ANNOUNCEMENT: MILIGRAM APP IS ON TRIAL': {
      false: 'ANNOUNCEMENT: GRAMBOOK APP IS ON TRIAL',
      true: 'घोषणा: ग्रामबुक ऐप ट्रायल पर है'
    },
    'OFFICIAL LAUNCH': {false: 'OFFICIAL LAUNCH', true: 'आधिकारिक लॉन्च'},
    'AKSHAYA TRITIYA': {false: 'AKSHAYA TRITIYA', true: 'अक्षय तृतीया'},
    'CLOSE': {false: 'CLOSE', true: 'बंद करें'},
    'GET IT ON': {false: 'GET IT ON', true: 'प्राप्त करें'},
    'Google Play': {false: 'Google Play', true: 'गूगल प्ले'},
  };

  String _t(String key, bool isHindi) {
    return _translations[key]?[isHindi] ?? key;
  }

  @override
  void initState() {
    super.initState();
    _hintController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);
    _pulseScale = Tween<double>(begin: 1.0, end: 1.22).animate(
      CurvedAnimation(parent: _hintController, curve: Curves.easeInOut),
    );
    // Auto-dismiss hint after 5 seconds
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted && !_hasOpenedDrawer) {
        setState(() => _hintVisible = false);
        _hintController.stop();
      }
    });
  }

  @override
  void dispose() {
    _hintController.dispose();
    super.dispose();
  }

  void _openAnnouncement() {
    showGeneralDialog<void>(
      context: context,
      barrierLabel: 'Announcement',
      barrierDismissible: true,
      barrierColor: Colors.black.withOpacity(0.78),
      transitionDuration: const Duration(milliseconds: 280),
      pageBuilder: (context, animation, secondaryAnimation) {
        return const MiligramLaunchDialog();
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
        return FadeTransition(
          opacity: curved,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.04),
              end: Offset.zero,
            ).animate(curved),
            child: child,
          ),
        );
      },
    );
  }


  static const _navItems = [
    ('Home', '/', Icons.dashboard_rounded),
    ('About', '/about', Icons.info_rounded),
    ('Gold Rates', '/gold-rates', Icons.trending_up_rounded),
    ('Dealer Network', '/dealer-network', Icons.hub_rounded),
    ('Kuber Gold Analytics', '/kuberg-analytics', Icons.insights_rounded),
    ('Contact', '/contact', Icons.contact_support_rounded),
  ];
  @override
  Widget build(BuildContext context) {
    final loc = GoRouterState.of(context).uri.toString();
    final isMobile = MediaQuery.of(context).size.width < 1100;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ValueListenableBuilder<bool>(
      valueListenable: isHindiNotifier,
      builder: (context, isHindi, _) {
        return Scaffold(
          backgroundColor: isDark ? AppColors.obsidian : AppColors.ivory,
          drawer: isMobile ? _buildMobileDrawer(context, loc, isHindi) : null,
          body: Row(
            children: [
              if (!isMobile) _buildSidebar(context, loc, isDark, isHindi),
              Expanded(
                child: Stack(
                  children: [
                    Column(
                      children: [
                        if (isMobile) 
                          _buildMobileHeader(context, loc, isDark, isHindi) 
                        else 
                          _buildDesktopHeader(context, loc, isDark, isHindi),
                        Expanded(
                          child: ClipRRect(
                            borderRadius: isMobile ? BorderRadius.zero : const BorderRadius.only(topLeft: Radius.circular(24)),
                            child: Container(
                              color: isDark ? AppColors.charcoal : Colors.white,
                              child: widget.child,
                            ),
                          ),
                        ),
                      ],
                    ),
                    _buildFloatingWhatsApp(context),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSidebar(BuildContext context, String loc, bool isDark, bool isHindi) {
    return Container(
      width: 280,
      decoration: BoxDecoration(
        color: isDark ? AppColors.obsidian : AppColors.ivory,
        border: Border(
          right: BorderSide(color: AppColors.gold.withOpacity(0.15)),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 48),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: _buildKubergLogo(context, isDark, scale: 1.15),
          ),
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.search_rounded, color: AppColors.gold.withOpacity(0.5), size: 20),
                  const SizedBox(width: 12),
                  Text(
                    _t('Search Ecosystem...', isHindi),
                    style: const TextStyle(
                      fontFamily: 'Hero',
                      color: AppColors.textMuted,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 32),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: [
                _SidebarItem(
                  icon: Icons.dashboard_rounded,
                  label: _t('Dashboard', isHindi),
                  route: '/',
                  active: loc == '/',
                ),
                _SidebarServicesItem(
                  active: loc.startsWith('/services'),
                  isHindi: isHindi,
                ),
                _SidebarItem(
                  icon: Icons.info_rounded,
                  label: _t('About Vision', isHindi),
                  route: '/about',
                  active: loc == '/about',
                ),
                _SidebarItem(
                  icon: Icons.trending_up_rounded,
                  label: _t('Gold Rates', isHindi),
                  route: '/gold-rates',
                  active: loc == '/gold-rates',
                ),
                _SidebarItem(
                  icon: Icons.hub_rounded,
                  label: _t('Dealer Network', isHindi),
                  route: '/dealer-network',
                  active: loc == '/dealer-network',
                ),
                _SidebarItem(
                  icon: Icons.insights_rounded,
                  customIcon: _AnalyticsIcon(
                    size: 20,
                    color: loc == '/kuberg-analytics'
                        ? AppColors.gold
                        : (isDark ? AppColors.textMain : Colors.black87),
                  ),
                  label: _t('Kuber Gold Analytics', isHindi),
                  route: '/kuberg-analytics',
                  active: loc == '/kuberg-analytics',
                ),
                _SidebarItem(
                  icon: Icons.contact_support_rounded,
                  label: _t('Contact Support', isHindi),
                  route: '/contact',
                  active: loc == '/contact',
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    isHindiNotifier.value = !isHindi;
                  },
                  icon: Text(
                    isHindi ? 'EN' : 'हिं',
                    style: const TextStyle(
                      color: AppColors.gold,
                      fontWeight: FontWeight.w900,
                      fontSize: 14,
                    ),
                  ),
                  tooltip: 'Switch Language',
                ),
                const SizedBox(width: 20),
                IconButton(
                  onPressed: () {
                    themeModeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
                  },
                  icon: Icon(
                    isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                    color: AppColors.gold,
                    size: 20,
                  ),
                  tooltip: 'Toggle Theme',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildMobileHeader(BuildContext context, String loc, bool isDark, bool isHindi) {
    final isHome = loc == '/';
    final rawTitle = _navItems.firstWhere((item) => item.$2 == loc, orElse: () => _navItems.first).$1;
    final localizedTitle = _t(rawTitle, isHindi);

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.obsidian : Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.gold.withOpacity(0.2))),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () => context.go('/'),
                    child: _buildKubergLogo(context, isDark, scale: 0.66),
                  ),
                  Builder(
                    builder: (context) => Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.all(6),
                          constraints: const BoxConstraints(),
                          onPressed: () {
                            isHindiNotifier.value = !isHindi;
                          },
                          icon: Text(
                            isHindi ? 'EN' : 'हिं',
                            style: const TextStyle(
                              color: AppColors.gold,
                              fontWeight: FontWeight.w900,
                              fontSize: 13,
                            ),
                          ),
                          tooltip: 'Language',
                        ),
                        const SizedBox(width: 6),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.all(6),
                          constraints: const BoxConstraints(),
                          onPressed: () {
                            themeModeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
                          },
                          icon: Icon(
                            isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                            color: AppColors.gold,
                            size: 20,
                          ),
                          tooltip: 'Theme',
                        ),
                        const SizedBox(width: 6),
                        IconButton(
                          visualDensity: VisualDensity.compact,
                          padding: const EdgeInsets.all(6),
                          constraints: const BoxConstraints(),
                          icon: const Icon(Icons.menu_rounded, color: AppColors.gold, size: 24),
                          onPressed: () {
                            if (!_hasOpenedDrawer) {
                              setState(() {
                                _hasOpenedDrawer = true;
                                _hintVisible = false;
                              });
                              _hintController.stop();
                            }
                            Scaffold.of(context).openDrawer();
                          },
                          tooltip: 'Menu',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (!isHome)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.gold.withOpacity(isDark ? 0.08 : 0.07),
                  border: Border(
                    top: BorderSide(color: AppColors.gold.withOpacity(0.15)),
                  ),
                ),
                child: Text(
                  localizedTitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'Hero',
                    color: AppColors.gold,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.4,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopHeader(BuildContext context, String loc, bool isDark, bool isHindi) {
    final isHome = loc == '/';
    final rawTitle = _navItems.firstWhere((item) => item.$2 == loc, orElse: () => _navItems.first).$1;
    final localizedTitle = _t(rawTitle, isHindi);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
      color: isDark ? AppColors.obsidian : AppColors.ivory,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(
            isHome ? '{ ${_t('Kuber Gold Factory', isHindi)} }' : '{ $localizedTitle }',
            style: isHome
                ? GoogleFonts.notoSansDevanagari(
                    color: AppColors.gold,
                    fontSize: 32,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1,
                  )
                : const TextStyle(
                    fontFamily: 'Hero',
                    color: AppColors.gold,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileDrawer(BuildContext context, String loc, bool isHindi) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Drawer(
      backgroundColor: isDark ? AppColors.obsidian : AppColors.ivory,
      child: Column(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.gold.withOpacity(0.2))),
            ),
            child: Center(child: _buildKubergLogo(context, true, scale: 1.3)),
          ),
          Expanded(
            child: ListView(
              children: [
                ..._navItems.map((item) => ListTile(
                  leading: item.$2 == '/kuberg-analytics'
                      ? _AnalyticsIcon(
                          size: 20,
                          color: loc == item.$2
                              ? AppColors.gold
                              : (isDark ? AppColors.ivory.withOpacity(0.75) : Colors.black54),
                        )
                      : Icon(
                          item.$3,
                          color: loc == item.$2
                              ? AppColors.gold
                              : (isDark ? AppColors.ivory.withOpacity(0.75) : Colors.black54),
                          size: 20,
                        ),
                  title: Text(_t(item.$1, isHindi), style: TextStyle(color: isDark ? AppColors.ivory : Colors.black, fontFamily: 'Hero')),
                  selected: loc == item.$2,
                  selectedTileColor: AppColors.gold.withOpacity(0.1),
                  onTap: () {
                    Navigator.pop(context);
                    context.go(item.$2);
                  },
                )),
                ListTile(
                  leading: Icon(
                    Icons.layers_rounded,
                    color: loc == '/services'
                        ? AppColors.gold
                        : (isDark ? AppColors.ivory.withOpacity(0.75) : Colors.black54),
                    size: 20,
                  ),
                  title: Text(_t('Services', isHindi), style: TextStyle(color: isDark ? AppColors.ivory : Colors.black, fontFamily: 'Hero')),
                  onTap: () {
                    Navigator.pop(context);
                    context.go('/services');
                  },
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildKubergLogo(BuildContext context, bool isDark, {double scale = 1.0}) =>
      _KubergLogo(scale: scale);

  Widget _buildMiligramLogo(bool isDark, {double fontSize = 14}) =>
      _MiligramLogo(isDark: isDark, fontSize: fontSize);
}

class _KubergLogo extends StatelessWidget {
  final double scale;
  const _KubergLogo({this.scale = 1.0});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final baseFontSize = 36.0 * scale;
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          '। पदं हि सर्वत्र गुणैनिर्धीयते ।',
          textAlign: TextAlign.center,
          style: GoogleFonts.notoSerifDevanagari(
            color: isDark ? AppColors.gold.withOpacity(0.9) : AppColors.goldDark,
            fontSize: baseFontSize * 0.27,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.4,
          ),
        ),
        SizedBox(height: 2 * scale),
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(
              'Kuber',
              style: TextStyle(
                fontFamily: 'Hero',
                color: isDark ? AppColors.ivory : const Color(0xFF222222),
                fontSize: baseFontSize * 0.92,
                fontWeight: FontWeight.w400,
                letterSpacing: -0.4,
              ),
            ),
            Text(
              'g',
              style: TextStyle(
                fontFamily: 'Hero',
                color: const Color(0xFFF5B800),
                fontSize: baseFontSize * 1.04,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        Transform.translate(
          offset: Offset(0, -3 * scale),
          child: Text(
            'Factory',
            style: GoogleFonts.ebGaramond(
              color: isDark ? AppColors.ivory.withOpacity(0.92) : const Color(0xFF222222),
              fontSize: baseFontSize * 0.42,
              fontWeight: FontWeight.w400,
              letterSpacing: 7.5 * scale,
            ),
          ),
        ),
      ],
    );
  }
}

class _MiligramLogo extends StatelessWidget {
  final bool isDark;
  final double fontSize;
  const _MiligramLogo({required this.isDark, this.fontSize = 14});

  @override
  Widget build(BuildContext context) {
    final textColor = isDark ? Colors.white : Colors.black87;
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Gram',
          style: TextStyle(
            fontFamily: 'Hero',
            color: AppColors.gold,
            fontSize: fontSize * 1.15,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.4,
          ),
        ),
        Text(
          'Book',
          style: TextStyle(
            fontFamily: 'Hero',
            color: textColor,
            fontSize: fontSize * 1.05,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.4,
          ),
        ),
      ],
    );
  }
}


  Widget _buildFloatingWhatsApp(BuildContext context) {
    return Positioned(
      right: 20,
      bottom: 96,
      child: Tooltip(
        message: 'Chat with us on WhatsApp',
        child: GestureDetector(
          onTap: () => launchUrl(
            Uri.parse('https://wa.me/917588380084?text=Hello%20Kuber%20Gold%20Factory%2C%20I%20would%20like%20to%20inquire%20about%20your%20services.'),
            mode: LaunchMode.externalApplication,
          ),
          child: Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: const Color(0xFF25D366),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF25D366).withOpacity(0.35),
                  blurRadius: 14,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: const Icon(Icons.support_agent_rounded, color: Colors.white, size: 26),
          ),
        ),
      ),
    );
  }


class _PlayStoreButton extends StatelessWidget {
  const _PlayStoreButton();
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        launchUrl(
          Uri.parse('https://kubergoldfactory.com/miligram/'),
          mode: LaunchMode.externalApplication,
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppColors.gold.withOpacity(0.5)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.network(
              'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7a/Google_Play_2022_icon.svg/512px-Google_Play_2022_icon.svg.png',
              width: 20,
              height: 20,
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'GET IT ON',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Google Play',
                  style: TextStyle(
                    fontFamily: 'Hero',
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _AnnouncementButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool isHindi;

  const _AnnouncementButton({required this.onPressed, this.isHindi = false});

  @override
  Widget build(BuildContext context) {
    const translations = {
      'GET IT ON': {false: 'GET IT ON', true: 'प्राप्त करें'},
      'Google Play': {false: 'Google Play', true: 'गूगल प्ले'},
    };

    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(4),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: AppColors.gold.withOpacity(0.5)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.network(
              'https://upload.wikimedia.org/wikipedia/commons/thumb/7/7a/Google_Play_2022_icon.svg/512px-Google_Play_2022_icon.svg.png',
              width: 20,
              height: 20,
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  translations['GET IT ON']![isHindi]!,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 8,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  translations['Google Play']![isHindi]!,
                  style: const TextStyle(
                    fontFamily: 'Hero',
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class MiligramLaunchDialog extends StatefulWidget {
  const MiligramLaunchDialog({super.key});

  @override
  State<MiligramLaunchDialog> createState() => _MiligramLaunchDialogState();
}

class _MiligramLaunchDialogState extends State<MiligramLaunchDialog> {
  late Timer _timer;
  late Duration _timeLeft;
  final DateTime _launchDate = DateTime(2026, 4, 19);

  @override
  void initState() {
    super.initState();
    _calculateTimeLeft();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          _calculateTimeLeft();
        });
      }
    });
  }

  void _calculateTimeLeft() {
    final now = DateTime.now();
    _timeLeft = _launchDate.difference(now);
    if (_timeLeft.isNegative) {
      _timeLeft = Duration.zero;
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return ValueListenableBuilder<bool>(
      valueListenable: isHindiNotifier,
      builder: (context, isHindi, _) {
        final translations = {
          'ANNOUNCEMENT: MILIGRAM APP IS ON TRIAL': {
            false: 'ANNOUNCEMENT: GRAMBOOK APP IS ON TRIAL',
            true: 'घोषणा: ग्रामबुक ऐप ट्रायल पर है'
          },
          'OFFICIAL LAUNCH': {false: 'OFFICIAL LAUNCH', true: 'आधिकारिक लॉन्च'},
          'AKSHAYA TRITIYA': {false: 'AKSHAYA TRITIYA', true: 'अक्षय तृतीया'},
          'APRIL 19, 2026': {false: 'APRIL 19, 2026', true: '१९ अप्रैल २०२६'},
          'Miligram opens in full on Akshaya Tritiya.': {
            false: 'GramBook opens in full on Akshaya Tritiya.',
            true: 'ग्रामबुक अक्षय तृतीया पर पूरी तरह से खुलेगा।'
          },
          'DAYS': {false: 'DAYS', true: 'दिन'},
          'HOURS': {false: 'HOURS', true: 'घंटे'},
          'MINS': {false: 'MINS', true: 'मिनट'},
          'SECS': {false: 'SECS', true: 'सेकंड'},
          'CLOSE': {false: 'CLOSE', true: 'बंद करें'},
        };

        return Material(
          color: isDark ? const Color(0xFF020202) : const Color(0xFFFDF8F0),
          child: SizedBox.expand(
            child: Stack(
              children: [
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: const Alignment(0, -0.45),
                        radius: 1.05,
                        colors: [
                          AppColors.gold.withOpacity(0.18),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                Column(
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.gold,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.gold.withOpacity(0.3),
                            blurRadius: 30,
                            spreadRadius: 2,
                          )
                        ],
                      ),
                      child: SafeArea(
                        bottom: false,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Text(
                            translations['ANNOUNCEMENT: MILIGRAM APP IS ON TRIAL']![isHindi]!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.black,
                              fontFamily: 'Hero',
                              fontWeight: FontWeight.w900,
                              fontSize: 10,
                              letterSpacing: 3,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: SafeArea(
                        top: false,
                        child: Stack(
                          children: [
                            Positioned(
                              top: 24,
                              right: 24,
                              child: GestureDetector(
                                onTap: () => Navigator.pop(context),
                                child: Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.03),
                                    border: Border.all(color: AppColors.gold.withOpacity(0.2)),
                                  ),
                                  child: Icon(
                                    Icons.close_rounded,
                                    color: isDark ? AppColors.gold : Colors.black87,
                                    size: 18,
                                  ),
                                ),
                              ),
                            ),
                            Center(
                              child: SingleChildScrollView(
                                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    _MiligramLogo(isDark: isDark),
                                    const SizedBox(height: 60),
                                    Text(
                                      translations['OFFICIAL LAUNCH']![isHindi]!,
                                      style: const TextStyle(
                                        fontFamily: 'Hero',
                                        color: AppColors.gold,
                                        fontWeight: FontWeight.w900,
                                        fontSize: 14,
                                        letterSpacing: 8,
                                      ),
                                    ),
                                    const SizedBox(height: 32),
                                    
                                    ShaderMask(
                                      shaderCallback: (bounds) => const LinearGradient(
                                        colors: [AppColors.gold, Color(0xFFFFE082), AppColors.gold],
                                      ).createShader(bounds),
                                      child: Text(
                                        translations['AKSHAYA TRITIYA']![isHindi]!,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontFamily: 'Hero',
                                          color: Colors.white,
                                          fontWeight: FontWeight.w900,
                                          fontSize: 64,
                                          height: 1.0,
                                          letterSpacing: -2,
                                          shadows: [
                                            Shadow(
                                              color: AppColors.gold.withOpacity(0.4),
                                              blurRadius: 40,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 20),
                                    Text(
                                      translations['APRIL 19, 2026']![isHindi]!,
                                      style: TextStyle(
                                        fontFamily: 'Hero',
                                        color: isDark ? Colors.white70 : Colors.black87,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 28,
                                        letterSpacing: 2,
                                      ),
                                    ),
                                    
                                    const SizedBox(height: 24),
                                    Container(
                                      width: 60,
                                      height: 1.5,
                                      color: AppColors.gold,
                                    ),
                                    const SizedBox(height: 24),
                                    
                                    Text(
                                      translations['Miligram opens in full on Akshaya Tritiya.']![isHindi]!,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: isDark ? Colors.white54 : Colors.black54,
                                        fontSize: 16,
                                        height: 1.6,
                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                    const SizedBox(height: 72),
                                    
                                    // Luxury Countdown Enclosure
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(32),
                                        color: isDark ? Colors.white.withOpacity(0.04) : Colors.black.withOpacity(0.04),
                                        border: Border.all(color: AppColors.gold.withOpacity(0.15)),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(0.05),
                                            blurRadius: 50,
                                          )
                                        ],
                                      ),
                                      child: Wrap(
                                        alignment: WrapAlignment.center,
                                        spacing: 40,
                                        runSpacing: 24,
                                        children: [
                                          _CountdownUnit(value: _timeLeft.inDays, label: translations['DAYS']![isHindi]!),
                                          _CountdownUnit(value: _timeLeft.inHours % 24, label: translations['HOURS']![isHindi]!),
                                          _CountdownUnit(value: _timeLeft.inMinutes % 60, label: translations['MINS']![isHindi]!),
                                          _CountdownUnit(value: _timeLeft.inSeconds % 60, label: translations['SECS']![isHindi]!),
                                        ],
                                      ),
                                    ),

                                    const SizedBox(height: 80),
                                    _AnnouncementButton(
                                      onPressed: () => Navigator.pop(context),
                                      isHindi: isHindi,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _PlayStoreMark extends StatelessWidget {
  final double size;

  const _PlayStoreMark({required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _PlayStoreMarkPainter(),
      ),
    );
  }
}

class _PlayStoreMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final left = Offset(size.width * 0.12, size.height * 0.1);
    final right = Offset(size.width * 0.86, size.height * 0.5);
    final bottom = Offset(size.width * 0.12, size.height * 0.9);
    final midTop = Offset(size.width * 0.42, size.height * 0.34);
    final midBottom = Offset(size.width * 0.42, size.height * 0.66);

    final green = Paint()..color = const Color(0xFF34A853);
    final blue = Paint()..color = const Color(0xFF4285F4);
    final yellow = Paint()..color = const Color(0xFFFBBC05);
    final red = Paint()..color = const Color(0xFFEA4335);

    canvas.drawPath(
      Path()
        ..moveTo(left.dx, left.dy)
        ..lineTo(midTop.dx, midTop.dy)
        ..lineTo(midBottom.dx, midBottom.dy)
        ..lineTo(bottom.dx, bottom.dy)
        ..close(),
      green,
    );

    canvas.drawPath(
      Path()
        ..moveTo(left.dx, left.dy)
        ..lineTo(midTop.dx, midTop.dy)
        ..lineTo(right.dx, right.dy)
        ..close(),
      blue,
    );

    canvas.drawPath(
      Path()
        ..moveTo(left.dx, bottom.dy)
        ..lineTo(midBottom.dx, midBottom.dy)
        ..lineTo(right.dx, right.dy)
        ..close(),
      yellow,
    );

    canvas.drawPath(
      Path()
        ..moveTo(midTop.dx, midTop.dy)
        ..lineTo(midBottom.dx, midBottom.dy)
        ..lineTo(right.dx, right.dy)
        ..close(),
      red,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _CountdownUnit extends StatelessWidget {
  final int value;
  final String label;

  const _CountdownUnit({required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Column(
      children: [
        Text(
          value.toString().padLeft(2, '0'),
          style: const TextStyle(
            fontFamily: 'Hero',
            color: AppColors.gold,
            fontSize: 40,
            fontWeight: FontWeight.w900,
          ),
        ),
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Hero',
            color: isDark ? Colors.white38 : Colors.black38,
            fontSize: 10,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }
}

class _AnalyticsIcon extends StatelessWidget {
  final double size;
  final Color color;

  const _AnalyticsIcon({this.size = 20, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _AnalyticsIconPainter(color: color)),
    );
  }
}

class _AnalyticsIconPainter extends CustomPainter {
  final Color color;

  const _AnalyticsIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final barPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // 3 rising analytics bars
    final r = Radius.circular(w * 0.07);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.12, h * 0.62, w * 0.16, h * 0.28), r),
      barPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.42, h * 0.44, w * 0.16, h * 0.46), r),
      barPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(Rect.fromLTWH(w * 0.72, h * 0.26, w * 0.16, h * 0.64), r),
      barPaint,
    );

    // Rising gold trend line with spark dot
    final linePaint = Paint()
      ..color = AppColors.gold
      ..strokeWidth = w * 0.09
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final path = Path()
      ..moveTo(w * 0.16, h * 0.44)
      ..lineTo(w * 0.48, h * 0.26)
      ..lineTo(w * 0.84, h * 0.12);
    canvas.drawPath(path, linePaint);

    final dotPaint = Paint()..color = AppColors.gold;
    canvas.drawCircle(Offset(w * 0.84, h * 0.12), w * 0.08, dotPaint);
  }

  @override
  bool shouldRepaint(covariant _AnalyticsIconPainter old) => old.color != color;
}

class _SidebarItem extends StatefulWidget {
  final IconData icon;
  final Widget? customIcon;
  final String label;
  final String route;
  final bool active;

  const _SidebarItem({
    required this.icon,
    this.customIcon,
    required this.label,
    required this.route,
    required this.active,
  });

  @override
  State<_SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<_SidebarItem> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => context.go(widget.route),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(vertical: 2, horizontal: 4),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: widget.active 
                ? AppColors.gold.withOpacity(0.12) 
                : (_hovered ? (isDark ? Colors.white10 : Colors.black.withOpacity(0.04)) : Colors.transparent),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              widget.customIcon ??
                  Icon(
                    widget.icon,
                    color: widget.active ? AppColors.gold : (isDark ? AppColors.textMain : Colors.black87),
                    size: 20,
                  ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  widget.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Hero',
                    color: widget.active ? AppColors.gold : (isDark ? AppColors.textMain : Colors.black87),
                    fontSize: 14,
                    fontWeight: widget.active ? FontWeight.w900 : FontWeight.w500,
                    letterSpacing: 0.5,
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

class _SidebarServicesItem extends StatelessWidget {
  final bool active;
  final bool isHindi;
  const _SidebarServicesItem({required this.active, this.isHindi = false});

  @override
  Widget build(BuildContext context) {
    const translations = {
      'Business Pillars': {false: 'Business Pillars', true: 'मुख्य आधार'},
      'View Services': {false: 'View Services', true: 'सेवाएं देखें'},
    };

    return PopupMenuButton<String>(
      onSelected: (value) => context.go('/services'),
      tooltip: translations['View Services']![isHindi],
      offset: const Offset(260, 0),
      color: AppColors.charcoal,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.gold.withOpacity(0.2)),
      ),
      itemBuilder: (context) => [
        _buildPopupItem('1. Jewelry Deals'),
        _buildPopupItem('2. SIP (Upcoming)'),
        _buildPopupItem('3. Bullion (Upcoming)'),
        _buildPopupItem('4. Mortgage (Upcoming)'),
        _buildPopupItem('5. Refinery (Upcoming)'),
        _buildPopupItem('6. Jewelry Testing'),
        _buildPopupItem('7. Inventory Management'),
      ],
      child: _SidebarItem(
        icon: Icons.category_rounded,
        label: translations['Business Pillars']![isHindi]!,
        route: '/services',
        active: active,
      ),
    );
  }

  PopupMenuItem<String> _buildPopupItem(String label) {
    return PopupMenuItem<String>(
      value: label,
      child: Text(
        label,
        style: const TextStyle(fontFamily: 'Hero', fontSize: 13, color: AppColors.ivory),
      ),
    );
  }
}

class _PatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.gold.withOpacity(0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;

    const spacing = 40.0;
    for (double i = -size.width; i < size.width + size.height; i += spacing) {
      canvas.drawLine(
        Offset(i, 0),
        Offset(i + size.height, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
