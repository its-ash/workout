import 'package:flutter/material.dart';
import 'package:theme/theme.dart';

import '../core/sessions.dart';
import '../core/exercise_insight.dart';
import '../data/demos.dart';
import '../widgets/demo_gif.dart';

/// Demo GIF, structured prescription, coaching cue, target muscles, and
/// training insights (English or Hindi) for one exercise.
class ExerciseSheet extends StatefulWidget {
  const ExerciseSheet({super.key, required this.exercise, required this.demo, required this.attribution});

  final WorkoutExercise exercise;
  final Demo demo;
  final String attribution;

  static Future<bool?> show(
    BuildContext context, {
    required WorkoutExercise exercise,
    required Demo demo,
    required String attribution,
    required bool canSwap,
  }) => UiSheet.show<bool>(
    context,
    title: exercise.name,
    subtitle: canSwap ? exercise.summaryPlan : '${exercise.summaryPlan} · Undo logged sets to swap',
    child: ExerciseSheet(exercise: exercise, demo: demo, attribution: attribution),
    actions: [
      if (canSwap)
        Builder(
          builder: (context) => UiButton(
            'Swap exercise',
            icon: Icons.swap_horiz_rounded,
            expand: true,
            onPressed: () => Navigator.of(context).pop(true),
          ),
        ),
      Builder(
        builder: (context) =>
            UiButton('Done', variant: UiButtonVariant.outline, onPressed: () => Navigator.of(context).pop()),
      ),
    ],
  );

  @override
  State<ExerciseSheet> createState() => _ExerciseSheetState();
}

class _ExerciseSheetState extends State<ExerciseSheet> {
  String _lang = 'en';

  @override
  Widget build(BuildContext context) {
    final demo = widget.demo;
    final ex = widget.exercise;
    final c = context.colors;
    final t = context.text;
    final hindi = _lang == 'hi';
    final muscles = {demo.target, ...demo.secondary};

    return UiColumn(
      gap: UiSpace.lg,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: DemoGif(demo.gif, radius: UiRadius.lg, semanticLabel: '${ex.name} demo'),
          ),
        ),
        if (ex.cue.isNotEmpty || ex.finisher != null)
          UiSurface(
            padding: const EdgeInsets.all(UiSpace.md),
            color: c.accentSoft,
            radius: UiRadius.md,
            child: UiColumn(
              gap: UiSpace.xs,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (ex.finisher != null) UiStatusPill(ex.finisher!, status: UiStatus.warning, icon: Icons.bolt_rounded),
                if (ex.cue.isNotEmpty)
                  UiRow(
                    gap: UiSpace.sm,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Icon(Icons.tips_and_updates_outlined, size: 16, color: c.onAccentSoft),
                      ),
                      Expanded(
                        child: Text(ex.cue, style: t.bodyMedium?.copyWith(color: c.onAccentSoft)),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        Wrap(
          spacing: UiSpace.xs,
          runSpacing: UiSpace.xs,
          children: [
            UiTag(demo.equipment, icon: Icons.fitness_center_rounded),
            for (final m in muscles) UiTag(m, status: m == demo.target ? UiStatus.accent : null),
          ],
        ),
        UiSurface(
          padding: const EdgeInsets.all(UiSpace.md),
          radius: UiRadius.md,
          child: UiColumn(
            gap: UiSpace.md,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: UiSpace.sm,
                runSpacing: UiSpace.sm,
                children: [
                  Text(hindi ? 'क्या आप जानते हैं?' : 'Did you know?', style: t.titleMedium),
                  UiSegmentedControl<String>(
                    const [UiSegment('en', label: 'English'), UiSegment('hi', label: 'हिन्दी')],
                    value: _lang,
                    size: UiSize.sm,
                    onChanged: (v) => setState(() => _lang = v),
                  ),
                ],
              ),
              Text(exerciseInsight(ex.name, hindi: hindi), style: t.bodyLarge),
            ],
          ),
        ),
        if (widget.attribution.isNotEmpty) Text('Demo ${widget.attribution}', style: t.bodySmall),
      ],
    );
  }
}
