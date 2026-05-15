import 'package:flutter/material.dart';
import '../models/user_data.dart';
import 'user_detail_screen.dart';

class WeeklyGoalScreen extends StatefulWidget {
  final UserData userData;

  const WeeklyGoalScreen({
    super.key,
    required this.userData,
  });

  @override
  State<WeeklyGoalScreen> createState() => _WeeklyGoalScreenState();
}

class _WeeklyGoalScreenState extends State<WeeklyGoalScreen>
    with SingleTickerProviderStateMixin {
  int _selectedDays = 5;
  String _selectedDuration = '30 MINUTES';
  bool _dropdownOpen = false;

  late AnimationController _fadeCtrl;
  late Animation<double> _fadeAnim;

  final List<String> _durations = [
    '15 MINUTES',
    '20 MINUTES',
    '30 MINUTES',
    '45 MINUTES',
    '60 MINUTES',
    '90 MINUTES',
  ];

  final List<String> _dayLabels = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

  int get _minutesPerDay {
    return int.parse(_selectedDuration.split(' ')[0]);
  }

  int get _totalMinutes => _selectedDays * _minutesPerDay;

  String get _totalTimeLabel {
    final h = _totalMinutes ~/ 60;
    final m = _totalMinutes % 60;
    if (h == 0) return '${m}m';
    if (m == 0) return '${h}h';
    return '${h}h ${m}m';
  }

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

  // ✅ weeklyDays + duration save karke UserDetailsScreen par jaata hai
  void _onContinue() {
    widget.userData.weeklyDays = _selectedDays;
    widget.userData.duration = _selectedDuration;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => UserDetailsScreen(
          userData: widget.userData,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D1A),
      body: FadeTransition(
        opacity: _fadeAnim,
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),

                      Row(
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
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: const Color(0xFFFF6B35).withOpacity(0.15),
                              border: Border.all(
                                color: const Color(0xFFFF6B35).withOpacity(0.5),
                                width: 1.2,
                              ),
                            ),
                            child: const Icon(
                              Icons.track_changes_rounded,
                              color: Color(0xFFFF6B35),
                              size: 20,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'STEP 3 OF 4',
                        style: TextStyle(
                          color: Color(0xFFFF6B35),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2.5,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Row(
                        children: List.generate(4, (i) {
                          final isActive = i <= 2;
                          return Container(
                            margin: const EdgeInsets.only(right: 6),
                            width: 10,
                            height: 10,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isActive
                                  ? (i == 2
                                  ? const Color(0xFFFF6B35)
                                  : const Color(0xFFFF6B35)
                                  .withOpacity(0.5))
                                  : Colors.transparent,
                              border: Border.all(
                                color: isActive
                                    ? const Color(0xFFFF6B35)
                                    : const Color(0xFF374151),
                                width: 1.5,
                              ),
                            ),
                          );
                        }),
                      ),

                      const SizedBox(height: 24),

                      RichText(
                        text: const TextSpan(
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.2,
                            height: 1.1,
                          ),
                          children: [
                            TextSpan(
                              text: 'WEEKLY ',
                              style: TextStyle(color: Colors.white),
                            ),
                            TextSpan(
                              text: 'GOAL',
                              style: TextStyle(color: Color(0xFFFF6B35)),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'Set your weekly target and\nstay consistent to achieve it.',
                        style: TextStyle(
                          color: Color(0xFF6B7280),
                          fontSize: 13.5,
                          height: 1.55,
                        ),
                      ),

                      const SizedBox(height: 28),

                      // ── Days Selector Card ─────────────────────────────
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          color: const Color(0xFF141428),
                          border: Border.all(
                            color: const Color(0xFF1F2937),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Select your weekly target',
                              style: TextStyle(
                                color: Color(0xFF9CA3AF),
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 16),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: _dayLabels.map((d) {
                                return Text(
                                  d,
                                  style: const TextStyle(
                                    color: Color(0xFF6B7280),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.5,
                                  ),
                                );
                              }).toList(),
                            ),

                            const SizedBox(height: 12),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: List.generate(7, (i) {
                                final day = i + 1;
                                final isSelected = day == _selectedDays;
                                return GestureDetector(
                                  onTap: () =>
                                      setState(() => _selectedDays = day),
                                  child: AnimatedContainer(
                                    duration:
                                    const Duration(milliseconds: 200),
                                    width: 36,
                                    height: 36,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      gradient: isSelected
                                          ? const LinearGradient(
                                        colors: [
                                          Color(0xFFFF6B35),
                                          Color(0xFFFF3D7F),
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      )
                                          : null,
                                      color: isSelected
                                          ? null
                                          : Colors.transparent,
                                      boxShadow: isSelected
                                          ? [
                                        BoxShadow(
                                          color: const Color(0xFFFF6B35)
                                              .withOpacity(0.4),
                                          blurRadius: 12,
                                          spreadRadius: 1,
                                        )
                                      ]
                                          : null,
                                    ),
                                    child: Center(
                                      child: Text(
                                        '$day',
                                        style: TextStyle(
                                          color: isSelected
                                              ? Colors.white
                                              : const Color(0xFF9CA3AF),
                                          fontSize: 15,
                                          fontWeight: isSelected
                                              ? FontWeight.w800
                                              : FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // ── Duration Dropdown Card ─────────────────────────
                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          color: const Color(0xFF141428),
                          border: Border.all(
                            color: const Color(0xFF1F2937),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Your goal for each day',
                              style: TextStyle(
                                color: Color(0xFF9CA3AF),
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 12),

                            GestureDetector(
                              onTap: () => setState(
                                      () => _dropdownOpen = !_dropdownOpen),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 18, vertical: 14),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: const Color(0xFF1A1A2E),
                                  border: Border.all(
                                    color: _dropdownOpen
                                        ? const Color(0xFFFF6B35)
                                        .withOpacity(0.5)
                                        : const Color(0xFF374151),
                                    width: 1.2,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _selectedDuration,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                    AnimatedRotation(
                                      turns: _dropdownOpen ? 0.5 : 0,
                                      duration:
                                      const Duration(milliseconds: 200),
                                      child: const Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        color: Color(0xFF9CA3AF),
                                        size: 22,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            AnimatedCrossFade(
                              duration: const Duration(milliseconds: 200),
                              crossFadeState: _dropdownOpen
                                  ? CrossFadeState.showSecond
                                  : CrossFadeState.showFirst,
                              firstChild: const SizedBox.shrink(),
                              secondChild: Container(
                                margin: const EdgeInsets.only(top: 8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: const Color(0xFF1A1A2E),
                                  border: Border.all(
                                    color: const Color(0xFF374151),
                                    width: 1,
                                  ),
                                ),
                                child: Column(
                                  children: _durations.map((d) {
                                    final isSelected = d == _selectedDuration;
                                    return GestureDetector(
                                      onTap: () => setState(() {
                                        _selectedDuration = d;
                                        _dropdownOpen = false;
                                      }),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 18, vertical: 12),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                          BorderRadius.circular(10),
                                          color: isSelected
                                              ? const Color(0xFFFF6B35)
                                              .withOpacity(0.1)
                                              : Colors.transparent,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              d,
                                              style: TextStyle(
                                                color: isSelected
                                                    ? const Color(0xFFFF6B35)
                                                    : const Color(0xFF9CA3AF),
                                                fontSize: 14,
                                                fontWeight: isSelected
                                                    ? FontWeight.w700
                                                    : FontWeight.w500,
                                              ),
                                            ),
                                            if (isSelected)
                                              const Icon(
                                                Icons.check_rounded,
                                                color: Color(0xFFFF6B35),
                                                size: 16,
                                              ),
                                          ],
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ),

                            const SizedBox(height: 14),

                            Row(
                              children: [
                                const Icon(
                                  Icons.local_fire_department_rounded,
                                  color: Color(0xFFFF6B35),
                                  size: 18,
                                ),
                                const SizedBox(width: 6),
                                Text.rich(
                                  TextSpan(
                                    style: const TextStyle(
                                      color: Color(0xFF6B7280),
                                      fontSize: 13,
                                    ),
                                    children: [
                                      const TextSpan(text: "That's "),
                                      TextSpan(
                                        text: _totalTimeLabel,
                                        style: const TextStyle(
                                          color: Color(0xFFFF6B35),
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      const TextSpan(
                                          text: ' total for the week!'),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // ── Quote Card ─────────────────────────────────────
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF1A0A2E),
                              Color(0xFF0D1A2E),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          border: Border.all(
                            color: const Color(0xFF2D1B4E),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Icon(
                                    Icons.format_quote_rounded,
                                    color: Color(0xFFFF6B35),
                                    size: 28,
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Small steps every day\nlead to big results.',
                                    style: TextStyle(
                                      color: Color(0xFFE5D5FF),
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.w600,
                                      height: 1.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            CustomPaint(
                              size: const Size(90, 70),
                              painter: _MountainPainter(),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),

              // ── Bottom Continue Button ──────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: const [
                          _NavItem(icon: Icons.edit_rounded, label: 'Edit'),
                          _NavItem(
                              icon: Icons.track_changes_rounded, label: ''),
                          _NavItem(icon: Icons.bar_chart_rounded, label: ''),
                          _NavItem(
                              icon: Icons.person_outline_rounded, label: ''),
                          _NavItem(icon: Icons.ios_share_rounded, label: ''),
                        ],
                      ),
                    ),

                    Container(
                      width: double.infinity,
                      height: 58,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF6B35), Color(0xFFFF3D7F)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFFF6B35).withOpacity(0.4),
                            blurRadius: 20,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: _onContinue,
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'CONTINUE',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 3,
                                ),
                              ),
                              SizedBox(width: 10),
                              Icon(
                                Icons.arrow_forward_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Mountain Painter ──────────────────────────────────────────────────────────
class _MountainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF9B59B6), Color(0xFF3D1A6E)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(size.width * 0.5, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    canvas.drawPath(path, paint);

    final paint2 = Paint()
      ..color = const Color(0xFF9B59B6).withOpacity(0.3)
      ..style = PaintingStyle.fill;
    final path2 = Path();
    path2.moveTo(size.width * 0.78, size.height * 0.35);
    path2.lineTo(size.width, size.height);
    path2.lineTo(size.width * 0.42, size.height);
    path2.close();
    canvas.drawPath(path2, paint2);

    final pathPaint = Paint()
      ..color = const Color(0xFFFF6B35).withOpacity(0.8)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final curvePath = Path();
    curvePath.moveTo(size.width * 0.2, size.height * 0.95);
    curvePath.quadraticBezierTo(
      size.width * 0.35,
      size.height * 0.6,
      size.width * 0.5,
      4,
    );
    canvas.drawPath(curvePath, pathPaint);

    final pole = Paint()
      ..color = const Color(0xFFFF6B35)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(size.width * 0.5, 0),
      Offset(size.width * 0.5, -14),
      pole,
    );

    final flag = Paint()
      ..color = const Color(0xFFFF6B35)
      ..style = PaintingStyle.fill;
    final flagPath = Path();
    flagPath.moveTo(size.width * 0.5, -14);
    flagPath.lineTo(size.width * 0.5 + 13, -10);
    flagPath.lineTo(size.width * 0.5, -6);
    flagPath.close();
    canvas.drawPath(flagPath, flag);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ── Nav Item ──────────────────────────────────────────────────────────────────
class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _NavItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: const Color(0xFF4B5563), size: 22),
        if (label.isNotEmpty)
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF4B5563),
              fontSize: 9,
              fontWeight: FontWeight.w600,
            ),
          ),
      ],
    );
  }
}