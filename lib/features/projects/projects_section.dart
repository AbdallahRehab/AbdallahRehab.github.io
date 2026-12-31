import 'package:flutter/material.dart';

import '../../core/portfolio_data.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/section.dart';
import 'case_study.dart';
import 'widgets/featured_project_card.dart';
import 'widgets/project_card.dart';

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  List<Map<String, dynamic>> _projects = const [];
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _loadProjects();
  }

  Future<void> _loadProjects() async {
    try {
      final projects = await PortfolioData.projects();
      if (mounted) setState(() => _projects = projects);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  void _open(Map<String, dynamic> project) => showCaseStudy(context, project);

  @override
  Widget build(BuildContext context) {
    // Projects that ship product shots lead the section at full width; the
    // others follow in the two-column grid.
    final featured = _projects.where(FeaturedProjectCard.canShow).toList();
    final rest = _projects
        .where((project) => !FeaturedProjectCard.canShow(project))
        .toList();
    return Section(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionHeader(
            title: 'Selected work',
            lead:
                'Real products, real constraints — open any one for the full '
                'case study.',
          ),
          if (_failed)
            Text(
              "The case studies couldn't load. Refresh the page, or ask for "
              'them by email — the CV covers each one.',
              style: AppType.body(context),
            ),
          for (final project in featured) ...[
            FeaturedProjectCard(project: project, onTap: () => _open(project)),
            const SizedBox(height: Space.gap),
          ],
          ResponsiveGrid(
            columnsFor: (w) => w > 760 ? 2 : 1,
            equalHeight: true,
            children: [
              for (var i = 0; i < rest.length; i++)
                ProjectCard(
                  project: rest[i],
                  index: i,
                  onTap: () => _open(rest[i]),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
