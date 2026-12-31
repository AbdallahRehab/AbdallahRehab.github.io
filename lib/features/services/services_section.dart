import 'package:flutter/material.dart';

import '../../core/site_links.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/buttons.dart';
import '../../core/widgets/motion.dart';
import '../../core/widgets/pressable.dart';
import '../../core/widgets/section.dart';
import '../projects/case_study.dart';

/// What a visitor can hire for, as ledger rows. Every row ends in the
/// project that backs it and opens that case study.
class ServicesSection extends StatelessWidget {
  const ServicesSection({super.key});

  static const services = [
    Service(
      title: 'Build it from zero',
      body:
          'Architecture, CI/CD and coding standards first, then the product '
          'on top of them, through to both stores.',
      project: 'Doam',
      proof: 'From launch to 1.2M+ users',
    ),
    Service(
      title: 'Rescue a legacy app',
      body:
          'Split the codebase into modules, add tests and a release '
          'pipeline, and keep shipping while it happens.',
      project: 'Saudi German Health',
      proof: '~40% faster, live for 3.5M+ users',
    ),
    Service(
      title: 'Make it fast',
      body:
          'Caching, API optimization and refactoring, with unit tests that '
          'hold the gains in place.',
      project: 'WalaOne',
      proof: '60% faster loads, 90% unit test coverage',
    ),
    Service(
      title: 'Harden it',
      body:
          'A threat model first, then protection against reverse '
          'engineering, runtime injection and man-in-the-middle attacks.',
      project: 'WalaPlus',
      proof: 'Threat model on an app with 4M+ users',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Section(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SectionHeader(
            title: 'What I can take on',
            lead:
                'Open to senior and lead mobile roles, and to freelance '
                'builds, whether remote, hybrid or on-site. Each of these is '
                'work I have already shipped.',
            trailing: PillButton(
              label: 'Book a call',
              icon: Icons.chat_bubble_outline_rounded,
              semanticLabel: 'Book a call on WhatsApp',
              onPressed: () => Pressable.open(SiteLinks.bookCall),
            ),
          ),
          for (var i = 0; i < services.length; i++)
            Reveal(
              delay: Duration(milliseconds: 70 * i),
              child: _ServiceRow(service: services[i]),
            ),
          Container(height: 1, color: p.line),
        ],
      ),
    );
  }
}

class Service {
  final String title;
  final String body;

  /// Name of a project in assets/config.json.
  final String project;
  final String proof;

  const Service({
    required this.title,
    required this.body,
    required this.project,
    required this.proof,
  });
}

class _ServiceRow extends StatelessWidget {
  final Service service;

  const _ServiceRow({required this.service});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return Pressable(
      onTap: () => showCaseStudyNamed(context, service.project),
      focusRadius: Space.radius,
      semanticLabel:
          '${service.title}. ${service.body} '
          'Proof: ${service.project}, ${service.proof}. Opens the case study.',
      builder: (context, active) {
        final title = Text(
          service.title,
          style: AppType.h3(
            context,
            size: AppType.fluid(context, 24, 30),
          ).copyWith(color: active ? p.accentInk : p.ink),
        );
        final body = Text(service.body, style: AppType.body(context));
        final proof = Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service.project,
                    style: AppType.ui(
                      context,
                      size: 15,
                    ).copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(service.proof, style: AppType.caption(context)),
                ],
              ),
            ),
            const SizedBox(width: 16),
            ArrowCircle(size: 32, active: active),
          ],
        );
        return ExcludeSemantics(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 26),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: p.line)),
            ),
            child: LayoutBuilder(
              builder: (context, c) => c.maxWidth > 860
                  ? Row(
                      children: [
                        Expanded(flex: 9, child: title),
                        const SizedBox(width: 32),
                        Expanded(flex: 13, child: body),
                        const SizedBox(width: 48),
                        Expanded(flex: 10, child: proof),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        title,
                        const SizedBox(height: 8),
                        body,
                        const SizedBox(height: 16),
                        proof,
                      ],
                    ),
            ),
          ),
        );
      },
    );
  }
}
