class ArticleModel {
  String? author;
  String? title;
  String? description;
  String? urlToImage;
  String? publishAt;

  ArticleModel({
    this.author,
    this.title,
    this.description,
    this.urlToImage,
    this.publishAt,
});
  factory ArticleModel.fromJson(Map<String, dynamic> json) => ArticleModel(
    author: json["author"] ?? "",
    title: json["title"] ?? "",
    description: json["description"] ?? "",
    urlToImage: json["urlToImage"] ?? "",
    publishAt: json["publishedAt"] ?? "",
  );


}