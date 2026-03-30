import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:sparkle/features/reminders/data/models/remainder_enum.dart';



class ReminderModel {
  final String id;
  final String title;
  final ReminderType type;
  final DateTime dueAt;
  final bool isDone;
  final String notes;
  final String ownerId;
  final String? dependentId;

  ReminderModel({
    required this.id,
    required this.title,
    required this.type,
    required this.dueAt,
    required this.ownerId,
    this.isDone = false,
    this.notes = '',
    this.dependentId,
  });

  factory ReminderModel.fromFirestore(DocumentSnapshot doc) {
    final d = doc.data() as Map<String, dynamic>;
    return ReminderModel(
      id: doc.id,
      title: d['title'] ?? '',
      type: ReminderType.values.firstWhere(
        (e) => e.name == d['type'],
        orElse: () => ReminderType.medication,
      ),
      dueAt: (d['dueAt'] as Timestamp).toDate(),
      isDone: d['isDone'] ?? false,
      notes: d['notes'] ?? '',
      ownerId: d['ownerId'] ?? '',
      dependentId: d['dependentId'],
    );
  }

  Map<String, dynamic> toFirestore() => {
    'title': title,
    'type': type.name,
    'dueAt': Timestamp.fromDate(dueAt),
    'isDone': isDone,
    'notes': notes,
    'ownerId': ownerId,
    'dependentId': dependentId,
    'createdAt': FieldValue.serverTimestamp(),
  };

  ReminderModel copyWith({bool? isDone}) => ReminderModel(
    id: id,
    title: title,
    type: type,
    dueAt: dueAt,
    ownerId: ownerId,
    isDone: isDone ?? this.isDone,
    notes: notes,
    dependentId: dependentId,
  );
}
