
import 'package:cloud_firestore/cloud_firestore.dart';

class UserProfile {
  final String id;
  final String name;
  final String email;
  final String dateOfBirth;
  final String bloodGroup;
  final String allergies;
  final String? createdAt;

  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.dateOfBirth,
    required this.bloodGroup,
    required this.allergies,
    this.createdAt,
  });

  factory UserProfile.fromJson(String id, Map<String, dynamic> json) {
    return UserProfile(
      id: id,
      name: json['fullName'] ?? '',
      email: json['email'] ?? '',

      dateOfBirth: json['dateOfBirth'] is Timestamp
          ? (json['dateOfBirth'] as Timestamp).toDate().toString()
          : (json['dateOfBirth'] ?? ''),

      bloodGroup: json['bloodGroup'] ?? '',

      allergies: json['allergies'] ?? '',

      createdAt: json['createdAt'] is Timestamp
          ? (json['createdAt'] as Timestamp).toDate().toString()
          : null,
    );
  }
}