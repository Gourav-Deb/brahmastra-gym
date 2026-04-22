class Trainer {
  final String id;
  final String name;
  final List<TrainerEntry> entries;

  Trainer({
    required this.id,
    required this.name,
    this.entries = const [],
  });

  double get fees => entries.fold(0, (sum, item) => sum + item.fees);
  double get totalFine => entries.fold(0, (sum, item) => sum + item.fineAmount);
  double get totalRegistration => entries.fold(0, (sum, item) => sum + item.registrationAmount);
  double get totalPT => entries.fold(0, (sum, item) => sum + item.ptAmount);
  double get totalGrand => fees + totalFine + totalRegistration + totalPT;

  factory Trainer.fromMap(String id, Map<String, dynamic> map, List<TrainerEntry> entries) {
    return Trainer(
      id: id,
      name: map['name'] ?? '',
      entries: entries,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
    };
  }
}

class TrainerEntry {
  final String id;
  final DateTime date;
  final double fees;
  final double fineAmount;
  final double registrationAmount;
  final double ptAmount;

  TrainerEntry({
    required this.id,
    required this.date,
    required this.fees,
    this.fineAmount = 0,
    this.registrationAmount = 0,
    this.ptAmount = 0,
  });

  double get total => fees + fineAmount + registrationAmount + ptAmount;

  factory TrainerEntry.fromMap(String id, Map<String, dynamic> map) {
    return TrainerEntry(
      id: id,
      date: (map['date'] != null) ? DateTime.parse(map['date']) : DateTime.now(),
      fees: (map['receivedAmount'] ?? 0).toDouble(), // Map from existing Firestore field
      fineAmount: (map['fineAmount'] ?? 0).toDouble(),
      registrationAmount: (map['registrationAmount'] ?? 0).toDouble(),
      ptAmount: (map['ptAmount'] ?? 0).toDouble(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'date': date.toIso8601String(),
      'receivedAmount': fees, // Stay consistent with existing DB field name for now
      'fineAmount': fineAmount,
      'registrationAmount': registrationAmount,
      'ptAmount': ptAmount,
    };
  }
}
