import 'dart:convert';

import 'package:api_calling/user_detail.dart';
import 'package:api_calling/user_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Userapi extends StatefulWidget {
  Userapi({super.key});

  @override
  State<Userapi> createState() => _UserapiState();
}

class _UserapiState extends State<Userapi> {
  JsonModel? modelData;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getUserList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text("UserList"))),
      body: modelData != null ? ListView.builder(
        itemCount: modelData!.users.length,
        itemBuilder: (context, index) {
          return Card(
            elevation: 10,
            child: InkWell(
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (context)=> UserDetail(userDetailData: modelData!.users[index],)));
              },
              child: ListTile(
                leading: Image.network(modelData!.users[index].image),
                title: Text(
                  "${modelData!.users[index].firstName} ${modelData!.users[index].lastName}",
                ),
                subtitle: Text(modelData!.users[index].university),
              ),
            ),
          );
        },
      ): Center(child: Text("No data ")),
    );
  }

  void getUserList() async {
    var uri = Uri.parse("https://dummyjson.com/users");
    var response = await http.get(uri);
    if (response.statusCode == 200) {
      var responseBody = jsonDecode(response.body);
      modelData = JsonModel.fromJson(responseBody);
      setState(() {});
    }
  }
}
