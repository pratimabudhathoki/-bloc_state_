import 'package:hive/hive.dart';
import '../../models/pagination_model.dart'; // your API Post model

part 'hive_setup.g.dart';

@HiveType(typeId: 0)
class PostHive {
  @HiveField(0)
  final int id;

  @HiveField(1)
  final String? title;

  @HiveField(2)
  final String? body;

  @HiveField(3)
  final List<String>? tags;

  @HiveField(4)
  final int? userId;

  PostHive({
    required this.id,
    this.title,
    this.body,
    this.tags,
    this.userId,
  });

  // Convert API Post to Hive Post
  factory PostHive.fromApiPost(Post apiPost) => PostHive(
        id: apiPost.id ?? 0,
        title: apiPost.title,
        body: apiPost.body,
        tags: apiPost.tags,
        userId: apiPost.userId,
      );

  // Convert Hive Post to API Post
  Post toApiPost() => Post(
        id: id,
        title: title,
        body: body,
        tags: tags,
        reactions: null, // reactions are ignored
        userId: userId,
      );
}
