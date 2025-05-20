class Todo {
final int userId;
  final int id;
  final String title;
  final String body;


  Todo({ required this.userId,
    required this.id,
    required this.title,
    required this.body,});

factory Todo.fromJson(Map<String, dynamic> json) => Todo(
        userId: json['userId'],
        id: json['id'],
        title: json['title'],
        body: json['body'],
      );

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'tittle': title,
      'userId':userId,
      'body': body,
    };
  }

  Todo copyWith({String? tittle, bool? completed}) {
    return Todo(
        id: id,
        title: tittle ?? this.title,
        userId: userId,
        body:  body,

        ) 
        
        ;
  }
}
