import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_data.dart';
import 'home_workout_screen.dart';

class ProfileScreen extends StatefulWidget {
  final UserData userData;
  const ProfileScreen({super.key, required this.userData});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isSaving = false;
  bool _isSaved = false;

  Future<void> _saveToFirebase() async {
    setState(() => _isSaving = true);
    try {
      // ✅ Note: Ensure toMap() is defined in your UserData model
      await FirebaseFirestore.instance
          .collection('users')
          .add(widget.userData.toMap());

      if (mounted) {
        setState(() {
          _isSaving = false;
          _isSaved = true;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Profile saved successfully!'),
            backgroundColor: Color(0xFFB5F000),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _saveToFirebase();
  }

  @override
  Widget build(BuildContext context) {
    final u = widget.userData;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'YOUR PROFILE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      // ✅ Warning fix: replaced withOpacity with withValues
                      color: const Color(0xFFB5F000).withValues(alpha: 0.1),
                    ),
                    child: const Icon(
                      Icons.person_rounded,
                      color: Color(0xFFB5F000),
                      size: 26,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),
              Text(
                _isSaving
                    ? 'Saving your data...'
                    : _isSaved
                    ? '✅ Data saved successfully!'
                    : 'Your fitness profile',
                style: TextStyle(
                  color: _isSaved
                      ? const Color(0xFFB5F000)
                      : const Color(0xFF6B7280),
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 28),

              // ✅ Null Safety fixes: added '?' and '??' to handle nullable strings
              _buildInfoCard(
                icon: Icons.flag_rounded,
                title: 'Main Goal',
                value: (u.goal?.isEmpty ?? true) ? 'Not set' : u.goal!,
                color: const Color(0xFFB5F000),
              ),
              _buildInfoCard(
                icon: Icons.accessibility_new_rounded,
                title: 'Focus Area',
                value: (u.focusArea?.isEmpty ?? true) ? 'Not set' : u.focusArea!,
                color: const Color(0xFF00BFFF),
              ),
              _buildInfoCard(
                icon: Icons.calendar_today_rounded,
                title: 'Weekly Days',
                value: (u.weeklyDays == null || u.weeklyDays == 0)
                    ? 'Not set'
                    : '${u.weeklyDays} days/week',
                color: const Color(0xFFFF6B35),
              ),
              _buildInfoCard(
                icon: Icons.timer_rounded,
                title: 'Daily Duration',
                value: (u.duration?.isEmpty ?? true) ? 'Not set' : u.duration!,
                color: const Color(0xFF9B59B6),
              ),
              _buildInfoCard(
                icon: Icons.monitor_weight_rounded,
                title: 'Weight',
                value: (u.weight == null || u.weight == 0.0)
                    ? 'Not set'
                    : '${u.weight!.toStringAsFixed(1)} kg',
                color: const Color(0xFFB5F000),
              ),
              _buildInfoCard(
                icon: Icons.height_rounded,
                title: 'Height',
                value: (u.height == null || u.height == 0.0)
                    ? 'Not set'
                    : '${(u.height! ~/ 12)}ft ${(u.height! % 12).toInt()}in',
                color: const Color(0xFF00BFFF),
              ),
              _buildInfoCard(
                icon: Icons.fitness_center_rounded,
                title: 'Push-up Level',
                value: (u.pushupLevel?.isEmpty ?? true) ? 'Not set' : u.pushupLevel!,
                color: const Color(0xFFFF6B35),
              ),

              const SizedBox(height: 32),

              GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const HomeWorkoutScreen(),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 56,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: const LinearGradient(
                      colors: [Color(0xFFB5F000), Color(0xFF00BFFF)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFB5F000).withValues(alpha: 0.3),
                        blurRadius: 16,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.play_arrow_rounded, color: Colors.black, size: 24),
                      SizedBox(width: 8),
                      Text(
                        'START YOUR JOURNEY',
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
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withValues(alpha: 0.1),
              border: Border.all(color: color.withValues(alpha: 0.3)),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}