import 'package:lost_n_found/features/category/domain/entities/category_entity.dart';

class CategoryApiModel {
  final String? id;
  final String name;
  final String? description;
  final String? status;
  CategoryApiModel({
    this.id,
    required this.name,
    this.description,
    this.status,
  });

  //from json
  factory CategoryApiModel.fromJson(Map<String, dynamic> json) {
    return CategoryApiModel(
      name: json['name'] as String,
      id: json['_id'] as String?,
      status: json['status'] as String,
      description: json['description'] as String?,
    );
  }
  //to json
  Map<String, dynamic> toJson() {
    return {'name': name};
  }

  CategoryEntity toEntity() {
    return CategoryEntity(
      name: '$name',
      categoryId: id,
      description: description,
      status: status,
    );
  }

  //from Entity
  factory CategoryApiModel.fromEntity(CategoryEntity entity) {
    return CategoryApiModel(
      name: entity.name,
      id: entity.categoryId,
      description: entity.description,
      status: entity.status,
    );
  }

  //list conversion
  static List<CategoryEntity> toEntityList(List<CategoryApiModel> models) {
    return models.map((model) => model.toEntity()).toList();
  }
}
