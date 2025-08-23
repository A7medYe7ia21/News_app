import 'article.dart';

class Newsresponce {
  String? status;
  int? totalResults;
  List<Article>? articles;

  Newsresponce({this.status, this.totalResults, this.articles});

  factory Newsresponce.fromJson(Map<String, dynamic> json) => Newsresponce(
    status: json['status'] as String?,
    totalResults: json['totalResults'] as int?,
    articles: (json['articles'] as List<dynamic>?)
        ?.map((e) => Article.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
}
