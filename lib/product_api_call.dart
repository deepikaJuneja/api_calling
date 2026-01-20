import 'dart:convert';

import 'package:api_calling/product_model_api.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ProductApiCall extends StatefulWidget {
  ProductApiCall({super.key});

  @override
  State<ProductApiCall> createState() => _ProductApiCallState();
}

class _ProductApiCallState extends State<ProductApiCall> {
  JsonModel? modelData;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getProductApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: modelData != null
            ? ListView.builder(
                itemCount: modelData!.products.length,

                itemBuilder: (context, index) {
                  var eachProduct = modelData!.products[index];
                  return Column(
                    children: [
                      ListTile(
                        title: Text(modelData!.products[index].title),
                        subtitle: Text(modelData!.products[index].description),
                        leading: Image.network(
                          modelData!.products[index].thumbnail,
                        ),

                        // trailing: Image.network(modelData!.products[index].images),
                      ),
                      SizedBox(
                        height: 120,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: eachProduct.images.length,
                          itemBuilder: (context, childindex) {
                            return Container(
                              height: 100,
                              width: 100,
                              child: Image.network(
                                eachProduct.images[childindex].toString(),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              )
            : Center(child: Text("No Data", style: TextStyle(fontSize: 30))),
      ),
    );
  }

  void getProductApi() async {
    var uri = Uri.parse("https://dummyjson.com/products");
    var response = await http.get(uri);
    if (response.statusCode == 200) {
      var responseBody = jsonDecode(response.body);
      modelData = JsonModel.fromJson(responseBody);

      print(modelData!);
      setState(() {});
    }
  }
}
