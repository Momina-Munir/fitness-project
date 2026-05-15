import 'package:flutter/material.dart';

class HomeWorkoutScreen extends StatefulWidget {
  const HomeWorkoutScreen({super.key});

  @override
  State<HomeWorkoutScreen> createState() => _HomeWorkoutScreenState();
}

class _HomeWorkoutScreenState extends State<HomeWorkoutScreen> {
  String _selectedFocus = 'Abs';
  int _currentDay = 11;

  final List<String> _focusAreas = ['Abs', 'Arm', 'Chest', 'Leg'];

  final Map<String, List<Map<String, dynamic>>> _workouts = {
    'Abs': [
      {
        'title': 'Abs Beginner',
        'duration': '15 mins',
        'exercises': 10,
        'stars': 1,
        'color': const Color(0xFF1A2A1A),
        'exerciseList': [
          {'name': 'Crunches', 'duration': '30 sec', 'image': Icons.fitness_center},
          {'name': 'Leg Raises', 'duration': '40 sec', 'image': Icons.accessibility_new},
          {'name': 'Plank', 'duration': '30 sec', 'image': Icons.self_improvement},
          {'name': 'Bicycle Crunches', 'duration': '45 sec', 'image': Icons.directions_bike},
          {'name': 'Mountain Climbers', 'duration': '30 sec', 'image': Icons.terrain},
        ],
      },
      {
        'title': 'Abs Intermediate',
        'duration': '24 mins',
        'exercises': 21,
        'stars': 2,
        'color': const Color(0xFF1A1A2A),
        'exerciseList': [
          {'name': 'V-Ups', 'duration': '40 sec', 'image': Icons.fitness_center},
          {'name': 'Russian Twists', 'duration': '45 sec', 'image': Icons.rotate_right},
          {'name': 'Plank Hold', 'duration': '60 sec', 'image': Icons.self_improvement},
          {'name': 'Flutter Kicks', 'duration': '40 sec', 'image': Icons.sports_martial_arts},
          {'name': 'Sit-Ups', 'duration': '50 sec', 'image': Icons.accessibility_new},
        ],
      },
      {
        'title': 'Abs Advanced',
        'duration': '27 mins',
        'exercises': 21,
        'stars': 3,
        'color': const Color(0xFF2A1A1A),
        'exerciseList': [
          {'name': 'Dragon Flag', 'duration': '45 sec', 'image': Icons.fitness_center},
          {'name': 'L-Sit Hold', 'duration': '30 sec', 'image': Icons.self_improvement},
          {'name': 'Toes to Bar', 'duration': '40 sec', 'image': Icons.sports_gymnastics},
          {'name': 'Ab Wheel Rollout', 'duration': '50 sec', 'image': Icons.radio_button_unchecked},
          {'name': 'Hollow Body Hold', 'duration': '60 sec', 'image': Icons.accessibility_new},
        ],
      },
    ],
    'Arm': [
      {
        'title': 'Arm Beginner',
        'duration': '12 mins',
        'exercises': 8,
        'stars': 1,
        'color': const Color(0xFF1A2A1A),
        'exerciseList': [
          {'name': 'Bicep Curls', 'duration': '30 sec', 'image': Icons.fitness_center},
          {'name': 'Tricep Dips', 'duration': '40 sec', 'image': Icons.accessibility_new},
          {'name': 'Push-Ups', 'duration': '30 sec', 'image': Icons.sports_martial_arts},
        ],
      },
      {
        'title': 'Arm Intermediate',
        'duration': '20 mins',
        'exercises': 15,
        'stars': 2,
        'color': const Color(0xFF1A1A2A),
        'exerciseList': [
          {'name': 'Hammer Curls', 'duration': '40 sec', 'image': Icons.fitness_center},
          {'name': 'Diamond Push-Ups', 'duration': '45 sec', 'image': Icons.sports_martial_arts},
          {'name': 'Skull Crushers', 'duration': '40 sec', 'image': Icons.self_improvement},
        ],
      },
    ],
    'Chest': [
      {
        'title': 'Chest Beginner',
        'duration': '18 mins',
        'exercises': 12,
        'stars': 1,
        'color': const Color(0xFF1A2A1A),
        'exerciseList': [
          {'name': 'Push-Ups', 'duration': '40 sec', 'image': Icons.fitness_center},
          {'name': 'Wide Push-Ups', 'duration': '40 sec', 'image': Icons.sports_martial_arts},
          {'name': 'Chest Squeeze', 'duration': '30 sec', 'image': Icons.self_improvement},
        ],
      },
      {
        'title': 'Chest Advanced',
        'duration': '30 mins',
        'exercises': 25,
        'stars': 3,
        'color': const Color(0xFF2A1A1A),
        'exerciseList': [
          {'name': 'Archer Push-Ups', 'duration': '50 sec', 'image': Icons.fitness_center},
          {'name': 'Clap Push-Ups', 'duration': '40 sec', 'image': Icons.sports_martial_arts},
          {'name': 'Decline Push-Ups', 'duration': '45 sec', 'image': Icons.self_improvement},
        ],
      },
    ],
    'Leg': [
      {
        'title': 'Leg Beginner',
        'duration': '20 mins',
        'exercises': 14,
        'stars': 1,
        'color': const Color(0xFF1A2A1A),
        'exerciseList': [
          {'name': 'Squats', 'duration': '40 sec', 'image': Icons.fitness_center},
          {'name': 'Lunges', 'duration': '40 sec', 'image': Icons.directions_walk},
          {'name': 'Calf Raises', 'duration': '30 sec', 'image': Icons.accessibility_new},
        ],
      },
      {
        'title': 'Leg Intermediate',
        'duration': '28 mins',
        'exercises': 20,
        'stars': 2,
        'color': const Color(0xFF1A1A2A),
        'exerciseList': [
          {'name': 'Jump Squats', 'duration': '40 sec', 'image': Icons.fitness_center},
          {'name': 'Bulgarian Split Squat', 'duration': '45 sec', 'image': Icons.sports_martial_arts},
          {'name': 'Wall Sit', 'duration': '60 sec', 'image': Icons.self_improvement},
        ],
      },
      {
        'title': 'Leg Advanced',
        'duration': '35 mins',
        'exercises': 28,
        'stars': 3,
        'color': const Color(0xFF2A1A1A),
        'exerciseList': [
          {'name': 'Pistol Squats', 'duration': '40 sec', 'image': Icons.fitness_center},
          {'name': 'Box Jumps', 'duration': '45 sec', 'image': Icons.terrain},
          {'name': 'Nordic Curls', 'duration': '50 sec', 'image': Icons.accessibility_new},
        ],
      },
    ],
  };

  final List<int> _weekDays = [10, 11, 12, 13, 14, 15, 16];

  // ✅ NAYA — Bottom Sheet function
  void _showWorkoutSheet(Map<String, dynamic> workout) {
    final List<dynamic> exerciseList = workout['exerciseList'];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.75,
          decoration: const BoxDecoration(
            color: Color(0xFF111827),
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              // Handle bar
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFF374151),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          workout['title'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${workout['duration']} • ${workout['exercises']} Exercises',
                          style: const TextStyle(
                            color: Color(0xFF6B7280),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: List.generate(
                            workout['stars'],
                                (i) => const Padding(
                              padding: EdgeInsets.only(right: 3),
                              child: Icon(
                                Icons.star_rounded,
                                color: Color(0xFFB5F000),
                                size: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Close button
                    GestureDetector(
                      onTap: () => Navigator.pop(ctx),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF1F2937),
                        ),
                        child: const Icon(
                          Icons.close_rounded,
                          color: Colors.white54,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              const Divider(color: Colors.white10, height: 1),
              const SizedBox(height: 8),

              // Exercise List
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 8),
                  itemCount: exerciseList.length,
                  itemBuilder: (ctx, i) {
                    final ex = exerciseList[i];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A2337),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Row(
                        children: [
                          // Icon/Image
                          Container(
                            width: 56,
                            height: 56,
                            decoration: BoxDecoration(
                              color: const Color(0xFFB5F000).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: const Color(0xFFB5F000).withOpacity(0.2),
                              ),
                            ),
                            child: Icon(
                              ex['image'] as IconData,
                              color: const Color(0xFFB5F000),
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 14),

                          // Name + Duration
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  ex['name'],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.timer_outlined,
                                      color: Color(0xFF6B7280),
                                      size: 14,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      ex['duration'],
                                      style: const TextStyle(
                                        color: Color(0xFF6B7280),
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Number badge
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFFB5F000).withOpacity(0.1),
                              border: Border.all(
                                color: const Color(0xFFB5F000).withOpacity(0.3),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                '${i + 1}',
                                style: const TextStyle(
                                  color: Color(0xFFB5F000),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // START WORKOUT button
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                child: GestureDetector(
                  onTap: () => Navigator.pop(ctx),
                  child: Container(
                    width: double.infinity,
                    height: 54,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: const Color(0xFFB5F000),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFB5F000).withOpacity(0.3),
                          blurRadius: 16,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.play_arrow_rounded,
                            color: Colors.black, size: 24),
                        SizedBox(width: 8),
                        Text(
                          'START WORKOUT',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final workouts = _workouts[_selectedFocus] ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: SafeArea(
        child: Column(
          children: [
            // ── Top Bar ──────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'HOME WORKOUT',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                    ),
                  ),
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.red.withOpacity(0.15),
                    ),
                    child: const Icon(
                      Icons.local_fire_department_rounded,
                      color: Colors.red,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ── Weekly Goal Card ──────────────────────────────────
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: const Color(0xFF111827),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Weekly Goal',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const Text(
                                '0/4',
                                style: TextStyle(
                                  color: Color(0xFFB5F000),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: _weekDays.map((day) {
                              final isSelected = day == _currentDay;
                              return GestureDetector(
                                onTap: () =>
                                    setState(() => _currentDay = day),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isSelected
                                        ? const Color(0xFFB5F000)
                                        : Colors.transparent,
                                    border: Border.all(
                                      color: isSelected
                                          ? const Color(0xFFB5F000)
                                          : Colors.white12,
                                      width: 1,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      '$day',
                                      style: TextStyle(
                                        color: isSelected
                                            ? Colors.black
                                            : Colors.white54,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),

                          const SizedBox(height: 16),

                          Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: const Color(0xFFB5F000)
                                      .withOpacity(0.1),
                                ),
                                child: const Icon(
                                  Icons.directions_run_rounded,
                                  color: Color(0xFFB5F000),
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Every step forward counts.',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    'Continue your journey!',
                                    style: TextStyle(
                                      color: Color(0xFF6B7280),
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    const Text(
                      'Body Focus',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 14),

                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _focusAreas.map((area) {
                          final isSelected = _selectedFocus == area;
                          return GestureDetector(
                            onTap: () =>
                                setState(() => _selectedFocus = area),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.only(right: 10),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 9),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: isSelected
                                    ? const Color(0xFFB5F000)
                                    : Colors.transparent,
                                border: Border.all(
                                  color: isSelected
                                      ? const Color(0xFFB5F000)
                                      : Colors.white24,
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                area,
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.black
                                      : Colors.white60,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // ✅ onTap mein _showWorkoutSheet call ho raha hai
                    ...workouts.map((workout) {
                      return GestureDetector(
                        onTap: () => _showWorkoutSheet(workout),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 14),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: const Color(0xFF111827),
                            border: Border.all(color: Colors.white10),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(16),
                                  bottomLeft: Radius.circular(16),
                                ),
                                child: Container(
                                  width: 90,
                                  height: 90,
                                  color: workout['color'],
                                  child: const Icon(
                                    Icons.fitness_center_rounded,
                                    color: Colors.white24,
                                    size: 36,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 14),
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        workout['title'],
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 5),
                                      Text(
                                        '${workout['duration']} • ${workout['exercises']} Exercises',
                                        style: const TextStyle(
                                          color: Color(0xFF6B7280),
                                          fontSize: 12,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: List.generate(
                                          workout['stars'],
                                              (i) => const Padding(
                                            padding:
                                            EdgeInsets.only(right: 3),
                                            child: Icon(
                                              Icons.star_rounded,
                                              color: Color(0xFFB5F000),
                                              size: 14,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const Padding(
                                padding: EdgeInsets.only(right: 14),
                                child: Icon(
                                  Icons.chevron_right_rounded,
                                  color: Colors.white24,
                                  size: 22,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // ── Bottom Nav Bar ────────────────────────────────────────────
            Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
              decoration: const BoxDecoration(
                color: Color(0xFF111827),
                border: Border(top: BorderSide(color: Colors.white10)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildNavItem(Icons.home_rounded, 'Home', true),
                  _buildNavItem(Icons.bar_chart_rounded, 'Progress', false),
                  _buildNavItem(Icons.search_rounded, 'Explore', false),
                  _buildNavItem(
                      Icons.person_outline_rounded, 'Profile', false),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isActive ? const Color(0xFFB5F000) : Colors.white30,
          size: 24,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: isActive ? const Color(0xFFB5F000) : Colors.white30,
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}