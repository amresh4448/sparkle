
class RecordModel {
  final String  id;
  final String  title;
  final String  category;
  final DateTime date;
  final String  provider;
  final String  notes;
  final String? fileUrl;
  final bool    isShareable;
  final String? ownerId;   
  
  RecordModel({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    required this.provider,
    required this.notes,
    this.fileUrl,
    required this.isShareable,
    this.ownerId,            
  });

  factory RecordModel.fromJson(String id, Map<String, dynamic> json) {
    return RecordModel(
      id:          id,
      title:       json['title']       ?? '',
      category:    json['category']    ?? 'labReport',
      date:        DateTime.parse(json['date']),
      provider:    json['provider']    ?? '',
      notes:       json['notes']       ?? '',
      fileUrl:     json['fileUrl'],
      isShareable: json['isShareable'] ?? false,
      ownerId:     json['ownerId'], 
    );
  }

  Map<String, dynamic> toJson() => {
    'title':       title,
    'category':    category,
    'date':        date.toIso8601String(),
    'provider':    provider,
    'notes':       notes,
    'fileUrl':     fileUrl,
    'isShareable': isShareable,
    'ownerId':     ownerId,             
  };
}

