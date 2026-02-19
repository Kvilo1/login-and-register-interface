class TaskModel {
  final int? id;
  final String title;
  final String description;
  final String? modifiedAt;

  TaskModel({
    required this.title,
    required this.description,
    this.modifiedAt,
    this.id,
  });
}
