import 'package:aimbeat_tech_project/features/domain/entities/todo_enteties.dart';


class ToDoModel extends Todo {
  ToDoModel({int? id, required String title, bool isDone = false})
      : super(id: id, title: title, isDone: isDone);

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'is_done': isDone ? 1 : 0,
      };

  factory ToDoModel.fromMap(Map<String, dynamic> map) {
    return ToDoModel(
      id: map['id'],
      title: map['title'],
      isDone: map['is_done'] == 1,
    );
  }
}
