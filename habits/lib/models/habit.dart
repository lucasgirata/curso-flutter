class Habit {
  final String id;
  String title;
  String description;
  bool isCompleted;

  Habit({
    required this.id, 
    required this.title, 
    required this.description,
    this.isCompleted = false
  });
}