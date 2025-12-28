import 'package:visionary_app/domain/entities/reward_entity.dart';

class RewardModel extends RewardEntity {
  RewardModel({
    required super.name,
    required super.description,
    required super.xpThreshold,
  });

  factory RewardModel.fromJson(Map<String, dynamic> json) {
    return RewardModel(
      name: json['name'],
      description: json['description'],
      xpThreshold: json['xpThreshold'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'xpThreshold': xpThreshold,
    };
  }
}
