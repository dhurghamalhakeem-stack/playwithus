class MatchRequest {
  const MatchRequest({
    required this.id,
    required this.teamName,
    required this.fieldName,
    required this.location,
    required this.date,
    required this.time,
    required this.matchType,
    required this.notes,
    required this.totalNeeded,
    required this.joinedPlayers,
    required this.isCreatedByUser,
    required this.isJoinedByUser,
  });

  final String id;
  final String teamName;
  final String fieldName;
  final String location;
  final String date;
  final String time;
  final String matchType;
  final String notes;
  final int totalNeeded;
  final int joinedPlayers;
  final bool isCreatedByUser;
  final bool isJoinedByUser;

  int get remainingSlots => totalNeeded - joinedPlayers;
  bool get isOpen => remainingSlots > 0;
  String get statusLabel => isOpen ? 'Open' : 'Full';

  MatchRequest copyWith({
    String? id,
    String? teamName,
    String? fieldName,
    String? location,
    String? date,
    String? time,
    String? matchType,
    String? notes,
    int? totalNeeded,
    int? joinedPlayers,
    bool? isCreatedByUser,
    bool? isJoinedByUser,
  }) {
    return MatchRequest(
      id: id ?? this.id,
      teamName: teamName ?? this.teamName,
      fieldName: fieldName ?? this.fieldName,
      location: location ?? this.location,
      date: date ?? this.date,
      time: time ?? this.time,
      matchType: matchType ?? this.matchType,
      notes: notes ?? this.notes,
      totalNeeded: totalNeeded ?? this.totalNeeded,
      joinedPlayers: joinedPlayers ?? this.joinedPlayers,
      isCreatedByUser: isCreatedByUser ?? this.isCreatedByUser,
      isJoinedByUser: isJoinedByUser ?? this.isJoinedByUser,
    );
  }
}
