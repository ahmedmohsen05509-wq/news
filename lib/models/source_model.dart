class SourceModel {
  final String id;
  final String name;
  final String categoryId;

  const SourceModel({
    required this.id,
    required this.name,
    required this.categoryId,
  });

  factory SourceModel.fromJson(Map<String, dynamic> json, String categoryId) {
    return SourceModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      categoryId: categoryId,
    );
  }
}
