import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/user_data.dart'; // Is line ko check karein ke path sahi ho
import 'main_goal_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late AnimationController _ringController;

  late Animation<double> _pulseAnim;
  late Animation<double> _fadeAnim;
  late Animation<Offset> _slideAnim;
  late Animation<double> _ringAnim;

  @override
  void initState() {
    super.initState();

    _pulseController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1800))..repeat(reverse: true);
    _fadeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));
    _slideController = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _ringController = AnimationController(vsync: this, duration: const Duration(milliseconds: 2400))..repeat();

    _pulseAnim = Tween<double>(begin: 0.92, end: 1.06).animate(CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut));
    _fadeAnim = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _fadeController, curve: Curves.easeOut));
    _slideAnim = Tween<Offset>(begin: const Offset(0, 0.35), end: Offset.zero).animate(CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic));
    _ringAnim = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(parent: _ringController, curve: Curves.linear));

    Future.delayed(const Duration(milliseconds: 200), () {
      _fadeController.forward();
      _slideController.forward();
    });

    Future.delayed(const Duration(milliseconds: 3500), () {
      if (mounted) {
        final newUser = UserData();
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => GenderSelectionScreen(userData: newUser)),
        );
      }
    });
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _fadeController.dispose();
    _slideController.dispose();
    _ringController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: Stack(
        children: [
          CustomPaint(size: Size.infinite, painter: _GridPainter()),
          Center(
            child: AnimatedBuilder(
              animation: _ringAnim,
              builder: (_, __) => Transform.rotate(
                angle: _ringAnim.value * 2 * math.pi,
                child: Container(
                  width: 260, height: 260,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF39FF14).withValues(alpha: 0.12), width: 1),
                  ),
                  child: CustomPaint(painter: _ArcPainter()),
                ),
              ),
            ),
          ),
          FadeTransition(
            opacity: _fadeAnim,
            child: SlideTransition(
              position: _slideAnim,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ScaleTransition(
                      scale: _pulseAnim,
                      child: Container(
                        width: 110, height: 110,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF111827),
                          border: Border.all(color: const Color(0xFF39FF14), width: 2),
                          boxShadow: [BoxShadow(color: const Color(0xFF39FF14).withValues(alpha: 0.30), blurRadius: 32)],
                        ),
                        child: const Icon(Icons.fitness_center_rounded, color: Color(0xFF39FF14), size: 48),
                      ),
                    ),
                    const SizedBox(height: 36),
                    const Text('FIT', style: TextStyle(fontSize: 52, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 10)),
                    const Text('FORGE', style: TextStyle(fontSize: 52, fontWeight: FontWeight.w900, color: Color(0xFF39FF14), letterSpacing: 10)),
                    const SizedBox(height: 64),
                    const CircularProgressIndicator(color: Color(0xFF39FF14)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── GENDER SELECTION SCREEN ──
class GenderSelectionScreen extends StatefulWidget {
  final UserData userData;
  const GenderSelectionScreen({super.key, required this.userData});

  @override
  State<GenderSelectionScreen> createState() => _GenderSelectionScreenState();
}

class _GenderSelectionScreenState extends State<GenderSelectionScreen> {
  String? _selected;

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
              const Text('STEP 1 OF 6', style: TextStyle(color: Color(0xFF39FF14), fontWeight: FontWeight.bold)),
              const SizedBox(height: 48),
              const Text('SELECT GENDER', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900)),
              const SizedBox(height: 48),
              Row(
                children: [
                  Expanded(child: _GenderCard(label: 'MALE', icon: Icons.male, isSelected: _selected == 'male', onTap: () => setState(() => _selected = 'male'))),
                  const SizedBox(width: 16),
                  Expanded(child: _GenderCard(label: 'FEMALE', icon: Icons.female, isSelected: _selected == 'female', onTap: () => setState(() => _selected = 'female'))),
                ],
              ),
              const Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: _selected != null ? const Color(0xFF39FF14) : Colors.grey,
                  minimumSize: const Size(double.infinity, 58),
                ),
                onPressed: _selected != null ? () {
                  widget.userData.gender = _selected;
                  Navigator.push(context, MaterialPageRoute(builder: (_) => MainGoalScreen(userData: widget.userData)));
                } : null,
                child: const Text('CONTINUE', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _GenderCard extends StatelessWidget {
  final String label; final IconData icon; final bool isSelected; final VoidCallback onTap;
  const _GenderCard({required this.label, required this.icon, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF39FF14).withValues(alpha: 0.1) : const Color(0xFF111827),
          border: Border.all(color: isSelected ? const Color(0xFF39FF14) : Colors.transparent),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: isSelected ? const Color(0xFF39FF14) : Colors.grey),
            Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.grey)),
          ],
        ),
      ),
    );
  }
}

// ── PAINTERS ──
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF39FF14).withValues(alpha: 0.03);
    for (double i = 0; i < size.width; i += 40) { canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint); }
    for (double i = 0; i < size.height; i += 40) { canvas.drawLine(Offset(0, i), Offset(size.width, i), paint); }
  }
  @override bool shouldRepaint(CustomPainter old) => false;
}

class _ArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF39FF14).withValues(alpha: 0.6)..style = PaintingStyle.stroke..strokeWidth = 2;
    canvas.drawArc(Rect.fromLTWH(0, 0, size.width, size.height), 0, 2, false, paint);
  }
  @override bool shouldRepaint(CustomPainter old) => false;
}