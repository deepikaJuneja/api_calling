class WallPaperNatureModel {
  String next_page;

  num page;
  num per_page;
  List<PhotosModel> photos;

  num total_results;
  WallPaperNatureModel({
    required this.next_page,
    required this.page,
    required this.per_page,
    required this.photos,
    required this.total_results,
  });
  factory WallPaperNatureModel.fromJson(Map<String, dynamic> data) {
    List<PhotosModel> allImages = [];
    for(var photoData in data["photos"]){
     allImages.add( PhotosModel.jsonData(photoData));


    }
    return WallPaperNatureModel(
      next_page: data["next_page"],
      page: data["page"],
      per_page: data["per_page"],
      photos: allImages,
      total_results: data["total_results"],
    );
  }
}

class PhotosModel {
  String alt;
  String avg_color;
  num height;
  num id;
  bool liked;
  String photographer;
  num photographer_id;
  String photographer_url;
  SrcModel src;
  String url;
  num width;

  PhotosModel({
    required this.height,
    required this.width,
    required this.id,
    required this.alt,
    required this.avg_color,
    required this.liked,
    required this.photographer,
    required this.photographer_id,
    required this.photographer_url,
    required this.src,
    required this.url,
  });
  factory PhotosModel.jsonData(Map<String, dynamic> photoData) {
    return PhotosModel(
      height: photoData["height"],
      width: photoData["width"],
      id: photoData["id"],
      alt: photoData["alt"],
      avg_color: photoData["avg_color"],
      liked: photoData["liked"],
      photographer: photoData["photographer"],
      photographer_id: photoData["photographer_id"],
      photographer_url: photoData["photographer_url"],
      src: SrcModel.jsonData(photoData["src"]),
      url: photoData["url"],
    );
  }
}

class SrcModel {
  String landscape;
  String large;
  String large2x;
  String medium;
  String original;
  String portrait;
  String small;
  String tiny;
  SrcModel({
    required this.landscape,
    required this.portrait,
    required this.large,
    required this.large2x,
    required this.medium,
    required this.original,
    required this.small,
    required this.tiny,
  });
  factory SrcModel.jsonData(Map<String, dynamic> srcImages) {
    return SrcModel(
      landscape: srcImages["landscape"],
      portrait: srcImages["portrait"],
      large: srcImages["large"],
      large2x: srcImages["large2x"],
      medium: srcImages["medium"],
      original: srcImages["original"],
      small: srcImages["small"],
      tiny: srcImages["tiny"],
    );
  }
}
