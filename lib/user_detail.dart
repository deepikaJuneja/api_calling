import 'package:api_calling/user_model.dart';
import 'package:flutter/material.dart';

class UserDetail extends StatelessWidget {
  UserDetail({super.key, required this.userDetailData});

  UserModel? userDetailData;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("User Detail")),
      body: Padding(
        padding: const EdgeInsets.only(left: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                userDetailData!.image,
                height: 150,
                width: 150,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "${userDetailData!.firstName} ${userDetailData!.lastName} ,${userDetailData!.birthDate} ",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text("${userDetailData!.phone}  "),
            Text("${userDetailData!.role} , ${userDetailData!.company.name}"),
            SizedBox(height: 5),
            Text(
              "${userDetailData!.address.address}, ${userDetailData!.address.city}, ${userDetailData!.address.state},${userDetailData!.address.country}-${userDetailData!.address.postalCode}",
            ),
            SizedBox(height: 5,),
            Text("${userDetailData!.company.department} ,${userDetailData!.company.title}")
          ],
        ),
      ),
    );
  }
}
