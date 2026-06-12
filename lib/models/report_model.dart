class Report {
  final int? id;
  final String title;
  final String description;
  final double? latitude;
  final double? longitude;
  final String? imagePath;
  final String createdAt;

  Report({
    this.id,
    required this.title,
    required this.description,
    this.latitude,
    this.longitude,
    this.imagePath,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'latitude': latitude,
      'longitude': longitude,
      'imagePath': imagePath,
      'createdAt': createdAt,
    };
  }

  factory Report.fromMap(Map<String, dynamic> map) {
    return Report(
      id: map['id'] as int?,
      title: map['title'] as String,
      description: map['description'] as String,
      latitude: map['latitude'] as double?,
      longitude: map['longitude'] as double?,
      imagePath: map['imagePath'] as String?,
      createdAt: map['createdAt'] as String,
    );
  }
}