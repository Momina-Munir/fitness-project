import 'package:flutter/material.dart';
import '../models/user_data.dart';
import 'profile_screen.dart';

class PushupScreen extends StatefulWidget {
  final UserData userData;
  const PushupScreen({super.key, required this.userData});

  @override
  State<PushupScreen> createState() => _PushupScreenState();
}

class _PushupScreenState extends State<PushupScreen>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = -1;

  late AnimationController _fadeCtrl;
  late Animation<double> _fadeAnim;

  final List<Map<String, String>> _exercises = [
    {'name': 'Push-ups', 'range': '3-5', 'level': 'Beginner'},
    {'name': 'Push-ups', 'range': '5-10', 'level': 'Intermediate'},
    {'name': 'Push-ups', 'range': 'At least 10', 'level': 'Advanced'},
  ];

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOut);
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    super.dispose();
  }

  void _showAddExerciseDialog() {
    final nameCtrl = TextEditingController();
    final rangeCtrl = TextEditingController();
    String selectedLevel = 'Beginner';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF111827),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 24,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 32,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                  const SizedBox(height: 20),
                  const Text(
                    'Add New Exercise',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text('Exercise Name',
                      style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 13)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: nameCtrl,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'e.g. Squats, Sit-ups',
                      hintStyle: const TextStyle(color: Color(0xFF4B5563)),
                      filled: true,
                      fillColor: const Color(0xFF1F2937),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                            color: Color(0xFFB5F000), width: 1.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text('Rep Range',
                      style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 13)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: rangeCtrl,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'e.g. 10-15, At least 20',
                      hintStyle: const TextStyle(color: Color(0xFF4B5563)),
                      filled: true,
                      fillColor: const Color(0xFF1F2937),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                            color: Color(0xFFB5F000), width: 1.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text('Level',
                      style: TextStyle(color: Color(0xFF9CA3AF), fontSize: 13)),
                  const SizedBox(height: 8),
                  Row(
                    children: ['Beginner', 'Intermediate', 'Advanced']
                        .map((level) {
                      final isSelected = selectedLevel == level;
                      return GestureDetector(
                        onTap: () =>
                            setModalState(() => selectedLevel = level),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: isSelected
                                ? const Color(0xFFB5F000)
                                : const Color(0xFF1F2937),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFFB5F000)
                                  : const Color(0xFF374151),
                            ),
                          ),
                          child: Text(
                            level,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.black
                                  : const Color(0xFF9CA3AF),
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  GestureDetector(
                    onTap: () {
                      if (nameCtrl.text.trim().isEmpty ||
                          rangeCtrl.text.trim().isEmpty) {
                        return;
                      }
                      setState(() {
                        _exercises.add({
                          'name': nameCtrl.text.trim(),
                          'range': rangeCtrl.text.trim(),
                          'level': selectedLevel,
                        });
                        _selectedIndex = -1;
                      });
                      Navigator.pop(ctx);
                    },
                    child: Container(
                      width: double.infinity,
                      height: 52,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: const Color(0xFFB5F000),
                      ),
                      child: const Center(
                        child: Text(
                          'ADD EXERCISE',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _deleteExercise(int index) {
    setState(() {
      _exercises.removeAt(index);
      if (_selectedIndex == index) {
        _selectedIndex = -1;
      } else if (_selectedIndex > index) {
        _selectedIndex--;
      }
    });
  }

  // ✅ ProfileScreen par navigate karta hai UserData ke saath
  void _onFinish() {
    if (_selectedIndex == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select an option first!'),
          backgroundColor: Color(0xFFB5F000),
        ),
      );
      return;
    }

    // ✅ pushupLevel UserData mein save karo
    widget.userData.pushupLevel =
    '${_exercises[_selectedIndex]['range']} ${_exercises[_selectedIndex]['name']} — ${_exercises[_selectedIndex]['level']}';

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ProfileScreen(userData: widget.userData),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnim,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.chevron_left_rounded,
                        color: Color(0xFF9CA3AF),
                        size: 28,
                      ),
                    ),
                    GestureDetector(
                      onTap: _showAddExerciseDialog,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: const Color(0xFFB5F000).withOpacity(0.1),
                          border: Border.all(
                            color: const Color(0xFFB5F000).withOpacity(0.5),
                            width: 1.2,
                          ),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.add_rounded,
                                color: Color(0xFFB5F000), size: 18),
                            SizedBox(width: 4),
                            Text(
                              'Add Exercise',
                              style: TextStyle(
                                color: Color(0xFFB5F000),
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'STEP 6 OF 8',
                        style: TextStyle(
                          color: Color(0xFFB5F000),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'HOW MANY PUSH-UPS\nCAN YOU DO?',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.5,
                          height: 1.2,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Select your level or add more exercises',
                        style:
                        TextStyle(color: Color(0xFF6B7280), fontSize: 13),
                      ),
                      const SizedBox(height: 28),

                      ..._exercises.asMap().entries.map((entry) {
                        final i = entry.key;
                        final ex = entry.value;
                        final isSelected = _selectedIndex == i;

                        return Dismissible(
                          key: ValueKey('$i-${ex['name']}'),
                          direction: DismissDirection.endToStart,
                          onDismissed: (_) => _deleteExercise(i),
                          background: Container(
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.only(right: 20),
                            margin: const EdgeInsets.only(bottom: 14),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: Colors.red.withOpacity(0.2),
                            ),
                            child: const Icon(Icons.delete_rounded,
                                color: Colors.red, size: 22),
                          ),
                          child: GestureDetector(
                            onTap: () => setState(() => _selectedIndex = i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.only(bottom: 14),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 18),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: isSelected
                                    ? const Color(0xFFB5F000).withOpacity(0.08)
                                    : const Color(0xFF111827),
                                border: Border.all(
                                  color: isSelected
                                      ? const Color(0xFFB5F000)
                                      : const Color(0xFF1F2937),
                                  width: isSelected ? 1.5 : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Column(
                                    children: List.generate(3, (j) {
                                      return Container(
                                        margin:
                                        const EdgeInsets.only(bottom: 3),
                                        width: 5,
                                        height: 5,
                                        decoration: BoxDecoration(
                                          color: isSelected
                                              ? const Color(0xFFB5F000)
                                              : const Color(0xFF4B5563),
                                          borderRadius:
                                          BorderRadius.circular(1),
                                        ),
                                      );
                                    }),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${ex['range']} ${ex['name']}',
                                          style: TextStyle(
                                            color: isSelected
                                                ? const Color(0xFFB5F000)
                                                : Colors.white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          ex['level']!,
                                          style: TextStyle(
                                            color: isSelected
                                                ? const Color(0xFFB5F000)
                                                .withOpacity(0.7)
                                                : const Color(0xFF6B7280),
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () => _deleteExercise(i),
                                    child: Container(
                                      padding: const EdgeInsets.all(6),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: Colors.red.withOpacity(0.1),
                                      ),
                                      child: const Icon(
                                        Icons.delete_outline_rounded,
                                        color: Colors.red,
                                        size: 18,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  if (isSelected)
                                    const Icon(
                                      Icons.check_circle_rounded,
                                      color: Color(0xFFB5F000),
                                      size: 22,
                                    ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }).toList(),

                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                child: GestureDetector(
                  onTap: _onFinish,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: double.infinity,
                    height: 56,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: _selectedIndex != -1
                          ? const Color(0xFFB5F000)
                          : const Color(0xFF1F2937),
                      boxShadow: _selectedIndex != -1
                          ? [
                        BoxShadow(
                          color: const Color(0xFFB5F000).withOpacity(0.3),
                          blurRadius: 20,
                          spreadRadius: 2,
                        )
                      ]
                          : null,
                    ),
                    child: Center(
                      child: Text(
                        'FINISH SETUP',
                        style: TextStyle(
                          color: _selectedIndex != -1
                              ? Colors.black
                              : const Color(0xFF4B5563),
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}