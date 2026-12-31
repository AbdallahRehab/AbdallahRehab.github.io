import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/buttons.dart';
import '../../core/widgets/motion.dart';
import '../../core/widgets/pressable.dart';

/// Certificates as evidence: a list of claims, each paired with the
/// certificate that backs it. Beside the list on wide screens, unfolding
/// under the chosen claim on narrow ones.
class CertificateProof extends StatefulWidget {
  const CertificateProof({super.key});

  @override
  State<CertificateProof> createState() => _CertificateProofState();
}

class Certificate {
  final String claim;
  final String detail;
  final String title;
  final String meta;
  final String asset;

  /// The issuer's own validation page.
  final String verifyUrl;

  const Certificate({
    required this.claim,
    required this.detail,
    required this.title,
    required this.meta,
    required this.asset,
    required this.verifyUrl,
  });
}

/// Most relevant first; a new certificate is one more entry here.
const certificates = [
  Certificate(
    claim: 'Writing code with AI',
    detail: '18 hours on AI as a coding partner, not a stand-in.',
    title: 'Code Smarter With AI',
    meta: 'Usama Elgendy · Jun 15, 2026 · 18 hours',
    asset: 'assets/images/certificates/code_smarter.webp',
    verifyUrl:
        'https://usamaelgendy.com/course-certificate/?cert_hash=12d978f5a6af2309',
  ),
  Certificate(
    claim: 'Knowing where it fails',
    detail: 'What these models do well, and what still needs checking.',
    title: 'AI Fluency: AI Capabilities & Limitations',
    meta: 'Anthropic · May 4, 2026',
    asset: 'assets/images/certificates/ai_capabilities.webp',
    verifyUrl: 'https://verify.skilljar.com/c/3pnxgkiefais',
  ),
  Certificate(
    claim: 'Working with Claude',
    detail: "Anthropic's foundations course for its assistant.",
    title: 'Claude 101',
    meta: 'Anthropic · May 4, 2026',
    asset: 'assets/images/certificates/claude_101.webp',
    verifyUrl: 'https://verify.skilljar.com/c/68bzbicwqmdk',
  ),
  Certificate(
    claim: 'Staying steady under pressure',
    detail: 'The human half of shipping: resilience at work.',
    title: 'Resilience Strategies for Optimal Performance',
    meta: 'LinkedIn Learning · Nov 11, 2026 · 58 minutes',
    asset: 'assets/images/certificates/resilience.webp',
    verifyUrl:
        'https://www.linkedin.com/learning/certificates/'
        '22791f1e71ec1d071f412b242fb462f4a67318ad6ba22d6427d4cc66469ade05',
  ),
];

class _CertificateProofState extends State<CertificateProof> {
  int _open = 0;

  void _select(int i) {
    if (i != _open) setState(() => _open = i);
  }

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final still = MediaQuery.of(context).disableAnimations;
    return LayoutBuilder(
      builder: (context, c) {
        final wide = c.maxWidth > 860;
        final claims = Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < certificates.length; i++) ...[
              _ClaimRow(
                certificate: certificates[i],
                selected: i == _open,
                selectOnHover: wide,
                onSelect: () => _select(i),
              ),
              if (!wide)
                Unfold(
                  open: i == _open,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4, bottom: 28),
                    child: _CertificateView(certificate: certificates[i]),
                  ),
                ),
            ],
            Container(height: 1, color: p.line),
          ],
        );
        if (!wide) return claims;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 10, child: claims),
            SizedBox(width: AppType.fluid(context, 40, 88)),
            Expanded(
              flex: 11,
              child: AnimatedSwitcher(
                duration: still ? Duration.zero : Space.slow,
                switchInCurve: Space.expo,
                // The old certificate leaves at once; only the new one moves.
                layoutBuilder: (current, _) => current!,
                transitionBuilder: (child, t) => FadeTransition(
                  opacity: t,
                  child: SlideTransition(
                    position: Tween(
                      begin: const Offset(0, 0.03),
                      end: Offset.zero,
                    ).animate(t),
                    child: child,
                  ),
                ),
                child: _CertificateView(
                  key: ValueKey(_open),
                  certificate: certificates[_open],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ClaimRow extends StatelessWidget {
  final Certificate certificate;
  final bool selected;
  final bool selectOnHover;
  final VoidCallback onSelect;

  const _ClaimRow({
    required this.certificate,
    required this.selected,
    required this.selectOnHover,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Semantics(
      selected: selected,
      child: Pressable(
        onTap: onSelect,
        onActiveChanged: (on) {
          if (on && selectOnHover) onSelect();
        },
        focusRadius: Space.radius,
        semanticLabel:
            '${certificate.claim}. ${certificate.detail} '
            'Certificate: ${certificate.title}',
        builder: (context, active) => ExcludeSemantics(
          child: Stack(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 22),
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: p.line)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      certificate.claim,
                      style: AppType.h3(
                        context,
                      ).copyWith(color: selected ? p.accentInk : p.ink),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      certificate.detail,
                      style: AppType.body(context, size: 15),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: 0,
                child: AnimatedFractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  duration: Space.slow,
                  curve: Space.expo,
                  widthFactor: selected ? 1 : 0,
                  child: Container(height: 1, color: p.accentInk),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CertificateView extends StatelessWidget {
  final Certificate certificate;

  const _CertificateView({super.key, required this.certificate});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Pressable(
          onTap: () => showDialog<void>(
            context: context,
            barrierColor: Colors.black.withValues(alpha: 0.6),
            builder: (_) => _CertificateDialog(certificate: certificate),
          ),
          focusRadius: Space.radius,
          semanticLabel: 'Enlarge certificate: ${certificate.title}',
          builder: (context, active) => AnimatedContainer(
            duration: Space.fast,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Space.radius),
              border: Border.all(color: active ? p.accentInk : p.line),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(Space.radius - 1),
              child: AspectRatio(
                aspectRatio: 1.3,
                child: Image.asset(
                  certificate.asset,
                  fit: BoxFit.cover,
                  filterQuality: FilterQuality.medium,
                  excludeFromSemantics: true,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          certificate.title,
          style: AppType.ui(
            context,
            size: 16,
          ).copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        Text(certificate.meta, style: AppType.caption(context)),
        const SizedBox(height: 12),
        InlineLink(
          label: 'Verify with the issuer',
          onTap: () => Pressable.open(certificate.verifyUrl),
          style: AppType.ui(
            context,
          ).copyWith(color: p.accentInk, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _CertificateDialog extends StatelessWidget {
  final Certificate certificate;

  const _CertificateDialog({required this.certificate});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final size = MediaQuery.sizeOf(context);
    return Dialog(
      backgroundColor: p.ground,
      surfaceTintColor: Colors.transparent,
      insetPadding: EdgeInsets.all(Space.gutter(context)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(Space.radius),
        side: BorderSide(color: p.line),
      ),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          // Keeps the whole certificate on screen at any window height.
          maxWidth: ((size.height - 180) * 1.3).clamp(280.0, 1000.0),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      certificate.title,
                      style: AppType.h3(context, size: 20),
                    ),
                  ),
                  const SizedBox(width: 16),
                  CircleIconButton(
                    icon: Icons.close_rounded,
                    semanticLabel: 'Close',
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Image.asset(
                certificate.asset,
                semanticLabel: 'Certificate: ${certificate.title}',
                filterQuality: FilterQuality.medium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
