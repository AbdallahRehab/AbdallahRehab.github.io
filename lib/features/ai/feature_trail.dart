import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../core/widgets/buttons.dart';
import '../../core/widgets/motion.dart';
import '../../core/widgets/pressable.dart';

/// One shipped feature drawn as a rail from spec to release. Each stop shows
/// who decided what and links to the public document. Facts come from
/// specs/023-bank-sms-import in the Daftary repository.
class FeatureTrail extends StatefulWidget {
  const FeatureTrail({super.key});

  @override
  State<FeatureTrail> createState() => _FeatureTrailState();
}

const _repo = 'https://github.com/AbdallahRehab/Daftary';
const _spec = '$_repo/blob/main/specs/023-bank-sms-import';

class _Stop {
  final String name;
  final String figure;
  final String mine;
  final String ai;
  final String linkLabel;
  final String url;

  const _Stop({
    required this.name,
    required this.figure,
    required this.mine,
    required this.ai,
    required this.linkLabel,
    required this.url,
  });
}

const _stops = [
  _Stop(
    name: 'Spec',
    figure: '718 lines, Oct 6',
    mine:
        'Nothing read from an SMS is saved without an explicit Add on that '
        'one item.',
    ai:
        'Drafts the spec, then asks about what I left open: background '
        'reading, backups, iOS.',
    linkLabel: 'Read the spec',
    url: '$_spec/spec.md',
  ),
  _Stop(
    name: 'Plan',
    figure: '15 decisions',
    mine:
        'Parsing is rule-based and stays on the device. No message text goes '
        'to any AI.',
    ai:
        'Compares the options, records why each one won, and checks the plan '
        "against the project's constitution.",
    linkLabel: 'Read the decisions',
    url: '$_spec/research.md',
  ),
  _Stop(
    name: 'Rules',
    figure: '12 rules',
    mine:
        'A briefing every agent reads before it codes. Never weaken a test '
        'to make it pass is one of them.',
    ai:
        'Stays inside its own slice of files. No commits, no pushes, no '
        'remote database.',
    linkLabel: 'Read the briefing',
    url: '$_spec/AGENT_BRIEFING.md',
  ),
  _Stop(
    name: 'Build',
    figure: '193 tasks',
    mine: 'A task counts as done only when its tests pass.',
    ai:
        'Implements slice by slice and logs every place the documents were '
        'ambiguous, with what it chose.',
    linkLabel: 'Read the tasks',
    url: '$_spec/tasks.md',
  ),
  _Stop(
    name: 'Test',
    figure: '1,100+ tests',
    mine:
        'A wrong amount is worse than none. If a number is ambiguous, the '
        'user types it.',
    ai:
        'Writes the unit, widget, right-to-left and privacy tests that CI '
        'runs on every push to main.',
    linkLabel: 'Browse the tests',
    url: '$_repo/tree/main/test/features/sms_import',
  ),
  _Stop(
    name: 'Release',
    figure: 'v1.2.0, Oct 12',
    mine:
        'What ships and what waits. Background detection and an iOS share '
        'extension stayed out of v1.',
    ai:
        'Nothing to hand over here. GitHub Actions builds and signs the '
        'APKs.',
    linkLabel: 'See the release',
    url: '$_repo/releases/tag/v1.2.0',
  ),
];

class _FeatureTrailState extends State<FeatureTrail> {
  int _open = 0;

  void _select(int i) {
    if (i != _open) setState(() => _open = i);
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) => c.maxWidth > 860 ? _wide() : _narrow(),
  );

  Widget _wide() {
    final still = MediaQuery.of(context).disableAnimations;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _HorizontalRail(open: _open, onSelect: _select),
        const SizedBox(height: 40),
        // Every stop is laid out so the tallest one sets the height and
        // nothing below moves when the selection changes.
        Stack(
          children: [
            for (var i = 0; i < _stops.length; i++)
              ExcludeSemantics(
                excluding: i != _open,
                child: ExcludeFocus(
                  excluding: i != _open,
                  child: IgnorePointer(
                    ignoring: i != _open,
                    child: AnimatedOpacity(
                      opacity: i == _open ? 1 : 0,
                      duration: still || i != _open
                          ? Duration.zero
                          : Space.slow,
                      curve: Space.easeOut,
                      child: AnimatedSlide(
                        offset: Offset(0, i == _open || still ? 0 : 0.08),
                        duration: still || i != _open
                            ? Duration.zero
                            : Space.slow,
                        curve: Space.expo,
                        child: _StopDetail(stop: _stops[i], wide: true),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }

  Widget _narrow() {
    final p = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < _stops.length; i++)
          Stack(
            children: [
              Positioned(
                left: 5,
                top: i == 0 ? 24 : 0,
                bottom: i == _stops.length - 1 ? null : 0,
                height: i == _stops.length - 1 ? 24 : null,
                child: Container(
                  width: 1,
                  color: i < _open ? p.accentInk : p.line,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Semantics(
                    expanded: _open == i,
                    child: Pressable(
                      onTap: () => _select(i),
                      focusRadius: Space.radius,
                      semanticLabel: '${_stops[i].name}, ${_stops[i].figure}',
                      builder: (context, active) => ExcludeSemantics(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: Row(
                            children: [
                              _Node(filled: i <= _open),
                              const SizedBox(width: 20),
                              Text(
                                _stops[i].name,
                                style: AppType.h3(context, size: 20).copyWith(
                                  color: active || i == _open
                                      ? p.accentInk
                                      : p.ink,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  _stops[i].figure,
                                  textAlign: TextAlign.end,
                                  style: AppType.caption(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Unfold(
                    open: _open == i,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(31, 4, 0, 24),
                      child: _StopDetail(stop: _stops[i], wide: false),
                    ),
                  ),
                ],
              ),
            ],
          ),
      ],
    );
  }
}

class _HorizontalRail extends StatelessWidget {
  final int open;
  final ValueChanged<int> onSelect;

  const _HorizontalRail({required this.open, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final still = MediaQuery.of(context).disableAnimations;
    return RevealBuilder(
      builder: (context, t) => LayoutBuilder(
        builder: (context, c) {
          final step = c.maxWidth / _stops.length;
          return Stack(
            children: [
              Positioned(
                left: 5,
                top: 13,
                width: (c.maxWidth - step) * t,
                child: Container(height: 1, color: p.line),
              ),
              AnimatedPositioned(
                duration: still ? Duration.zero : Space.slow,
                curve: Space.expo,
                left: 5,
                top: 13,
                width: step * open,
                child: Container(height: 1, color: p.accentInk),
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < _stops.length; i++)
                    Expanded(
                      child: Semantics(
                        selected: open == i,
                        child: Pressable(
                          onTap: () => onSelect(i),
                          onActiveChanged: (on) {
                            if (on) onSelect(i);
                          },
                          focusRadius: Space.radius,
                          semanticLabel:
                              '${_stops[i].name}, ${_stops[i].figure}',
                          builder: (context, active) => ExcludeSemantics(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                top: 8,
                                right: 12,
                                bottom: 8,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _Node(filled: i <= open),
                                  const SizedBox(height: 16),
                                  AnimatedDefaultTextStyle(
                                    duration: Space.fast,
                                    style: AppType.h3(context).copyWith(
                                      color: i == open ? p.accentInk : p.ink,
                                    ),
                                    child: Text(_stops[i].name),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _stops[i].figure,
                                    style: AppType.caption(context),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}

class _Node extends StatelessWidget {
  final bool filled;

  const _Node({required this.filled});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return AnimatedContainer(
      duration: Space.fast,
      width: 11,
      height: 11,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: filled ? p.signal : p.ground,
        border: Border.all(color: p.accentInk),
      ),
    );
  }
}

class _StopDetail extends StatelessWidget {
  final _Stop stop;
  final bool wide;

  const _StopDetail({required this.stop, required this.wide});

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    final mine = _Voice(
      label: 'My call',
      text: stop.mine,
      style: AppType.h3(
        context,
        size: AppType.fluid(context, 20, 26),
      ).copyWith(height: 1.3),
    );
    final ai = _Voice(
      label: 'Handed to AI',
      text: stop.ai,
      style: AppType.body(context, size: 16.5),
    );
    final link = InlineLink(
      label: stop.linkLabel,
      onTap: () => Pressable.open(stop.url),
      style: AppType.ui(
        context,
        size: 15,
      ).copyWith(color: p.accentInk, fontWeight: FontWeight.w600),
    );
    if (!wide) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          mine,
          const SizedBox(height: 20),
          ai,
          const SizedBox(height: 18),
          link,
        ],
      );
    }
    return Container(
      padding: const EdgeInsets.only(top: 28),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: p.line)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 11, child: mine),
          SizedBox(width: AppType.fluid(context, 32, 72)),
          Expanded(
            flex: 9,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [ai, const SizedBox(height: 20), link],
            ),
          ),
        ],
      ),
    );
  }
}

class _Voice extends StatelessWidget {
  final String label;
  final String text;
  final TextStyle style;

  const _Voice({required this.label, required this.text, required this.style});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label.toUpperCase(), style: AppType.label(context)),
      const SizedBox(height: 12),
      Text(text, style: style),
    ],
  );
}
