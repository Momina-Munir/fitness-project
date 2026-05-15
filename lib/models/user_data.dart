class UserData {
  String? gender;
  String? goal;
  String? fitnessLevel;
  String? focusArea;
  int? weeklyDays;
  String? duration;
  double? weight;
  double? height;
  String? pushupLevel;

  UserData({
    this.gender,
    this.goal,
    this.fitnessLevel,
    this.focusArea,
    this.weeklyDays,
    this.duration,
    this.weight,
    this.height,
    this.pushupLevel,
  });

  // ✅ Is method ka hona lazmi hai Profile screen ke liye
  Map<String, dynamic> toMap() {
    return {
      'gender': gender,
      'goal': goal,
      'fitnessLevel': fitnessLevel,
      'focusArea': focusArea,
      'weeklyDays': weeklyDays,
      'duration': duration,
      'weight': weight,
      'height': height,
      'pushupLevel': pushupLevel,
    };
  }
}