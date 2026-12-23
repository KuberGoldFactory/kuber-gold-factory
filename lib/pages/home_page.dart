import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../main.dart';
import '../widgets/particle_wave_background.dart';
import '../widgets/site_footer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildHero(context),
          _buildEcosystem(context),
          const _VlogSpotlightSection(),
          const SiteFooter(),
        ],
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final screenW = MediaQuery.of(context).size.width;
    final isMobile = screenW < 640;

    return Container(
      constraints: BoxConstraints(
        minHeight: isMobile ? 460 : MediaQuery.of(context).size.height * 0.78,
      ),
      width: double.infinity,
      color: isDark ? AppColors.obsidian : AppColors.ivory,
      child: ParticleWaveBackground(
        child: Center(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 32,
              vertical: isMobile ? 56 : 72,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'THE KUBER ECOSYSTEM',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Hero',
                    color: AppColors.gold.withOpacity(0.88),
                    fontSize: isMobile ? 12 : 14,
                    fontWeight: FontWeight.w700,
                    letterSpacing: isMobile ? 4 : 8,
                  ),
                ),
                SizedBox(height: isMobile ? 18 : 24),
                Text(
                  'MANUFACTURING EXCELLENCE\nMEETS DIGITAL INNOVATION',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Hero',
                    color: isDark ? AppColors.ivory : Colors.black87,
                    fontSize: isMobile ? 26 : 48,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                    height: 1.15,
                  ),
                ),
                SizedBox(height: isMobile ? 22 : 32),
                Container(
                  width: 60,
                  height: 3,
                  decoration: BoxDecoration(
                    color: AppColors.gold,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                SizedBox(height: isMobile ? 22 : 32),
                Text(
                  'FROM FACTORY PRECISION TO DOORSTEP SERVICES',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Hero',
                    color: isDark ? AppColors.textMuted : Colors.black.withOpacity(0.6),
                    fontSize: isMobile ? 11.5 : 13,
                    fontWeight: FontWeight.w500,
                    letterSpacing: isMobile ? 2 : 4,
                    height: 1.5,
                  ),
                ),
                SizedBox(height: isMobile ? 32 : 48),
                OutlinedButton(
                  onPressed: () => context.go('/about'),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.gold),
                    padding: EdgeInsets.symmetric(
                      horizontal: isMobile ? 24 : 32,
                      vertical: isMobile ? 16 : 20,
                    ),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                  ),
                  child: const Text(
                    'DISCOVER THE VISION',
                    style: TextStyle(
                      fontFamily: 'Hero',
                      color: AppColors.gold,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEcosystem(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.of(context).size.width < 640;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 56 : 100,
        horizontal: isMobile ? 16 : 24,
      ),
      color: isDark ? AppColors.charcoal : AppColors.ivory,
      child: Column(
        children: [
          const Text(
            'CORE PILLARS',
            style: TextStyle(
              fontFamily: 'Hero',
              color: AppColors.gold,
              fontSize: 12,
              fontWeight: FontWeight.w900,
              letterSpacing: 4,
            ),
          ),
          SizedBox(height: isMobile ? 32 : 60),
          Wrap(
            spacing: isMobile ? 16 : 32,
            runSpacing: isMobile ? 16 : 32,
            alignment: WrapAlignment.center,
            children: [
              InkWell(
                onTap: () => context.go('/vision'),
                borderRadius: BorderRadius.circular(12),
                child: _EcosystemCard(
                  icon: Icons.factory_rounded,
                  isDark: isDark,
                  title: 'Kuber Factory',
                  desc:
                      'Managing high-precision manufacturing, quality checks, and industrial setups for the gold industry.',
                ),
              ),
              _EcosystemCard(
                icon: Icons.layers_rounded,
                isDark: isDark,
                title: 'GramBook App',
                desc:
                    'Digital tools for B2B accounting, secure supply chain management, and wealth services.',
              ),
              _EcosystemCard(
                icon: Icons.delivery_dining_rounded,
                isDark: isDark,
                title: 'Doorstep Services',
                desc:
                    'Secure, insured doorstep pickup and delivery for premium gold products and repair services.',
                onTap: () => context.go('/doorstep-services'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _VlogSpotlightSection extends StatelessWidget {
  const _VlogSpotlightSection();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isMobile = MediaQuery.of(context).size.width < 760;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: isMobile ? 44 : 76,
        horizontal: isMobile ? 16 : 24,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.obsidian : Colors.white,
        border: Border(
          top: BorderSide(color: AppColors.gold.withOpacity(0.18)),
        ),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1020),
          child: Container(
            padding: EdgeInsets.all(isMobile ? 20 : 40),
            decoration: BoxDecoration(
              color: isDark ? AppColors.darkCard : const Color(0xFFFAF8F4),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.gold.withOpacity(0.32)),
            ),
            child: Wrap(
              spacing: 32,
              runSpacing: 20,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 620),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.insights_rounded,
                            color: Color(0xFFE53935),
                            size: 18,
                          ),
                          SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              'KUBER GOLD ANALYTICS • YOUTUBE VLOG',
                              style: TextStyle(
                                fontFamily: 'Hero',
                                color: Color(0xFFE53935),
                                fontSize: 11.5,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.8,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'SMALL JEWELLERS GUIDE TO ORGANIZE LEGALLY & COMPETE WITH MARKET GIANTS',
                        style: TextStyle(
                          fontFamily: 'Hero',
                          color: isDark ? AppColors.ivory : Colors.black87,
                          fontSize: isMobile ? 19 : 25,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Practical episodes on GST compliance, transparent stock discipline, clean party accounts, and modern retail systems for independent jewellery shops.',
                        style: TextStyle(
                          fontFamily: 'Hero',
                          color: isDark
                              ? AppColors.textMuted
                              : Colors.black.withOpacity(0.68),
                          fontSize: 14,
                          height: 1.55,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: isMobile ? double.infinity : null,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.gold,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    onPressed: () => context.go('/kuberg-analytics'),
                    icon: const Icon(Icons.insights_rounded, size: 20),
                    label: const Text(
                      'EXPLORE VLOG',
                      style: TextStyle(
                        fontFamily: 'Hero',
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.4,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EcosystemCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  final bool isDark;
  final VoidCallback? onTap;

  const _EcosystemCard({
    required this.icon,
    required this.title,
    required this.desc,
    required this.isDark,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 640;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: isMobile ? double.infinity : 320,
        padding: EdgeInsets.all(isMobile ? 24 : 40),
        decoration: BoxDecoration(
          color: AppColors.gold.withOpacity(isDark ? 0.04 : 0.08),
          border: Border.all(color: AppColors.gold.withOpacity(isDark ? 0.15 : 0.2)),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.gold.withOpacity(0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.gold, size: 32),
            ),
            SizedBox(height: isMobile ? 20 : 32),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Hero',
                color: isDark ? AppColors.ivory : Colors.black87,
                fontSize: isMobile ? 20 : 22,
                fontWeight: FontWeight.w900,
              ),
            ),
            SizedBox(height: isMobile ? 12 : 20),
            Text(
              desc,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Hero',
                color: isDark ? AppColors.textMain : Colors.black.withOpacity(0.7),
                fontSize: 15,
                height: 1.6,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
