import 'package:flutter/material.dart';

/// Premium subscription page.
///
/// Responsive layout:
///  * < 640 px  : single column (phones)
///  * 640–999   : two plan columns (large phones / small tablets)
///  * >= 1000   : three plan columns (tablets / desktop / web)
class Premium extends StatelessWidget {
  const Premium({super.key, this.onPlanSelected});

  /// Called when a plan CTA is tapped. Hook up your billing flow here.
  final ValueChanged<PremiumPlan>? onPlanSelected;

  static const _bg = Color(0xFF0F0F10);

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: _bg,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            backgroundColor: _bg,
            surfaceTintColor: Colors.transparent,
            elevation: 0,
            title: const Text(
              'Premium',
              style: TextStyle(fontWeight: .w700, fontSize: 18),
            ),
            centerTitle: false,
          ),
          SliverToBoxAdapter(
            child: _Constrained(child: const _Hero()),
          ),
          SliverToBoxAdapter(
            child: _Constrained(child: const _Benefits()),
          ),
          SliverToBoxAdapter(
            child: _Constrained(
              child: _PlansSection(
                plans: PremiumPlan.samples,
                onSelected: (plan) {
                  onPlanSelected?.call(plan);
                  ScaffoldMessenger.of(context)
                    ..hideCurrentSnackBar()
                    ..showSnackBar(
                      SnackBar(content: Text('${plan.name} selected')),
                    );
                },
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: _Constrained(
              child: Padding(
                padding: EdgeInsets.fromLTRB(4, 8, 4, 32 + bottomInset),
                child: Text(
                  'Prices include applicable taxes. Cancel anytime from your '
                  'account settings. Offers are limited and eligibility '
                  'rules apply.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: .5),
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────── Layout helpers ─────────────────────────────

class _Constrained extends StatelessWidget {
  const _Constrained({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final gutter = w >= 1000 ? 32.0 : (w >= 640 ? 24.0 : 16.0);
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1180),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: gutter),
          child: child,
        ),
      ),
    );
  }
}

// ──────────────────────────────── Hero ────────────────────────────────

class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 640;
    final titleSize = wide ? 40.0 : 30.0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(wide ? 36 : 22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF5B2EFF), Color(0xFF8E2DE2), Color(0xFFE0407B)],
        ),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          const _Pill(
            label: 'Limited time offer',
            icon: Icons.bolt_rounded,
            background: Color(0x33FFFFFF),
            foreground: Colors.white,
          ),
          const SizedBox(height: 18),
          Text(
            'Get 12 months of\nPremium Standard\nat ₹799',
            style: TextStyle(
              color: Colors.white,
              fontSize: titleSize,
              fontWeight: .w800,
              height: 1.12,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisSize: .min,
            children: [
              Icon(Icons.schedule_rounded,
                  size: 18, color: Colors.white.withValues(alpha: .85)),
              const SizedBox(width: 6),
              Text(
                'Offer ends in 2 days',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: .85),
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: wide ? 320 : double.infinity),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  shape: const StadiumBorder(),
                  textStyle: const TextStyle(
                    fontWeight: .w700,
                    fontSize: 16,
                  ),
                ),
                onPressed: () {},
                child: const Text('Get Premium Standard'),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'Limited time offer. Terms apply. See other plans below.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: .75),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────── Benefits ─────────────────────────────

class _Benefits extends StatelessWidget {
  const _Benefits();

  static const _items = <(IconData, String)>[
    (Icons.music_off_rounded, 'Ad-free music listening'),
    (Icons.shuffle_rounded, 'Play songs in any order'),
    (Icons.headphones_rounded, 'Very high audio quality'),
    (Icons.groups_rounded, 'Listen with friends in real time'),
    (Icons.download_for_offline_rounded, 'Download to listen offline'),
    (Icons.ondemand_video_rounded, 'Watch videos with fewer ads'),
  ];

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final twoCols = w >= 640;

    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: _Card(
        child: Column(
          crossAxisAlignment: .start,
          children: [
            const Text(
              'Why go Premium?',
              style: TextStyle(
                fontSize: 20,
                fontWeight: .w700,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 16),
            LayoutBuilder(
              builder: (context, c) {
                const gap = 16.0;
                final itemW = twoCols ? (c.maxWidth - gap) / 2 : c.maxWidth;
                return Wrap(
                  spacing: gap,
                  runSpacing: 14,
                  children: [
                    for (final (icon, label) in _items)
                      SizedBox(
                        width: itemW,
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: .08),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(icon, size: 20, color: Colors.white),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                label,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ───────────────────────────── Plans ─────────────────────────────

class _PlansSection extends StatelessWidget {
  const _PlansSection({required this.plans, required this.onSelected});

  final List<PremiumPlan> plans;
  final ValueChanged<PremiumPlan> onSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 32),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          const Text(
            'Available plans',
            style: TextStyle(
              fontSize: 24,
              fontWeight: .w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, c) {
              final w = MediaQuery.sizeOf(context).width;
              final cols = w >= 1000 ? 3 : (w >= 640 ? 2 : 1);
              const gap = 16.0;
              final cardW = (c.maxWidth - gap * (cols - 1)) / cols;
              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  for (final p in plans)
                    SizedBox(
                      width: cardW,
                      child: _PlanCard(plan: p, onTap: () => onSelected(p)),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({required this.plan, required this.onTap});

  final PremiumPlan plan;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _Card(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          _Pill(
            label: plan.badge,
            background: plan.accent.withValues(alpha: .18),
            foreground: plan.accent,
          ),
          const SizedBox(height: 14),
          Text(
            'Premium',
            style: TextStyle(
              color: Colors.white.withValues(alpha: .6),
              fontSize: 13,
              fontWeight: .w600,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            plan.name,
            style: TextStyle(
              color: plan.accent,
              fontSize: 28,
              fontWeight: .w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            plan.price,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: .w700,
            ),
          ),
          if (plan.priceNote != null)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                plan.priceNote!,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: .55),
                  fontSize: 13,
                ),
              ),
            ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Divider(height: 1, color: Color(0x1FFFFFFF)),
          ),
          for (final f in plan.features)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: .start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Icon(Icons.check_circle_rounded,
                        size: 18, color: plan.accent),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      f,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14.5,
                        height: 1.3,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: plan.accent,
                foregroundColor: Colors.black,
                shape: const StadiumBorder(),
                textStyle: const TextStyle(
                  fontWeight: .w700,
                  fontSize: 15.5,
                ),
              ),
              onPressed: onTap,
              child: Text(plan.cta, textAlign: .center),
            ),
          ),
          if (plan.secondaryCta != null) ...[
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white.withValues(alpha: .4)),
                  shape: const StadiumBorder(),
                  textStyle: const TextStyle(
                    fontWeight: .w700,
                    fontSize: 15.5,
                  ),
                ),
                onPressed: onTap,
                child: Text(plan.secondaryCta!),
              ),
            ),
          ],
          const SizedBox(height: 14),
          Text(
            plan.finePrint,
            style: TextStyle(
              color: Colors.white.withValues(alpha: .5),
              fontSize: 11.5,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────── Shared widgets ─────────────────────────────

class _Card extends StatelessWidget {
  const _Card({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1A1C),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withValues(alpha: .06)),
      ),
      child: child,
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.label,
    required this.background,
    required this.foreground,
    this.icon,
  });

  final String label;
  final IconData? icon;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: .min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: foreground),
            const SizedBox(width: 4),
          ],
          Flexible(
            child: Text(
              label,
              overflow: .ellipsis,
              style: TextStyle(
                color: foreground,
                fontSize: 12.5,
                fontWeight: .w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────────── Data model ─────────────────────────────

class PremiumPlan {
  const PremiumPlan({
    required this.name,
    required this.badge,
    required this.price,
    required this.features,
    required this.cta,
    required this.accent,
    required this.finePrint,
    this.priceNote,
    this.secondaryCta,
  });

  final String name;
  final String badge;
  final String price;
  final String? priceNote;
  final List<String> features;
  final String cta;
  final String? secondaryCta;
  final Color accent;
  final String finePrint;

  /// Sample data — replace with your backend / store products.
  static const samples = <PremiumPlan>[
    PremiumPlan(
      name: 'Standard',
      badge: '₹139 for 2 months',
      price: '₹139 for 2 months',
      priceNote: '₹139 / month after',
      accent: Color(0xFF2EE66B),
      features: [
        '1 Standard account',
        'Download to listen offline',
        'Very high audio quality (up to ~320kbps)',
        'Cancel anytime',
        'Subscribe or one-time payment',
      ],
      cta: 'Try 2 months for ₹139',
      secondaryCta: 'One-time payment',
      finePrint:
          '₹139 for 2 months, then ₹139 per month after. Offer only available '
          'if you haven’t tried Premium before.',
    ),
    PremiumPlan(
      name: 'Platinum',
      badge: 'Best quality',
      price: '₹299 / month',
      accent: Color(0xFFFFE94A),
      features: [
        'Up to 3 Platinum accounts',
        'Download to listen offline',
        'Lossless audio quality (up to ~24-bit/44.1kHz)',
        'Mix your playlists',
        'Your personal AI DJ',
        'AI playlist creation',
        'Cancel anytime',
      ],
      cta: 'Get Premium Platinum',
      finePrint: 'For up to 3 individuals residing at the same address. '
          'Terms apply.',
    ),
    PremiumPlan(
      name: 'Student',
      badge: 'Savings available',
      price: '₹69 for 2 months',
      priceNote: '₹69 / month after',
      accent: Color(0xFF8FF0B5),
      features: [
        '1 verified Standard account',
        'Download to listen offline',
        'Very high audio quality (up to ~320kbps)',
        'Cancel anytime',
      ],
      cta: 'Try 2 months for ₹69',
      finePrint: 'Offer reserved for students enrolled in an eligible '
          'accredited institution of higher education. Not available to '
          'users who have already tried Premium.',
    ),
  ];
}