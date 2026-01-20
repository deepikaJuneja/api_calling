import 'dart:convert';

import 'package:api_calling/todo_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class FirstApiCall extends StatefulWidget {
  FirstApiCall({super.key});

  @override
  State<FirstApiCall> createState() => _FirstApiCallState();
}

class _FirstApiCallState extends State<FirstApiCall> {
  JsonModel? allListData;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getTodoList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("Api calling "))),
      body: ListView.builder(
        itemCount: allListData!.todos.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 6,
            child: ListTile(
              title: Text(allListData!.todos[index].todo),
              subtitle: Text("Completed: ${allListData!.todos[index].completed.toString()}"),
              trailing: Text("userId: ${allListData!.todos[index].userId.toString()}"),
            ),
          );
        },
      ),
    );
  }

  void getTodoList() async {
    var uri = Uri.parse("https://dummyjson.com/todos");
    var response = await http.get(uri);
    // print(response.statusCode);
    // print(response.body);
    if (response.statusCode == 200) {
      var mdata = jsonDecode(response.body);
      // print(mdata);
      allListData = JsonModel.fromJson(mdata);

      setState(() {});
      print(allListData!.todos.length);
    }
  }
}
