/// Evidence-based separated conditioning and treadmill interval plans.
library;

class IntervalSegment {
  const IntervalSegment(this.label, this.speed, this.incline, this.seconds);

  final String label;
  final String speed;
  final String incline;
  final int seconds;
}

class IntervalPlan {
  const IntervalPlan({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.segments,
    this.mets = const {},
    this.primaryMetricLabel = 'SPEED',
    this.secondaryMetricLabel = 'INCLINE',
  });

  /// Also the storage key of the timer anchor.
  final String id;
  final String title;
  final String subtitle;
  final String badge;
  final List<IntervalSegment> segments;

  /// MET value per speed/effort label, for the calorie estimate. Empty hides calories.
  final Map<String, double> mets;
  final String primaryMetricLabel;
  final String secondaryMetricLabel;

  int get totalSeconds => segments.fold(0, (a, s) => a + s.seconds);
  int get totalMinutes => (totalSeconds / 60).round();

  /// Start second of segment [i].
  int startOf(int i) => segments.take(i).fold(0, (a, s) => a + s.seconds);

  /// `0:00-2:00`.
  String rangeLabel(int i) => '${_mmss(startOf(i))}-${_mmss(startOf(i) + segments[i].seconds)}';

  /// Index of the segment that is running at [elapsed] seconds.
  int indexAt(int elapsed) {
    var acc = 0;
    for (var i = 0; i < segments.length; i++) {
      acc += segments[i].seconds;
      if (elapsed < acc) return i;
    }
    return segments.length - 1;
  }

  /// Seconds until the current segment ends.
  int leftInSegment(int elapsed) {
    final i = indexAt(elapsed);
    return (startOf(i) + segments[i].seconds - elapsed).clamp(0, segments[i].seconds);
  }

  /// 0..1 through the current segment.
  double segmentProgress(int elapsed) {
    final i = indexAt(elapsed);
    final within = (elapsed - startOf(i)).clamp(0, segments[i].seconds);
    return within / segments[i].seconds;
  }

  /// 0..1 through the whole session.
  double totalProgress(int elapsed) => totalSeconds == 0 ? 0 : (elapsed / totalSeconds).clamp(0.0, 1.0);

  /// Calories so far: MET x 3.5 x kg / 200 per minute.
  int calories(int elapsed, {double bodyKg = 70}) {
    var cal = 0.0;
    final cur = indexAt(elapsed);
    for (var i = 0; i <= cur; i++) {
      final seg = segments[i];
      final met = mets[seg.speed] ?? 3.5;
      final secs = i == cur ? (elapsed - startOf(i)).clamp(0, seg.seconds) : seg.seconds;
      cal += (met * 3.5 * bodyKg / 200) * (secs / 60);
    }
    return cal.round();
  }

  static String _mmss(int s) => '${s ~/ 60}:${(s % 60).toString().padLeft(2, '0')}';
}

const inclineWalk12330Plan = IntervalPlan(
  id: 'incline_12330',
  title: '12-3-30 Incline Walk',
  subtitle: 'Advanced · 26 min climbing plus warm-up and cool-down',
  badge: 'Steep incline',
  mets: {'2.5 mph': 3.3, '3.0 mph': 8.6},
  segments: [
    IntervalSegment('Warm-Up Walk', '2.5 mph', '4%', 120),
    IntervalSegment('Incline Climb · Block 1', '3.0 mph', '12%', 600),
    IntervalSegment('Incline Climb · Block 2', '3.0 mph', '12%', 600),
    IntervalSegment('Incline Climb · Block 3', '3.0 mph', '12%', 360),
    IntervalSegment('Cool-Down Walk', '2.5 mph', '2%', 120),
  ],
);

/// Sat Cardio 2: Brief Low-Impact HIIT (Stationary Bike or Rower).
const hiitCardioPlan = IntervalPlan(
  id: 'hiit_erg',
  title: 'Low-Impact HIIT Intervals',
  subtitle: '8 rounds × 30s hard / 60s easy on bike or rower · VO2max boost',
  badge: 'HIIT',
  primaryMetricLabel: 'EFFORT',
  secondaryMetricLabel: 'TARGET',
  mets: {'Easy Spin': 4.5, 'Hard Effort': 10.5},
  segments: [
    IntervalSegment('Warm-Up Spin', 'Easy Spin', 'RPE 4', 120),
    IntervalSegment('Interval 1 · Hard', 'Hard Effort', '≥85% HR', 30),
    IntervalSegment('Recovery 1', 'Easy Spin', 'RPE 4', 60),
    IntervalSegment('Interval 2 · Hard', 'Hard Effort', '≥85% HR', 30),
    IntervalSegment('Recovery 2', 'Easy Spin', 'RPE 4', 60),
    IntervalSegment('Interval 3 · Hard', 'Hard Effort', '≥85% HR', 30),
    IntervalSegment('Recovery 3', 'Easy Spin', 'RPE 4', 60),
    IntervalSegment('Interval 4 · Hard', 'Hard Effort', '≥85% HR', 30),
    IntervalSegment('Recovery 4', 'Easy Spin', 'RPE 4', 60),
    IntervalSegment('Interval 5 · Hard', 'Hard Effort', '≥85% HR', 30),
    IntervalSegment('Recovery 5', 'Easy Spin', 'RPE 4', 60),
    IntervalSegment('Interval 6 · Hard', 'Hard Effort', '≥85% HR', 30),
    IntervalSegment('Recovery 6', 'Easy Spin', 'RPE 4', 60),
    IntervalSegment('Interval 7 · Hard', 'Hard Effort', '≥85% HR', 30),
    IntervalSegment('Recovery 7', 'Easy Spin', 'RPE 4', 60),
    IntervalSegment('Interval 8 · Hard', 'Hard Effort', '≥85% HR', 30),
    IntervalSegment('Recovery 8', 'Easy Spin', 'RPE 4', 60),
    IntervalSegment('Cool-Down Spin', 'Easy Spin', 'RPE 3', 60),
  ],
);

const briskWalkPlan = IntervalPlan(
  id: 'brisk_10',
  title: 'Brisk Treadmill Walk',
  subtitle: '2 min easy · 10 min brisk · 2 min easy',
  badge: 'Walk only',
  segments: [
    IntervalSegment('Ease in', '3.5 km/h', '0%', 120),
    IntervalSegment('Brisk walk', '5.0 km/h', '1%', 300),
    IntervalSegment('Check your pace', '5.0 km/h', '1%', 300),
    IntervalSegment('Ease out', '3.5 km/h', '0%', 120),
  ],
);

const zone2WalkPlan = IntervalPlan(
  id: 'zone2_walk',
  title: 'Moderate Incline Walk',
  subtitle: '5 min easy · 25 min brisk · 5 min easy',
  badge: 'Moderate',
  segments: [
    IntervalSegment('Warm-up', '3.5 km/h', '0%', 300),
    IntervalSegment('Brisk walk', '4.8 km/h', '1%', 750),
    IntervalSegment('Check your pace', '4.8 km/h', '1%', 750),
    IntervalSegment('Cool-down', '3.5 km/h', '0%', 300),
  ],
);

const intervalWalkPlan = IntervalPlan(
  id: 'treadmill',
  title: 'Interval Walking',
  subtitle: '5 rounds × 1 min brisk / 1 min easy',
  badge: '20 min · Walk',
  segments: [
    IntervalSegment('Warm-up', '3.5 km/h', '0%', 300),
    IntervalSegment('Brisk 1', '5.0 km/h', '1%', 60),
    IntervalSegment('Easy 1', '3.5 km/h', '0%', 60),
    IntervalSegment('Brisk 2', '5.0 km/h', '1%', 60),
    IntervalSegment('Easy 2', '3.5 km/h', '0%', 60),
    IntervalSegment('Brisk 3', '5.0 km/h', '1%', 60),
    IntervalSegment('Easy 3', '3.5 km/h', '0%', 60),
    IntervalSegment('Brisk 4', '5.0 km/h', '1%', 60),
    IntervalSegment('Easy 4', '3.5 km/h', '0%', 60),
    IntervalSegment('Brisk 5', '5.0 km/h', '1%', 60),
    IntervalSegment('Easy 5', '3.5 km/h', '0%', 60),
    IntervalSegment('Cool-down', '3.5 km/h', '0%', 300),
  ],
);

const inclineRunHiitPlan = IntervalPlan(
  id: 'incline_run_hiit',
  title: 'Incline Run HIIT',
  subtitle: 'Advanced · 8 rounds × 45s running / 60s walking',
  badge: '20 min · Run HIIT',
  mets: {'3.0 mph': 3.3, '3.2 mph': 3.8, '3.5 mph': 4.3, '6.5 mph': 12.2},
  segments: [
    IntervalSegment('Warm-Up Walk', '3.5 mph', '2%', 180),
    IntervalSegment('Run Interval 1', '6.5 mph', '5%', 45),
    IntervalSegment('Recovery Walk 1', '3.2 mph', '2%', 60),
    IntervalSegment('Run Interval 2', '6.5 mph', '5%', 45),
    IntervalSegment('Recovery Walk 2', '3.2 mph', '2%', 60),
    IntervalSegment('Run Interval 3', '6.5 mph', '5%', 45),
    IntervalSegment('Recovery Walk 3', '3.2 mph', '2%', 60),
    IntervalSegment('Run Interval 4', '6.5 mph', '5%', 45),
    IntervalSegment('Recovery Walk 4', '3.2 mph', '2%', 60),
    IntervalSegment('Run Interval 5', '6.5 mph', '5%', 45),
    IntervalSegment('Recovery Walk 5', '3.2 mph', '2%', 60),
    IntervalSegment('Run Interval 6', '6.5 mph', '5%', 45),
    IntervalSegment('Recovery Walk 6', '3.2 mph', '2%', 60),
    IntervalSegment('Run Interval 7', '6.5 mph', '5%', 45),
    IntervalSegment('Recovery Walk 7', '3.2 mph', '2%', 60),
    IntervalSegment('Run Interval 8', '6.5 mph', '5%', 45),
    IntervalSegment('Recovery Walk 8', '3.2 mph', '2%', 60),
    IntervalSegment('Cool-Down Walk', '3.0 mph', '1%', 180),
  ],
);

/// 10 min quick run/walk conditioning option (separated from lifting).
const runWalkPlan = IntervalPlan(
  id: 'run_walk',
  title: 'Run/Walk Intervals',
  subtitle: '3 progressive 60s run intervals with incline recovery walks',
  badge: '10 min · Quick',
  mets: {'3.0 mph': 3.3, '3.5 mph': 4.3, '6.0 mph': 9.8, '6.5 mph': 10.5, '7.0 mph': 11.0},
  segments: [
    IntervalSegment('Warm-Up Walk', '3.5 mph', '2%', 120),
    IntervalSegment('Run Interval 1', '6.0 mph', '1%', 60),
    IntervalSegment('Recovery Walk', '3.5 mph', '4%', 90),
    IntervalSegment('Run Interval 2', '6.5 mph', '1%', 60),
    IntervalSegment('Recovery Walk', '3.5 mph', '4%', 90),
    IntervalSegment('Run Interval 3', '7.0 mph', '1%', 60),
    IntervalSegment('Cool-Down Walk', '3.0 mph', '2%', 120),
  ],
);

const allCardioPlans = <IntervalPlan>[
  briskWalkPlan,
  inclineWalk12330Plan,
  inclineRunHiitPlan,
  hiitCardioPlan,
  zone2WalkPlan,
  intervalWalkPlan,
  runWalkPlan,
];
