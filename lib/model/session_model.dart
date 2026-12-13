class SessionModel {
  String id;
  String title;
  String description;
  String date;
  String time;
  bool isDone;

  SessionModel({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    this.isDone = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date,
      'time': time,
      'isDone': isDone,
    };
  }

  factory SessionModel.fromJson(Map<String, dynamic> json) {
    return SessionModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      date: json['date'],
      time: json['time'],
      isDone: json['isDone'] ?? false,
    );
  }
}