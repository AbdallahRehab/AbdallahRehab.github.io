import 'package:flutter/material.dart';

import '../../core/portfolio_data.dart';
import 'widgets/project_details_modal.dart';

void showCaseStudy(BuildContext context, Map<String, dynamic> project) {
  showDialog<void>(
    context: context,
    barrierColor: Colors.black.withValues(alpha: 0.6),
    builder: (_) => ProjectDetailsModal(project: project),
  );
}

/// Opens the case study called [name], for sections that cite a project
/// without holding its data.
Future<void> showCaseStudyNamed(BuildContext context, String name) async {
  final projects = await PortfolioData.projects();
  if (!context.mounted) return;
  showCaseStudy(context, projects.firstWhere((e) => e['name'] == name));
}
