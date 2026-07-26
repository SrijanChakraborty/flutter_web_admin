class CategoryModel {
  final String id;
  final String name;
  final String description;
  bool isActive;

  CategoryModel({
    required this.id,
    required this.name,
    required this.description,
    this.isActive = true,
  });

  CategoryModel copyWith({
    String? id,
    String? name,
    String? description,
    bool? isActive,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      isActive: isActive ?? this.isActive,
    );
  }
}