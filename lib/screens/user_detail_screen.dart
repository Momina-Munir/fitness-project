import 'package:flutter/material.dart';
import '../models/user_data.dart';
import 'pushup_screen.dart';

class UserDetailsScreen extends StatefulWidget {
  final UserData userData;
  const UserDetailsScreen({super.key, required this.userData});

  @override
  State<UserDetailsScreen> createState() => _UserDetailsScreenState();
}

class _UserDetailsScreenState extends State<UserDetailsScreen> {
  double _weight = 165.2;
  double _heightFt = 5;
  double _heightIn = 6;
  String _weightUnit = 'KG';
  String _heightUnit = 'CM';

  String _getWeightStatus() {
    if (_weight < 50) return 'Underweight';
    if (_weight <= 80) return 'Normal';
    return 'Overweight';
  }

  Color _getWeightStatusColor() {
    if (_weight < 50) return Colors.orange;
    if (_weight <= 80) return const Color(0xFFB5F000);
    return Colors.red;
  }

  String _getHeightStatus() {
    double totalInches = (_heightFt * 12) + _heightIn;
    if (totalInches < 60) return 'Short';
    if (totalInches <= 72) return 'Average';
    return 'Tall';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0E1A),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back, color: Colors.white),
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Let us know',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'you better',
                        style: TextStyle(
                          color: Color(0xFFB5F000),
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A2235),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.favorite_border,
                      color: Color(0xFFB5F000),
                      size: 28,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                'Share a few details so we can\npersonalize your experience.',
                style: TextStyle(color: Colors.grey, fontSize: 13),
              ),
              const SizedBox(height: 24),

              // Weight Card
              _buildCard(
                icon: Icons.shopping_bag_outlined,
                title: 'Weight',
                unit: _weightUnit,
                onUnitTap: () {
                  setState(() {
                    _weightUnit = _weightUnit == 'KG' ? 'LBS' : 'KG';
                  });
                },
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          _weight.toStringAsFixed(1),
                          style: const TextStyle(
                            color: Color(0xFFB5F000),
                            fontSize: 52,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(bottom: 10),
                          child: Text(
                            ' kg',
                            style: TextStyle(
                                color: Colors.white54, fontSize: 18),
                          ),
                        ),
                      ],
                    ),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: const Color(0xFFB5F000),
                        inactiveTrackColor: Colors.white12,
                        thumbColor: const Color(0xFFB5F000),
                        overlayColor:
                        const Color(0xFFB5F000).withOpacity(0.2),
                        thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 8),
                        trackHeight: 3,
                      ),
                      child: Slider(
                        value: _weight,
                        min: 30,
                        max: 200,
                        onChanged: (val) => setState(() => _weight = val),
                      ),
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Low',
                            style: TextStyle(
                                color: Colors.grey, fontSize: 11)),
                        Text('Normal',
                            style: TextStyle(
                                color: Color(0xFFB5F000), fontSize: 11)),
                        Text('High',
                            style: TextStyle(
                                color: Colors.grey, fontSize: 11)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildStatusBadge(
                      _getWeightStatus() == "Normal"
                          ? "Great! You're in a healthy range."
                          : "You are ${_getWeightStatus()}",
                      _getWeightStatusColor(),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Height Card
              _buildCard(
                icon: Icons.straighten,
                title: 'Height',
                unit: _heightUnit,
                onUnitTap: () {
                  setState(() {
                    _heightUnit = _heightUnit == 'CM' ? 'FT' : 'CM';
                  });
                },
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '${_heightFt.toInt()}',
                          style: const TextStyle(
                            color: Color(0xFF00BFFF),
                            fontSize: 52,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(bottom: 10),
                          child: Text(' ft  ',
                              style: TextStyle(
                                  color: Colors.white54, fontSize: 18)),
                        ),
                        Text(
                          '${_heightIn.toInt()}',
                          style: const TextStyle(
                            color: Color(0xFF00BFFF),
                            fontSize: 52,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Padding(
                          padding: EdgeInsets.only(bottom: 10),
                          child: Text(' in',
                              style: TextStyle(
                                  color: Colors.white54, fontSize: 18)),
                        ),
                      ],
                    ),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: const Color(0xFF00BFFF),
                        inactiveTrackColor: Colors.white12,
                        thumbColor: const Color(0xFF00BFFF),
                        overlayColor:
                        const Color(0xFF00BFFF).withOpacity(0.2),
                        thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 8),
                        trackHeight: 3,
                      ),
                      child: Slider(
                        value: (_heightFt * 12) + _heightIn,
                        min: 48,
                        max: 96,
                        onChanged: (val) {
                          setState(() {
                            _heightFt = (val ~/ 12).toDouble();
                            _heightIn = (val % 12).toDouble();
                          });
                        },
                      ),
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Short',
                            style: TextStyle(
                                color: Colors.grey, fontSize: 11)),
                        Text('Average',
                            style: TextStyle(
                                color: Color(0xFF00BFFF), fontSize: 11)),
                        Text('Tall',
                            style: TextStyle(
                                color: Colors.grey, fontSize: 11)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildStatusBadge(
                      'Nice! Your height looks good.',
                      const Color(0xFF00BFFF),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // ✅ SET MY PLAN Button — weight/height UserData mein save karke PushupScreen par jaata hai
              GestureDetector(
                onTap: () {
                  widget.userData.weight = _weight;
                  widget.userData.height = (_heightFt * 12) + _heightIn;

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PushupScreen(
                        userData: widget.userData,
                      ),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFB5F000), Color(0xFF00BFFF)],
                    ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'SET MY PLAN',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(Icons.arrow_forward, color: Colors.black),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),

              const Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.lock_outline, color: Colors.grey, size: 13),
                    SizedBox(width: 5),
                    Text(
                      'Your data is safe and secure with us.',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard({
    required IconData icon,
    required String title,
    required String unit,
    required VoidCallback onUnitTap,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, color: Colors.white70, size: 20),
                  const SizedBox(width: 8),
                  Text(title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600)),
                ],
              ),
              GestureDetector(
                onTap: onUnitTap,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E2A3A),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Row(
                    children: [
                      Text(unit,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 12)),
                      const Icon(Icons.keyboard_arrow_down,
                          color: Colors.white54, size: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String message, Color color) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.check_circle, color: color, size: 18),
          const SizedBox(width: 8),
          Text(message, style: TextStyle(color: color, fontSize: 13)),
        ],
      ),
    );
  }
}