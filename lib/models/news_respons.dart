class NewsRespons {
  NewsRespons({this.status, this.totalResults, this.news});

  NewsRespons.fromJson(dynamic json) {
    status = json['status'];
    totalResults = json['totalResults'];
    if (json['articles'] != null) {
      news = [];
      json['articles'].forEach((v) {
        news?.add(News.fromJson(v));
      });
    }
  }

  String? status;
  num? totalResults;
  List<News>? news;

  NewsRespons copyWith({
    String? status,
    num? totalResults,
    List<News>? articles,
  }) => NewsRespons(
    status: status ?? this.status,
    totalResults: totalResults ?? this.totalResults,
    news: articles ?? this.news,
  );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['totalResults'] = totalResults;
    if (news != null) {
      map['articles'] = news?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}

class News {
  News({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  News.fromJson(dynamic json) {
    source = json['source'] != null ? Source.fromJson(json['source']) : null;
    author = json['author'];
    title = json['title'];
    description = json['description'];
    url = json['url'];
    urlToImage = json['urlToImage'];
    publishedAt = json['publishedAt'] != null
        ? DateTime.tryParse(json['publishedAt'])
        : null;
    content = json['content'];
  }

  Source? source;
  dynamic author;
  String? title;
  String? description;
  String? url;
  String? urlToImage;
  DateTime? publishedAt;
  String? content;

  News copyWith({
    Source? source,
    dynamic author,
    String? title,
    String? description,
    String? url,
    String? urlToImage,
    DateTime? publishedAt,
    String? content,
  }) => News(
    source: source ?? this.source,
    author: author ?? this.author,
    title: title ?? this.title,
    description: description ?? this.description,
    url: url ?? this.url,
    urlToImage: urlToImage ?? this.urlToImage,
    publishedAt: publishedAt ?? this.publishedAt,
    content: content ?? this.content,
  );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (source != null) {
      map['source'] = source?.toJson();
    }
    map['author'] = author;
    map['title'] = title;
    map['description'] = description;
    map['url'] = url;
    map['urlToImage'] = urlToImage;
    map['publishedAt'] = publishedAt?.toIso8601String();
    map['content'] = content;
    return map;
  }
}

class Source {
  Source({this.id, this.name});

  Source.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
  }

  String? id;
  String? name;

  Source copyWith({String? id, String? name}) =>
      Source(id: id ?? this.id, name: name ?? this.name);

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    return map;
  }
}
