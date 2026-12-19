import 'project_type.dart';
import 'project_status.dart';

class Project {
  final String id;
  final String name;
  final ProjectType type;
  final ProjectStatus status;
  final int? startedAt;
  final int? endedAt;
  final String? description;
  final int createdAt;
  final String? createdByUserId;

  const Project({
    required this.id,
    required this.name,
    required this.type,
    required this.status,
    this.startedAt,
    this.endedAt,
    this.description,
    required this.createdAt,
    this.createdByUserId,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    // Handle both list response (type/status as int) and detail response (type/status as object)
    final typeData = json['type'];
    final statusData = json['status'];

    final type = typeData is int
        ? ProjectType.fromId(typeData) ?? ProjectType.construction
        : ProjectType.fromId(typeData['id'] as int) ?? ProjectType.construction;

    final status = statusData is int
        ? ProjectStatus.fromId(statusData) ?? ProjectStatus.active
        : ProjectStatus.fromId(statusData['id'] as int) ?? ProjectStatus.active;

    return Project(
      id: json['id'] as String,
      name: json['name'] as String,
      type: type,
      status: status,
      startedAt: json['startedAt'] as int?,
      endedAt: json['endedAt'] as int?,
      description: json['description'] as String?,
      createdAt: json['createdAt'] as int,
      createdByUserId: json['createdByUserId'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'type': type.id,
        'status': status.id,
        'startedAt': startedAt,
        'endedAt': endedAt,
        'description': description,
        'createdAt': createdAt,
        'createdByUserId': createdByUserId,
      };
}
