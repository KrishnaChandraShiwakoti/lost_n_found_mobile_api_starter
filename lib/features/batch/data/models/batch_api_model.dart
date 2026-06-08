import 'package:lost_n_found/features/batch/domain/entities/batch_entity.dart';

class BatchApiModel {
  final String? id;
  final String batchName;
  final String? status;

  BatchApiModel({this.id, required this.batchName, this.status});

  //from json
  factory BatchApiModel.fromJson(Map<String, dynamic> json) {
    return BatchApiModel(
      batchName: json['batchName'] as String,
      id: json['_id'] as String?,
      status: json['status'] as String,
    );
  }
  //to json
  Map<String, dynamic> toJson() {
    return {'batchName': batchName};
  }

  //to Enitty
  BatchEntity toEntity() {
    return BatchEntity(
      batchName: 'UK- $batchName',
      batchId: id,
      status: status,
    );
  }

  //from Entity
  factory BatchApiModel.fromEntity(BatchEntity entity) {
    return BatchApiModel(
      batchName: entity.batchName,
      id: entity.batchId,
      status: entity.status,
    );
  }

  // List conversion
  static List<BatchEntity> toEntityList(List<BatchApiModel> models) {
    return models.map((model) => model.toEntity()).toList();
  }
}
