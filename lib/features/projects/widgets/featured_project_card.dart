import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/motion.dart';
import '../../../core/widgets/pressable.dart';
import 'project_card.dart';

/// The lead case study: the same panel as [ProjectCard] at full width, with
/// two real product screens rising from its bottom edge. On hover or focus
/// the screens lift a short distance.
class FeaturedProjectCard extends StatelessWidget {
  final Map<String, dynamic> project;
  final VoidCallback onTap;

  const FeaturedProjectCard({
    super.key,
    required this.project,
    required this.onTap,
  });

  static List<String> _shots(Map<String, dynamic> project) =>
      (project['featureShots'] as List<dynamic>? ?? []).cast<String>();

  /// Whether [project] has the pair of screens this layout needs.
  static bool canShow(Map<String, dynamic> project) =>
      _shots(project).length >= 2;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final pad = AppType.fluid(context, 20, 32);
    final shots = _shots(project);

    return Reveal(
      child: Pressable(
        onTap: onTap,
        focusRadius: Space.radius,
        semanticLabel: 'Open case study: ${project['name'] ?? 'Project'}',
        builder: (context, active) {
          final body = ProjectCardBody(
            project: project,
            active: active,
            pinFooter: false,
          );
          return AnimatedContainer(
            duration: Space.slow,
            curve: Space.easeOut,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: active ? p.surfaceHover : p.surface,
              borderRadius: BorderRadius.circular(Space.radius),
              border: Border.all(color: active ? p.line : p.lineFaint),
            ),
            child: LayoutBuilder(
              builder: (context, c) {
                if (c.maxWidth <= 760) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(padding: EdgeInsets.all(pad), child: body),
                      SizedBox(
                        height: 280,
                        child: _Screens(shots: shots, active: active),
                      ),
                    ],
                  );
                }
                final artWidth = c.maxWidth * 0.46;
                return Stack(
                  children: [
                    ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 420),
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(
                          pad,
                          pad,
                          artWidth + pad,
                          pad,
                        ),
                        child: body,
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      bottom: 0,
                      width: artWidth,
                      child: _Screens(shots: shots, active: active),
                    ),
                  ],
                );
              },
            ),
          );
        },
      ),
    );
  }
}

/// Two phone screens side by side, staggered, bleeding off the panel's
/// bottom edge.
class _Screens extends StatelessWidget {
  final List<String> shots;
  final bool active;

  const _Screens({required this.shots, required this.active});

  static const _aspect = 640 / 1396;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final still = MediaQuery.of(context).disableAnimations;

    Widget screen(String asset, double width, double top, double lift) {
      return AnimatedPositioned(
        duration: still ? Duration.zero : Space.slow,
        curve: Space.expo,
        top: active && !still ? top - lift : top,
        width: width,
        height: width / _aspect,
        left: asset == shots.first ? 0 : width + 16,
        child: DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(width * 0.09),
            border: Border.all(color: p.line),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(width * 0.09),
            child: Image.asset(
              asset,
              fit: BoxFit.cover,
              filterQuality: FilterQuality.medium,
              excludeFromSemantics: true,
            ),
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, c) {
        final width = ((c.maxWidth - 16 - 40) / 2).clamp(120.0, 230.0);
        return Center(
          child: SizedBox(
            width: width * 2 + 16,
            height: c.maxHeight,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                screen(shots[0], width, 32, 8),
                screen(shots[1], width, 72, 20),
              ],
            ),
          ),
        );
      },
    );
  }
}
