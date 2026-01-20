class JsonModel {
  List<TodoModel> todos;
  int total;
  int skip;
  int limit;
  JsonModel({
    required this.limit,
    required this.skip,
    required this.todos,
    required this.total,
  });
  factory JsonModel.fromJson(Map<String, dynamic> jsonList) {
    List<TodoModel> listTodo = [];
for(var data in jsonList["todos"]){
  print(data);
   var eachData = TodoModel.fromJson(data);
   listTodo.add(eachData);
}
    return JsonModel(
      limit: jsonList["limit"],
      skip: jsonList["skip"],
      todos: listTodo,
      total: jsonList["total"],
    );
  }
}

class TodoModel {
  int id;
  String todo;
  bool completed;
  int userId;
  TodoModel({
    required this.userId,
    required this.id,
    required this.completed,
    required this.todo,
  });
  factory TodoModel.fromJson(Map<String, dynamic> todoList) {
    return TodoModel(
      userId: todoList["userId"],
      id: todoList["id"],
      completed: todoList["completed"],
      todo: todoList["todo"],
    );
  }
}
