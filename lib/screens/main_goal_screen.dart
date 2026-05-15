import 'package:flutter/material.dart';
import '../models/user_data.dart';
import 'focus_area_screen.dart';

class MainGoalScreen extends StatefulWidget {
  final UserData userData;
  const MainGoalScreen({super.key, required this.userData});

  @override
  State<MainGoalScreen> createState() => _MainGoalScreenState();
}

class _MainGoalScreenState extends State<MainGoalScreen> {
  String? _selected;

  // Goals list
  final List<Map<String, dynamic>> _goals = [
    {'title': 'Lose Weight', 'icon': Icons.directions_run},
    {'title': 'Build Muscle', 'icon': Icons.fitness_center},
    {'title': 'Keep Fit', 'icon': Icons.monitor_heart},
  ];

  // Ye function ab button click hone par aglay screen par le jaye ga
  void _onContinue() {
    if (_selected == null) return; // Agar kuch select nahi kiya to kuch nahi hoga

    // Data save ho raha hai
    widget.userData.goal = _selected!;
    print("Goal saved: ${widget.userData.goal}");

    // Next screen par janay ka logic
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FocusAreaScreen(userData: widget.userData),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              const Text(
                'STEP 2 OF 6',
                style: TextStyle(
                    color: Color(0xFF39FF14),
                    fontWeight: FontWeight.bold
                ),
              ),
              const SizedBox(height: 48),
              const Text(
                'WHAT IS YOUR MAIN GOAL?',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.w900
                ),
              ),
              const SizedBox(height: 48),
              Expanded(
                child: ListView.builder(
                  itemCount: _goals.length,
                  itemBuilder: (context, index) {
                    final goal = _goals[index];
                    final isSelected = _selected == goal['title'];
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selected = goal['title'] as String;
                        });
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF39FF14).withOpacity(0.1)
                              : const Color(0xFF111827),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF39FF14)
                                : Colors.transparent,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              goal['icon'] as IconData,
                              color: isSelected ? const Color(0xFF39FF14) : Colors.grey,
                            ),
                            const SizedBox(width: 20),
                            Text(
                              goal['title'] as String,
                              style: TextStyle(
                                color: isSelected ? Colors.white : Colors.grey,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      // Button bottom navigation bar mein taake layout issues na hon
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: _selected != null ? const Color(0xFF39FF14) : Colors.grey,
            minimumSize: const Size(double.infinity, 58),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 0,
          ),
          onPressed: _selected != null ? _onContinue : null, // Selection ke baghair click nahi hoga
          child: const Text(
            'CONTINUE',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}