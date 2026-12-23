import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../main.dart';
import '../widgets/site_footer.dart';

class _VlogEpisode {
  final String number;
  final String category;
  final String title;
  final String summary;
  final String duration;
  final String? youtubeUrl; // Populate with live YouTube video URL when published

  const _VlogEpisode({
    required this.number,
    required this.category,
    required this.title,
    required this.summary,
    required this.duration,
    this.youtubeUrl,
  });
}

/// Dedicated Kuberg Analytics (YouTube Vlog & Retail Jeweller Coaching) page.
class KubergAnalyticsPage extends StatefulWidget {
  const KubergAnalyticsPage({super.key});

  /// Update this constant once your YouTube channel URL is finalized.
  static const String youtubeChannelUrl = 'https://www.youtube.com/@kubergoldanalytics';

  @override
  State<KubergAnalyticsPage> createState() => _KubergAnalyticsPageState();
}

class _KubergAnalyticsPageState extends State<KubergAnalyticsPage> {
  String _selectedCategory = 'All';

  static const _categories = [
    'All',
    'Legal & GST',
    'Profit & Margin',
    'Shop Systems',
  ];

  static const List<_VlogEpisode> _episodes = [
    _VlogEpisode(
      number: 'EP 01',
      category: 'Shop Systems',
      title: 'Corporate Chains vs. Local Jewellers: 5 Systems Every Small Shop Needs',
      summary:
          'How independent jewellers can deliver corporate-grade billing, transparency, and stock discipline without heavy overhead.',
      duration: '08:30',
    ),
    _VlogEpisode(
      number: 'EP 02',
      category: 'Profit & Margin',
      title: 'Melt Report vs. Buying Cost vs. Hishob: Stop Silent Gold Margin Leaks',
      summary:
          'Practical breakdown of how small shops miscalculate real gold profit in grams and how to track true net margin daily.',
      duration: '07:15',
    ),
    _VlogEpisode(
      number: 'EP 03',
      category: 'Legal & GST',
      title: 'Keeping GST Stock & Estimation Stock 100% Separate for Clean CA Audits',
      summary:
          'Step-by-step Karat-wise GST stock register method — Opening, Purchases, Sales & Remaining balance with zero confusion.',
      duration: '09:40',
    ),
    _VlogEpisode(
      number: 'EP 04',
      category: 'Shop Systems',
      title: 'Collect Pending Gold & Cash Faster Without Spoiling Party Relations',
      summary:
          'Using structured Payment Challans, Date-Range Account Statements, and polite WhatsApp reminders to improve cash flow.',
      duration: '06:50',
    ),
    _VlogEpisode(
      number: 'EP 05',
      category: 'Profit & Margin',
      title: 'Wastage / Hishob % vs. 10%–15% Making Charge: Customer Clarity Guide',
      summary:
          'When to quote Wastage/Hishob vs. transparent percentage making so customers trust your pricing over big showrooms.',
      duration: '07:45',
    ),
    _VlogEpisode(
      number: 'EP 06',
      category: 'Legal & GST',
      title: 'Borrowed / Approval Stock Accounting: Returns, Partial Sales & Payback',
      summary:
          'Never lose track of vendor approval stock — clean rules for returns, partial sales, and metal payback reconciliation.',
      duration: '08:10',
    ),
  ];

  Future<void> _openUrl(String url) async {
    await launchUrl(Uri.parse(url), webOnlyWindowName: '_blank');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final width = MediaQuery.of(context).size.width;
    final isMobile = width < 700;

    final filtered = _selectedCategory == 'All'
        ? _episodes
        : _episodes.where((e) => e.category == _selectedCategory).toList();

    return ValueListenableBuilder<bool>(
      valueListenable: isHindiNotifier,
      builder: (context, isHindi, _) {
        return SingleChildScrollView(
          child: Column(
            children: [
              // 1. Hero Section
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  vertical: isMobile ? 56 : 84,
                  horizontal: 24,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      isDark ? AppColors.obsidian : AppColors.ivory,
                      isDark ? AppColors.charcoal : Colors.white,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                  border: Border(
                    bottom: BorderSide(color: AppColors.gold.withOpacity(0.2)),
                  ),
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 920),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF0000).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(0xFFFF0000).withOpacity(0.35),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.insights_rounded,
                                size: 16,
                                color: Color(0xFFE53935),
                              ),
                              const SizedBox(width: 7),
                              Text(
                                isHindi
                                    ? 'कुबेर गोल्ड एनालिटिक्स • यूट्यूब व्लॉग'
                                    : 'KUBER GOLD ANALYTICS • YOUTUBE VLOG',
                                style: const TextStyle(
                                  fontFamily: 'Hero',
                                  color: Color(0xFFE53935),
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.8,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          isHindi
                              ? 'स्मॉल ज्वेलर्स गाइड\nबड़े ब्रांड्स से मुकाबला करने के लिए'
                              : 'SMALL JEWELLERS GUIDE TO\nCOMPETE WITH MARKET GIANTS',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Hero',
                            color: isDark ? AppColors.ivory : const Color(0xFF1A1A1A),
                            fontSize: isMobile ? 26 : 38,
                            fontWeight: FontWeight.w700,
                            height: 1.18,
                            letterSpacing: 0.6,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          isHindi
                              ? 'अपनी दुकान को कानूनी रूप से व्यवस्थित करें — GST स्टॉक, पारदर्शी हिसाब, पार्टी लेजर और आधुनिक सिस्टम सीखें।'
                              : 'Practical Hindi & Hinglish vlogs to organize your jewellery shop legally — GST compliance, transparent stock discipline, party accounts, and modern retail systems.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Hero',
                            color: isDark ? AppColors.textMuted : Colors.black.withOpacity(0.65),
                            fontSize: 15,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 28),
                        Wrap(
                          spacing: 14,
                          runSpacing: 12,
                          alignment: WrapAlignment.center,
                          children: [
                            FilledButton.icon(
                              style: FilledButton.styleFrom(
                                backgroundColor: const Color(0xFFE53935),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: () =>
                                  _openUrl(KubergAnalyticsPage.youtubeChannelUrl),
                              icon: const Icon(Icons.play_arrow_rounded, size: 22),
                              label: Text(
                                isHindi ? 'यूट्यूब चैनल देखें' : 'WATCH ON YOUTUBE',
                                style: const TextStyle(
                                  fontFamily: 'Hero',
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.2,
                                ),
                              ),
                            ),
                            OutlinedButton.icon(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.gold,
                                side: const BorderSide(color: AppColors.gold),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 22,
                                  vertical: 16,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: () => _openUrl(
                                'https://wa.me/917588380084?text=Hello%20Kuber%20Gold%20Analytics%2C%20I%20would%20like%20to%20suggest%20a%20video%20topic.',
                              ),
                              icon: const Icon(Icons.chat_outlined, size: 18),
                              label: Text(
                                isHindi ? 'विषय सुझाएं' : 'SUGGEST A TOPIC',
                                style: const TextStyle(
                                  fontFamily: 'Hero',
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.1,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // 2. Filter Bar + Episodes Grid
              Container(
                width: double.infinity,
                color: isDark ? AppColors.charcoal : Colors.white,
                padding: EdgeInsets.symmetric(
                  vertical: isMobile ? 36 : 56,
                  horizontal: 24,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1120),
                    child: Column(
                      children: [
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          alignment: WrapAlignment.center,
                          children: _categories.map((cat) {
                            final selected = _selectedCategory == cat;
                            return ChoiceChip(
                              label: Text(
                                cat,
                                style: TextStyle(
                                  fontFamily: 'Hero',
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12.5,
                                  color: selected
                                      ? Colors.black
                                      : (isDark ? AppColors.ivory : Colors.black87),
                                ),
                              ),
                              selected: selected,
                              selectedColor: AppColors.gold,
                              backgroundColor: isDark
                                  ? AppColors.darkCard
                                  : AppColors.ivory.withOpacity(0.75),
                              side: BorderSide(
                                color: selected
                                    ? AppColors.gold
                                    : AppColors.gold.withOpacity(0.25),
                              ),
                              onSelected: (_) =>
                                  setState(() => _selectedCategory = cat),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 36),
                        Wrap(
                          spacing: 24,
                          runSpacing: 24,
                          alignment: WrapAlignment.center,
                          children: filtered.map((ep) {
                            return _EpisodeCard(
                              episode: ep,
                              isDark: isDark,
                              onTap: () => _openUrl(
                                ep.youtubeUrl ?? KubergAnalyticsPage.youtubeChannelUrl,
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SiteFooter(),
            ],
          ),
        );
      },
    );
  }
}

class _EpisodeCard extends StatefulWidget {
  final _VlogEpisode episode;
  final bool isDark;
  final VoidCallback onTap;

  const _EpisodeCard({
    required this.episode,
    required this.isDark,
    required this.onTap,
  });

  @override
  State<_EpisodeCard> createState() => _EpisodeCardState();
}

class _EpisodeCardState extends State<_EpisodeCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final ep = widget.episode;
    final isLive = ep.youtubeUrl != null && ep.youtubeUrl!.isNotEmpty;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 340,
          decoration: BoxDecoration(
            color: widget.isDark ? AppColors.darkCard : const Color(0xFFFAF8F4),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _hovered
                  ? AppColors.gold
                  : AppColors.gold.withOpacity(widget.isDark ? 0.18 : 0.28),
              width: _hovered ? 1.4 : 1.0,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Thumbnail Header
              Container(
                height: 160,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(13)),
                  gradient: LinearGradient(
                    colors: [
                      const Color(0xFF141414),
                      const Color(0xFF231D12),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Stack(
                  children: [
                    Center(
                      child: Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE53935).withOpacity(_hovered ? 1.0 : 0.9),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.4),
                              blurRadius: 12,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                    ),
                    Positioned(
                      left: 12,
                      top: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.gold,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          ep.number,
                          style: const TextStyle(
                            fontFamily: 'Hero',
                            color: Colors.black,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 12,
                      bottom: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.75),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          isLive ? ep.duration : 'UPCOMING • ${ep.duration}',
                          style: const TextStyle(
                            fontFamily: 'Hero',
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      ep.category.toUpperCase(),
                      style: const TextStyle(
                        fontFamily: 'Hero',
                        color: AppColors.gold,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.4,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      ep.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Hero',
                        color: widget.isDark ? AppColors.ivory : Colors.black87,
                        fontSize: 15.5,
                        fontWeight: FontWeight.w800,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      ep.summary,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontFamily: 'Hero',
                        color: widget.isDark
                            ? AppColors.textMuted
                            : Colors.black.withOpacity(0.65),
                        fontSize: 12.5,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Icon(
                          Icons.ondemand_video_rounded,
                          size: 15,
                          color: isLive ? const Color(0xFFE53935) : AppColors.gold,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          isLive ? 'Watch Episode' : 'View Channel',
                          style: TextStyle(
                            fontFamily: 'Hero',
                            color: isLive ? const Color(0xFFE53935) : AppColors.goldDark,
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
