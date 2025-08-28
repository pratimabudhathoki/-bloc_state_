import 'dart:convert';

PostModel newJsonFromJson(String str) => PostModel.fromJson(json.decode(str));

String newJsonToJson(PostModel data) => json.encode(data.toJson());

class PostModel {
  List<Post>? posts;
  int? total;
  int? skip;
  int? limit;

  PostModel({
    this.posts,
    this.total,
    this.skip,
    this.limit,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) => PostModel(
        posts: (json["posts"] as List?)
            ?.map((x) => Post.fromJson(x))
            .toList(),
        total: json["total"] ?? 0,
        skip: json["skip"] ?? 0,
        limit: json["limit"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "posts": posts?.map((x) => x.toJson()).toList() ?? [],
        "total": total ?? 0,
        "skip": skip ?? 0,
        "limit": limit ?? 0,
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
        id: json["id"] ?? 0,
        title: json["title"] ?? "",
        body: json["body"] ?? "",
        tags: (json["tags"] as List?)?.map((x) => x.toString()).toList() ?? [],
        reactions: json["reactions"] != null
            ? Reactions.fromJson(json["reactions"])
            : Reactions(),
        views: json["views"] ?? 0,
        userId: json["userId"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "id": id ?? 0,
        "title": title ?? "",
        "body": body ?? "",
        "tags": tags ?? [],
        "reactions": reactions?.toJson() ?? Reactions().toJson(),
        "views": views ?? 0,
        "userId": userId ?? 0,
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
        likes: json["likes"] ?? 0,
        dislikes: json["dislikes"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "likes": likes ?? 0,
        "dislikes": dislikes ?? 0,
      };
}
