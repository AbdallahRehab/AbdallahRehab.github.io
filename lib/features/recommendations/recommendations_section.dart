import 'package:flutter/material.dart';

import '../../core/site_links.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/buttons.dart';
import '../../core/widgets/motion.dart';
import '../../core/widgets/pressable.dart';
import '../../core/widgets/section.dart';

/// LinkedIn recommendations as ledger rows: who wrote it and how they worked
/// together on the left, one of their own sentences at display size on the
/// right, with the full text a tap away.
class RecommendationsSection extends StatelessWidget {
  const RecommendationsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Section(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(
            title: 'What colleagues say',
            lead: 'From LinkedIn, in their own words.',
            trailing: PillButton(
              label: 'See them on LinkedIn',
              variant: PillVariant.outline,
              onPressed: () => Pressable.open(SiteLinks.recommendations),
            ),
          ),
          for (final r in recommendations)
            Reveal(child: _RecommendationRow(recommendation: r)),
          Container(height: 1, color: p.line),
        ],
      ),
    );
  }
}

class Recommendation {
  final String name;
  final String role;
  final String relation;
  final String profile;

  /// A passage copied exactly from [text].
  final String excerpt;

  /// The recommendation as published. Never reword it.
  final String text;

  const Recommendation({
    required this.name,
    required this.role,
    required this.relation,
    required this.profile,
    required this.excerpt,
    required this.text,
  });
}

const recommendations = [
  Recommendation(
    name: 'Ahmed El-Daly',
    role: 'CTO',
    relation: 'Senior colleague at WalaPlus',
    profile: 'https://www.linkedin.com/in/ahmed-naguib-eldaly/',
    excerpt:
        'able to manage and deliver on multiple mobile applications '
        'simultaneously while maintaining quality and attention to details.',
    text:
        'I had the opportunity to work with Abdullah as part of my team at '
        'WalaPlus. He has consistently shown honesty, dedication, and a '
        'strong sense of responsibility in his work.\n\n'
        'Abdullah is also highly flexible, able to manage and deliver on '
        'multiple mobile applications simultaneously while maintaining '
        'quality and attention to details.',
  ),
  Recommendation(
    name: 'Mahmoud Elsadany',
    role: 'Sr. Mobile Developer, MEGAMIND IT Solutions',
    relation: 'Managed Abdallah directly',
    profile: 'https://www.linkedin.com/in/mahmoud-elsadany-866279145/',
    excerpt:
        'He is professional, reliable, and committed to delivering '
        'high-quality work.',
    text:
        'Abdullah is a highly skilled Senior Mobile Developer with strong '
        'technical expertise, excellent problem-solving skills, and a great '
        'team spirit. He is professional, reliable, and committed to '
        'delivering high-quality work. I highly recommend him to any team '
        'looking for a talented mobile developer.',
  ),
  Recommendation(
    name: 'Mohaned Yossry',
    role: 'Senior Mobile Engineer, Izam (Daftra)',
    relation: 'Same team at WalaPlus',
    profile: 'https://www.linkedin.com/in/mohanedy/',
    excerpt:
        'Abdallah consistently delivered clean, maintainable Flutter code, '
        'owned features end-to-end from requirements to deployment',
    text:
        'I had the pleasure of working with Abdallah on the WalaPlus mobile '
        'team, collaborating closely on the WalaOne app across multiple '
        'high-impact releases.\n\n'
        'Abdallah consistently delivered clean, maintainable Flutter code, '
        'owned features end-to-end from requirements to deployment, and '
        'communicated clearly with product, QA, and backend teams to keep '
        'delivery smooth and predictable.\n'
        'He showed strong architectural thinking—advocating modularization '
        'and clean patterns—while driving measurable performance '
        'improvements and stabilizing CI/CD, which helped us ship faster '
        'without sacrificing quality.\n'
        'Under tight deadlines, Abdallah remained a reliable partner, '
        'unblocking teammates through thoughtful code reviews, solid '
        'documentation, and pragmatic decision-making.\n\n'
        'Any team seeking a dependable, product-minded mobile engineer with '
        'deep Flutter expertise and a strong delivery discipline would be '
        'fortunate to have Abdallah.',
  ),
  Recommendation(
    name: 'Mahmoud Elaraky',
    role: 'Product Manager, WalaPlus',
    relation: 'Same team',
    profile: 'https://www.linkedin.com/in/mahmoudelaraky/',
    excerpt:
        'never hesitates to go the extra mile to get things done, even under '
        'pressure or tight deadlines.',
    text:
        'I had the pleasure of working with Abdallah Rehab, and I was always '
        'impressed by his exceptional hard work and dedication. Abdallah '
        'approaches every task with full commitment and focus. His '
        'consistency and determination set a strong example for everyone '
        'around him.\n\n'
        'He consistently puts in the effort needed to deliver results and '
        'never hesitates to go the extra mile to get things done, even under '
        'pressure or tight deadlines. His persistence and strong work ethic '
        'truly make a difference in every project he’s involved in. Working '
        'with Abdallah has been a great reminder of how far dedication and '
        'effort can go in achieving success.',
  ),
  Recommendation(
    name: 'Kerollos Marzouk',
    role: 'Mobile application developer',
    relation: 'Same team',
    profile: 'https://www.linkedin.com/in/kerollos-marzouk-ab8b7b255/',
    excerpt:
        'He is always willing to share knowledge, support his teammates, and '
        "contribute to achieving the team's goals.",
    text:
        'I highly recommend working with him. He is a dedicated, reliable, '
        'and collaborative team member who consistently demonstrates a '
        'strong work ethic and a positive attitude. He is always willing to '
        'share knowledge, support his teammates, and contribute to achieving '
        "the team's goals. It has been a pleasure working with him, and I "
        'believe he would be a valuable asset to any team.',
  ),
  Recommendation(
    name: 'Mohamed Hafez',
    role: 'Data engineer and BI developer, MEGAMIND IT',
    relation: 'Worked together from another team',
    profile: 'https://www.linkedin.com/in/mohamed-h-124392109/',
    excerpt: 'he can solve complex problems to satisfy the customer needs.',
    text:
        'Abdullah is an excellent Teamplayer.\n'
        'with his creative and critical thinking, he can solve complex '
        'problems to satisfy the customer needs.',
  ),
];

class _RecommendationRow extends StatefulWidget {
  final Recommendation recommendation;

  const _RecommendationRow({required this.recommendation});

  @override
  State<_RecommendationRow> createState() => _RecommendationRowState();
}

class _RecommendationRowState extends State<_RecommendationRow> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final r = widget.recommendation;
    // An excerpt that starts or stops mid-sentence says so.
    final head = r.excerpt[0] == r.excerpt[0].toUpperCase() ? '' : '…';
    final tail = r.excerpt.endsWith('.') ? '' : '…';

    final person = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InlineLink(
          label: r.name,
          onTap: () => Pressable.open(r.profile),
          style: AppType.ui(
            context,
            size: 16,
          ).copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        Text(r.role, style: AppType.caption(context)),
        const SizedBox(height: 2),
        Text(
          r.relation,
          style: AppType.caption(context).copyWith(color: p.inkMuted),
        ),
      ],
    );
    final quote = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '“$head${r.excerpt}$tail”',
          style: AppType.h3(
            context,
            size: AppType.fluid(context, 21, 28),
          ).copyWith(height: 1.3),
        ),
        Unfold(
          open: _open,
          child: Padding(
            padding: const EdgeInsets.only(top: 18),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: Text(r.text, style: AppType.body(context)),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Semantics(
          expanded: _open,
          child: InlineLink(
            label: _open ? 'Show less' : 'Read it in full',
            onTap: () => setState(() => _open = !_open),
            style: AppType.ui(
              context,
            ).copyWith(color: p.accentInk, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 30),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: p.line)),
      ),
      child: LayoutBuilder(
        builder: (context, c) => c.maxWidth > 860
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 9, child: person),
                  const SizedBox(width: 48),
                  Expanded(flex: 20, child: quote),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [quote, const SizedBox(height: 20), person],
              ),
      ),
    );
  }
}
