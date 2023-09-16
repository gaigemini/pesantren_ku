class Task {
  final String name;
  final DateTime date;

  Task({required this.name, required this.date});
}

final List<Task> tasks = [
  Task(name: 'Tugas 1', date: DateTime(2023, 9, 10)),
  Task(name: 'Tugas 2', date: DateTime(2023, 9, 15)),
  Task(name: 'Tugas 3', date: DateTime(2023, 9, 20)),
  Task(name: 'Tugas 4', date: DateTime(2023, 9, 25)),
];
