import 'dart:convert';

PaginationModel paginationModelFromJson(String str) =>
    PaginationModel.fromJson(json.decode(str));

String paginationModelToJson(PaginationModel data) =>
    json.encode(data.toJson());

class PaginationModel {
  List<Post>? posts;
  int? total;
  int? skip;
  int? limit;

  PaginationModel({
    this.posts,
    this.total,
    this.skip,
    this.limit,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) => PaginationModel(
        posts: (json["posts"] as List?)
            ?.map((x) => Post.fromJson(x))
            .toList(),
        total: json["total"],
        skip: json["skip"],
        limit: json["limit"],
      );

  Map<String, dynamic> toJson() => {
        "posts": posts?.map((x) => x.toJson()).toList(),
        "total": total,
        "skip": skip,
        "limit": limit,
      };
}

class Post {
  int? id;
  String? title;
  String? body;
  List<String>? tags;
  Reactions? reactions;
  int? views;
  int? userId;

  Post({
    this.id,
    this.title,
    this.body,
    this.tags,
    this.reactions,
    this.views,
    this.userId,
  });

  factory Post.fromJson(Map<String, dynamic> json) => Post(
        id: json["id"],
        title: json["title"],
        body: json["body"],
        tags: (json["tags"] as List?)?.map((x) => x.toString()).toList(),
        reactions: json["reactions"] != null
            ? Reactions.fromJson(json["reactions"])
            : null,
        views: json["views"],
        userId: json["userId"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "title": title,
        "body": body,
        "tags": tags,
        "reactions": reactions?.toJson(),
        "views": views,
        "userId": userId,
      };
}

class Reactions {
  int? likes;
  int? dislikes;

  Reactions({
    this.likes,
    this.dislikes,
  });

  factory Reactions.fromJson(Map<String, dynamic> json) => Reactions(
        likes: json["likes"],
        dislikes: json["dislikes"],
      );

  Map<String, dynamic> toJson() => {
        "likes": likes,
        "dislikes": dislikes,
      };
}
