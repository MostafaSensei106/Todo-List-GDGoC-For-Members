class TaskModel {
  final String id;
  String title;
  bool isDone;

  TaskModel({required this.id, required this.title, required this.isDone});

  void toggleDone() {
    isDone = !isDone;
  }
}
