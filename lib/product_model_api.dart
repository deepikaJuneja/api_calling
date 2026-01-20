class JsonModel {
  List<ProductModel> products;
  int total;
  int skip;
  int limit;

  JsonModel({
    required this.limit,
    required this.skip,
    required this.products,
    required this.total,
  });
  factory JsonModel.fromJson(Map<String, dynamic> jsonData) {
    List<ProductModel> allProducts = [];

    for (var eachProduct in jsonData["products"]) {
      var data = ProductModel.fromJson(eachProduct);
      allProducts.add(data);
    }

    return JsonModel(
      limit: jsonData["limit"],
      skip: jsonData["skip"],
      products: allProducts,
      total: jsonData["total"],
    );
  }
}

class ProductModel {
  String description;
   List<dynamic> images;
  double price;
  String thumbnail;
  String title;
  ProductModel({
    required this.title,
    required this.description,
     required this.images,
    required this.price,
    required this.thumbnail,
  });
  factory ProductModel.fromJson(Map<String, dynamic> productJson) {

    return ProductModel(
      title: productJson["title"],
      description: productJson["description"],
       images: productJson['images'],
      price: productJson["price"],

      thumbnail: productJson["thumbnail"],
    );
  }
}

class DimensionModel {
  double width;
  double height;
  double depth;
  DimensionModel({
    required this.width,
    required this.depth,
    required this.height,
  });
  factory DimensionModel.fromJson(Map<String, dynamic> jsonData) {
    return DimensionModel(
      width: jsonData["width"],
      depth: jsonData["depth"],
      height: jsonData["height"],
    );
  }
}

class MetaModel {
  String barcode;
  String createdAt;
  String qrCode;
  String updatedAt;
  MetaModel({
    required this.barcode,
    required this.createdAt,
    required this.qrCode,
    required this.updatedAt,
  });
  factory MetaModel.fromJson(Map<String, dynamic> metaData) {
    return MetaModel(
      barcode: metaData["barcode"],
      createdAt: metaData["createdAt"],
      qrCode: metaData["qrCode"],
      updatedAt: metaData["updatedAt"],
    );
  }
}

class ReviewsModel {
  String comment;
  String date;
  int rating;
  String reviewerEmail;
  String reviewerName;
  ReviewsModel({
    required this.date,
    required this.rating,
    required this.reviewerEmail,
    required this.comment,
    required this.reviewerName,
  });
  factory ReviewsModel.fromJson(Map<String, dynamic> jsonData) {
    return ReviewsModel(
      date: jsonData["date"],
      rating: jsonData["rating"],
      reviewerEmail: jsonData["reviewerEmail"],
      comment: jsonData["comment"],
      reviewerName: jsonData["reviewerName"],
    );
  }
}
