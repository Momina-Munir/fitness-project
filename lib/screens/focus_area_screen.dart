import 'package:flutter/material.dart';
import '../models/user_data.dart';
import 'weekly_goal_screen.dart';

class FocusAreaScreen extends StatefulWidget {
  final UserData userData;

  const FocusAreaScreen({
    super.key,
    required this.userData,
  });

  @override
  State<FocusAreaScreen> createState() => _FocusAreaScreenState();
}

class _FocusAreaScreenState extends State<FocusAreaScreen>
    with SingleTickerProviderStateMixin {
  String? _selected;

  late AnimationController _fadeCtrl;
  late Animation<double> _fadeAnim;

  final List<_AreaItem> _areas = const [
    _AreaItem(
      id: 'full_body',
      title: 'FULL BODY',
      subtitle: 'Overall strength, balance\nand total body fitness.',
      icon: Icons.accessibility_new_rounded,
    ),
    _AreaItem(
      id: 'arms',
      title: 'ARMS',
      subtitle: 'Tone and strengthen\nyour arm muscles.',
      icon: Icons.fitness_center_rounded,
    ),
    _AreaItem(
      id: 'chest',
      title: 'CHEST',
      subtitle: 'Build and define your\nchest muscles.',
      icon: Icons.directions_run_rounded,
    ),
    _AreaItem(
      id: 'abs',
      title: 'ABS',
      subtitle: 'Strengthen and sculpt\nyour core.',
      icon: Icons.grid_view_rounded,
    ),
    _AreaItem(
      id: 'legs',
      title: 'LEGS',
      subtitle: 'Build power and strength\nin your legs.',
      icon: Icons.airline_seat_legroom_extra_rounded,
    ),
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

  // ✅ focusArea save karke WeeklyGoalScreen par jaata hai
  void _onContinue() {
    if (_selected == null) return;

    widget.userData.focusArea = _selected!;

    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => WeeklyGoalScreen(
          userData: widget.userData,
        ),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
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
                              color: const Color(0xFF39FF14).withOpacity(0.12),
                              border: Border.all(
                                color: const Color(0xFF39FF14).withOpacity(0.4),
                                width: 1.2,
                              ),
                            ),
                            child: const Icon(
                              Icons.track_changes_rounded,
                              color: Color(0xFF39FF14),
                              size: 20,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'STEP 2 OF 4',
                        style: TextStyle(
                          color: Color(0xFF39FF14),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2.5,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Row(
                        children: List.generate(5, (i) {
                          final isActive = i <= 1;
                          final isCurrent = i == 1;
                          return Container(
                            margin: const EdgeInsets.only(right: 6),
                            width: isCurrent ? 22 : 10,
                            height: 10,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              color: isActive
                                  ? const Color(0xFF39FF14)
                                  : Colors.transparent,
                              border: Border.all(
                                color: isActive
                                    ? const Color(0xFF39FF14)
                                    : const Color(0xFF374151),
                                width: 1.5,
                              ),
                            ),
                          );
                        }),
                      ),

                      const SizedBox(height: 22),

                      RichText(
                        text: const TextSpan(
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.2,
                            height: 1.1,
                          ),
                          children: [
                            TextSpan(
                              text: 'FOCUS ',
                              style: TextStyle(color: Colors.white),
                            ),
                            TextSpan(
                              text: 'AREA?',
                              style: TextStyle(color: Color(0xFF39FF14)),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        "Choose the area you want to focus on\nand we'll personalize your plan.",
                        style: TextStyle(
                          color: Color(0xFF6B7280),
                          fontSize: 13.5,
                          height: 1.55,
                        ),
                      ),

                      const SizedBox(height: 28),

                      ..._areas.map((area) => Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: _AreaCard(
                          item: area,
                          isSelected: _selected == area.id,
                          onTap: () =>
                              setState(() => _selected = area.id),
                        ),
                      )),

                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),

              // ── Continue Button ─────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 0, 22, 28),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeOut,
                      width: double.infinity,
                      height: 58,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: _selected != null
                            ? const LinearGradient(
                          colors: [
                            Color(0xFF39FF14),
                            Color(0xFF22CC00),
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        )
                            : null,
                        color: _selected == null
                            ? const Color(0xFF1A2030)
                            : null,
                        border: Border.all(
                          color: _selected != null
                              ? const Color(0xFF39FF14)
                              : const Color(0xFF2D3748),
                          width: 1.5,
                        ),
                        boxShadow: _selected != null
                            ? [
                          BoxShadow(
                            color: const Color(0xFF39FF14)
                                .withOpacity(0.35),
                            blurRadius: 24,
                            spreadRadius: 2,
                          )
                        ]
                            : null,
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: _selected != null ? _onContinue : null,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'CONTINUE',
                                style: TextStyle(
                                  color: _selected != null
                                      ? const Color(0xFF0A0E1A)
                                      : const Color(0xFF4B5563),
                                  fontSize: 15,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 3,
                                ),
                              ),
                              if (_selected != null) ...[
                                const SizedBox(width: 10),
                                const Icon(
                                  Icons.arrow_forward_rounded,
                                  color: Color(0xFF0A0E1A),
                                  size: 20,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      right: -8,
                      bottom: 68,
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFF1F2937),
                          border: Border.all(
                            color: const Color(0xFF374151),
                            width: 1,
                          ),
                        ),
                        child: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: Color(0xFF9CA3AF),
                          size: 20,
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

// ── Area Data Model ───────────────────────────────────────────────────────────
class _AreaItem {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;

  const _AreaItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
  });
}

// ── Area Card Widget ──────────────────────────────────────────────────────────
class _AreaCard extends StatefulWidget {
  final _AreaItem item;
  final bool isSelected;
  final VoidCallback onTap;

  const _AreaCard({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_AreaCard> createState() => _AreaCardState();
}

class _AreaCardState extends State<_AreaCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _scaleCtrl;

  @override
  void initState() {
    super.initState();
    _scaleCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      lowerBound: 0.96,
      upperBound: 1.0,
      value: 1.0,
    );
  }

  @override
  void dispose() {
    _scaleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _scaleCtrl.reverse(),
      onTapUp: (_) {
        _scaleCtrl.forward();
        widget.onTap();
      },
      onTapCancel: () => _scaleCtrl.forward(),
      child: AnimatedBuilder(
        animation: _scaleCtrl,
        builder: (_, child) =>
            Transform.scale(scale: _scaleCtrl.value, child: child),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: widget.isSelected
                ? const Color(0xFF0F1F12)
                : const Color(0xFF111827),
            border: Border.all(
              color: widget.isSelected
                  ? const Color(0xFF39FF14)
                  : const Color(0xFF1F2937),
              width: widget.isSelected ? 1.8 : 1,
            ),
            boxShadow: widget.isSelected
                ? [
              BoxShadow(
                color: const Color(0xFF39FF14).withOpacity(0.15),
                blurRadius: 20,
                spreadRadius: 1,
              )
            ]
                : null,
          ),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: widget.isSelected
                      ? const Color(0xFF39FF14).withOpacity(0.15)
                      : const Color(0xFF1A2030),
                  border: Border.all(
                    color: widget.isSelected
                        ? const Color(0xFF39FF14).withOpacity(0.5)
                        : const Color(0xFF374151),
                    width: 1.2,
                  ),
                ),
                child: Icon(
                  widget.item.icon,
                  color: widget.isSelected
                      ? const Color(0xFF39FF14)
                      : const Color(0xFF6B7280),
                  size: 24,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.item.title,
                      style: TextStyle(
                        color: widget.isSelected
                            ? Colors.white
                            : const Color(0xFFE5E7EB),
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.item.subtitle,
                      style: const TextStyle(
                        color: Color(0xFF6B7280),
                        fontSize: 11.5,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 10),

              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: widget.isSelected
                      ? const Color(0xFF39FF14).withOpacity(0.15)
                      : const Color(0xFF1A2030),
                  border: Border.all(
                    color: widget.isSelected
                        ? const Color(0xFF39FF14)
                        : const Color(0xFF374151),
                    width: 1,
                  ),
                ),
                child: Icon(
                  Icons.chevron_right_rounded,
                  color: widget.isSelected
                      ? const Color(0xFF39FF14)
                      : const Color(0xFF4B5563),
                  size: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}