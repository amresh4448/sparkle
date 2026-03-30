import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String id;
  final String email;
  final String fullName;
  final Timestamp dateOfBirth;
  final String bloodGroup;
  final DateTime createdAt;
  final String allergies;

  UserModel({
    required this.id,
    required this.email,
    required this.fullName,
    required this.dateOfBirth,
    required this.bloodGroup,
    required this.allergies,
    required this.createdAt,
  });

  factory UserModel.fromJson(String id, Map<String, dynamic> json) {
    return UserModel(
      id: id,
      email: json['email'] ?? '',
      fullName: json['fullName'] ?? '',
      dateOfBirth: Timestamp.fromDate(
        DateTime.parse(json['dateOfBirth'] ?? DateTime.now().toIso8601String()),
      ),
      bloodGroup: json['bloodGroup'] ?? '',
      allergies: json['allergies'] ?? '',
      createdAt: (json['createdAt'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'fullName': fullName,
      'dateOfBirth': dateOfBirth,
      'bloodGroup': bloodGroup,
      'allergies': allergies,
      'createdAt': createdAt,
    };
  }
}
