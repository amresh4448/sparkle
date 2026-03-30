import 'package:cloud_firestore/cloud_firestore.dart';

class Dependent {
  final String  id;
  final String  name;
  final String  relation;
  final int     age;
  final int     recordCount;
  final String? dateOfBirth;
  final String? bloodGroup;
  final String? allergies;

  const Dependent({
    required this.id,
    required this.name,
    required this.relation,
    required this.age,
    this.recordCount = 0,
    this.dateOfBirth,
    this.bloodGroup,
    this.allergies,
  });

  String get initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return parts.isNotEmpty && parts[0].isNotEmpty
        ? parts[0][0].toUpperCase()
        : '?';
  }

  String get subtitle => '$relation · Age $age';

  factory Dependent.fromFirestore(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    int calcAge(String? dob) {
      if (dob == null || dob.isEmpty) return 0;
      final dt = DateTime.tryParse(dob);
      if (dt == null) return 0;
      final now = DateTime.now();
      int age = now.year - dt.year;
      if (now.month < dt.month ||
          (now.month == dt.month && now.day < dt.day)) {
        age--;
      }
      return age;
    }

    final dob = d['dateOfBirth'] as String?;

    return Dependent(
      id:          doc.id,
      name:        d['name']        ?? '',
      relation:    d['relation']    ?? '',
      age:         calcAge(dob),
      dateOfBirth: dob,
      bloodGroup:  d['bloodGroup'],
      allergies:   d['allergies'],
      recordCount: d['recordCount'] ?? 0,
    );
  }

  Map<String, dynamic> toFirestore() => {
    'name':        name,
    'relation':    relation,
    'dateOfBirth': dateOfBirth ?? '',
    'bloodGroup':  bloodGroup  ?? '',
    'allergies':   allergies   ?? '',
    'recordCount': recordCount,
    'createdAt':   FieldValue.serverTimestamp(),
  };
}
