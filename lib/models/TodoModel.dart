class Todo {
  final String id;
  final String title;
  final bool completed;
 
  Todo({required this.id,   required this.title,required this.completed});

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(id: json['id'],   title: json['title'],completed: json['completed']??false);
  }

  Map<String, dynamic> toJson() {
    return {   
      'id':id,
      'tittle':title,
       'completed':completed,


    };
  }
  

  Todo copyWith({String? tittle, bool? isDone}) {
    return Todo(
        id: id,  title: tittle ?? this.title,completed:completed?? this.completed);
  }
}
