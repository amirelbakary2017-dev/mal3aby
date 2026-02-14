class Booking {
  final String stadiumName;
  final String date;
  final String time;
  final String userId;

  Booking({
    required this.stadiumName,
    required this.date,
    required this.time,
    required this.userId,
  });

  Map<String, dynamic> toMap() {
    return {
      'stadiumName': stadiumName,
      'date': date,
      'time': time,
      'userId': userId,
    };
  }
}
