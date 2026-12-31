import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/motion.dart';
import '../../core/widgets/section.dart';
import 'certificate_proof.dart';
import 'feature_trail.dart';

/// AI-assisted engineering, shown rather than claimed: one real feature
/// followed from spec to release with the documents open to read, then the
/// certificates behind each part of the skill.
class AiAssistedSection extends StatelessWidget {
  const AiAssistedSection({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final h2 = AppType.h2(context);
    final between = AppType.fluid(context, 56, 96);

    return Section(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Reveal(
            child: Align(
              alignment: Alignment.centerLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Semantics(
                  header: true,
                  headingLevel: 2,
                  child: Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'An accelerator, not a replacement for ',
                          style: h2,
                        ),
                        TextSpan(
                          text: 'engineering judgment.',
                          style: h2.copyWith(color: p.accentInk),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Reveal(
            delay: const Duration(milliseconds: 100),
            child: Align(
              alignment: Alignment.centerLeft,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 620),
                child: Text(
                  'I decide what gets built and what must never happen. AI '
                  'does the volume in between. Here is one real feature, '
                  'Bank SMS import in Daftary, with every document public.',
                  style: AppType.lead(context),
                ),
              ),
            ),
          ),
          SizedBox(height: AppType.fluid(context, 40, 72)),
          const Reveal(child: FeatureTrail()),
          SizedBox(height: between),
          Reveal(
            child: Semantics(
              header: true,
              headingLevel: 3,
              child: Text(
                'The training behind it',
                style: AppType.h3(
                  context,
                  size: AppType.fluid(context, 28, 40),
                ),
              ),
            ),
          ),
          SizedBox(height: AppType.fluid(context, 24, 36)),
          const Reveal(child: CertificateProof()),
        ],
      ),
    );
  }
}
