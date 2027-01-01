import 'sessions.dart';

const _groups = <String, List<String>>{
  'Glutes': [
    'Barbell Glute Bridge',
    'Barbell Hip Thrust',
    'Cable Pull-Through',
    'Smith Hip Thrust',
    'Cable Standing Hip Extension',
    'Dumbbell Step-Up',
    'Single-Leg Barbell Hip Thrust',
    'Dumbbell Reverse Lunge',
  ],
  'Hamstrings & glutes': [
    'Barbell Romanian Deadlift',
    'Dumbbell Romanian Deadlift',
    'Dumbbell Stiff-Leg Deadlift',
    '45° Back Extension',
    'Cable Pull-Through',
  ],
  'Quads & glutes': [
    '45° Leg Press',
    'Dumbbell Goblet Squat',
    'Hack Squat Machine',
    'Front Squat',
    'High-Bar Barbell Back Squat',
    'Smith Machine Squat',
    'Paused Back Squat',
    'Dumbbell Bulgarian Split Squat',
    'Dumbbell Reverse Lunge',
  ],
  'Single-leg strength': [
    'Dumbbell Step-Up',
    'Barbell Step-Up',
    'Dumbbell Bulgarian Split Squat',
    'Dumbbell Reverse Lunge',
    'Walking Dumbbell Lunge',
    'Curtsey Squat',
  ],
  'Inner thighs': ['Seated Hip Adduction Machine', 'Barbell Sumo Deadlift'],
  'Quads': [
    'Seated Leg Extension',
    'Single-Leg Extension',
    '45° Leg Press',
    'Dumbbell Goblet Squat',
    'Hack Squat Machine',
  ],
  'Hamstrings': [
    'Prone Lying Leg Curl',
    'Seated Leg Curl Machine',
    'Dumbbell Romanian Deadlift',
    'Barbell Romanian Deadlift',
  ],
  'Outer hips': ['Seated Hip Abduction Machine', 'Side Bridge Hip Abduction'],
  'Calves': [
    'Standing Calf Raise',
    'Single-Leg Standing Dumbbell Calf Raise',
    'Standing Machine Calf Raise',
    'Smith-Machine Standing Calf Raise',
    'Straight-Knee Leg Press Calf Raise',
  ],
  'Upper chest': [
    '15° Low-Incline Dumbbell Bench Press',
    '30° Incline Barbell Bench Press',
    '30° Incline Dumbbell Press',
    'Low-Incline Smith Machine Press',
    'Feet-Elevated Push-Up',
    'Seated Cable Chest Fly (Low-to-High)',
  ],
  'Chest press': [
    'Flat Dumbbell Bench Press',
    'Flat Barbell Bench Press',
    'Converging Machine Chest Press',
    'Deep Push-Up',
    'Feet-Elevated Push-Up',
    'Weighted Chest Dip',
    '30° Incline Dumbbell Press',
  ],
  'Chest fly': [
    'Horizontal Cable Fly',
    'Pec Deck Machine Fly',
    'Bent-Forward Cable Crossover',
    'Seated Cable Chest Fly (Low-to-High)',
    'Converging Machine Chest Press',
  ],
  'Triceps': [
    'Cable Rope Triceps Pushdown',
    'Single-Arm Cable Triceps Extension',
    'Overhead Cable Rope Triceps Extension',
    'Incline Dumbbell Overhead Extension',
    'Seated EZ-Bar Overhead French Press',
    'Single-Arm Overhead Cable Triceps Extension',
    'Close-Grip Barbell Bench Press',
  ],
  'Biceps': [
    '45° Incline Dumbbell Curl',
    'Bayesian Behind-the-Back Cable Curl',
    'Cable Preacher Curl',
    'EZ-Bar Preacher Curl',
    'Machine Preacher Curl',
    'Alternating Dumbbell Hammer Curl',
    'Seated Incline Hammer Curl',
  ],
  'Vertical pull': [
    'Neutral-Grip Lat Pulldown',
    'Close-Grip V-Bar Lat Pulldown',
    'Single-Arm Cable Lat Pulldown',
    'Wide-Pronated Lat Pulldown',
    'Supinated Lat Pulldown',
    'Assisted Pull-Up',
    'Weighted Pull-Up',
    'Weighted Chin-Up',
  ],
  'Lats': [
    'Straight-Arm Cable Lat Pullover',
    'Single-Arm Cable Lat Pulldown',
    'Neutral-Grip Lat Pulldown',
    'Single-Arm Dumbbell Row',
  ],
  'Back rows': [
    'Chest-Supported Dumbbell Row',
    'Seated Cable Row (Neutral Handle)',
    'Chest-Supported Plate-Loaded Row',
    'Chest-Supported T-Bar Row',
    'Incline Bench Dumbbell Row',
    'Single-Arm Dumbbell Row',
    'Bent-Over Barbell Row',
    'Wide-Grip Seated Cable Row',
  ],
  'Rear delts': [
    'Dual-Cable Rear Delt Reverse Fly',
    'Incline Bench Chest-Supported Rear Fly',
    'Machine Reverse Pec Deck Fly',
    'High-Pulley Cable Rope Face Pull',
  ],
  'Side delts': [
    'Standing Dumbbell Lateral Raise',
    'Standing Cable Lateral Raise',
    'Machine Lateral Raise',
    'Leaning Cable Lateral Raise',
    'Leaning Dumbbell Lateral Raise',
    'Single-Arm Cable Lateral Raise',
    'Dual-Cable Cross-Body Lateral Raise',
  ],
  'Shoulder press': [
    'Seated Dumbbell Overhead Press',
    'Seated Machine Shoulder Press',
    'Standing Barbell Overhead Press',
    'Single-Arm Dumbbell Overhead Press',
  ],
  'Core stability': ['Dead Bug', 'Weighted Front Plank', 'Kneeling Ab Wheel Rollout', 'Cable Pallof Press'],
  'Abdominals': [
    'Hanging Knee Raise',
    'Hanging Leg Raise',
    'Kneeling Rope Cable Crunch',
    'Weighted Decline Bench Crunch',
  ],
  'Obliques': ['Cable Torso Rotation', 'Cable Pallof Press', 'Side Bridge Hip Abduction'],
};

final _catalog = <String, WorkoutExercise>{
  for (final session in workoutSessions.reversed)
    for (final ex in session.exercises.reversed)
      if (!ex.isCardio && ex.finisher == null && session.week != 5) ex.name: ex,
};

Map<String, String> alternatives(String original) {
  final result = <String, String>{};
  for (final group in _groups.entries) {
    if (!group.value.contains(original)) continue;
    for (final name in group.value) {
      if (name != original && _catalog.containsKey(name)) result.putIfAbsent(name, () => group.key);
    }
  }
  return result;
}

WorkoutExercise substitute(WorkoutExercise slot, String name) {
  final ex = _catalog[name]!;
  return WorkoutExercise(
    name: name,
    sets: slot.sets,
    reps: ex.reps,
    rir: slot.rir,
    restSeconds: slot.restSeconds,
    restLabel: slot.restLabel,
    pair: slot.pair,
    cue: ex.cue,
  );
}
