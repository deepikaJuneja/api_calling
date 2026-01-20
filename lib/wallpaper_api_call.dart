import 'dart:convert';

import 'package:api_calling/product_model_api.dart';
import 'package:api_calling/userApi.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'wallpaper_nature_model.dart';

class WallpaperApiCall extends StatefulWidget {
  WallpaperApiCall({super.key});

  @override
  State<WallpaperApiCall> createState() => _WallpaperApiCallState();
}

class _WallpaperApiCallState extends State<WallpaperApiCall> {
  Future<WallPaperNatureModel?>? JsonData;

  TextEditingController searchText = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    JsonData = getWallPaperApi("nature");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Wallpaper")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 30, left: 20),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: searchText,
                    decoration: InputDecoration(hintText: "Search here..."),
                    onEditingComplete: () {
                      JsonData = getWallPaperApi(searchText.text.toString());
                      setState(() {

                      });
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Icon(Icons.search, size: 25),
                ),
              ],
            ),
          ),
          JsonData != null
              ? Expanded(
                  child: FutureBuilder(
                    future: JsonData,
                    builder: (context, snapshot) {
                      return GridView.builder(
                        itemCount: snapshot.data!.photos.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisExtent: 300,
                          crossAxisSpacing: 5,
                          mainAxisSpacing: 5,
                        ),
                        itemBuilder: (context, index) {
                          var result = snapshot.data!.photos[index].src;
                          return Image.network(
                            result.portrait,
                            fit: BoxFit.cover,
                          );
                        },
                      );
                    },
                  ),
                )
              : Text("No Data"),
        ],
      ),
    );
  }

  Future<WallPaperNatureModel?> getWallPaperApi(String queryName) async {
    var uri = Uri.parse("https://api.pexels.com/v1/search?query=$queryName");
    var response = await http.get(
      uri,
      headers: {
        "Authorization":
            "T9nRrdeeoeDg5Ehkz5lXX5XFHYAAu2PQ0zT0AkAxxzsUJ1MH3IhdZa2n",
      },
    );
    if (response.statusCode == 200) {
      var responseBody = jsonDecode(response.body);
      var data = WallPaperNatureModel.fromJson(responseBody);
      return data;
    }
    return null;
  }
}

//
