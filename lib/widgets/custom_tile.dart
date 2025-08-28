import 'package:flutter/material.dart';
import 'package:ns_devil/widgets/favorite_tile.dart';
import 'package:ns_devil/models/pagination_model.dart';
import 'package:ns_devil/core/utils/hive_setup.dart'; // PostHive

// class CustomTile extends StatefulWidget {
//   final String? title;
//   final String? body;
//   final List<String>? tags;
//   final int? userId;
//   final Post? post;

//   const CustomTile({
//     super.key,
//     this.title,
//     this.body,
//     this.tags,
//     this.userId,
//     this.post,
//   });

//   @override
//   State<CustomTile> createState() => _PostTileState();
// }

// class _PostTileState extends State<CustomTile> {
//   bool _expanded = false;

//   @override
//   Widget build(BuildContext context) {
//     if (widget.post == null) return const SizedBox();

//     final postHive = PostHive.fromApiPost(widget.post!);
//     final truncatedBody =
//         widget.body != null && widget.body!.length > 120 && !_expanded
//             ? widget.body!.substring(0, 120) + "..."
//             : widget.body;

//     return Card(
//       margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       elevation: 3,
//       child: Padding(
//         padding: const EdgeInsets.all(12.0),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Title
//             Text(
//               widget.title ?? "",
//               style: const TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),

//             const SizedBox(height: 6),

//             // Body with See More
//             if (truncatedBody != null)
//               GestureDetector(
//                 onTap: () => setState(() => _expanded = !_expanded),
//                 child: Text(
//                   truncatedBody,
//                   style: const TextStyle(fontSize: 14, color: Colors.black87),
//                 ),
//               ),
//             if (widget.body != null && widget.body!.length > 120)
//               TextButton(
//                 onPressed: () => setState(() => _expanded = !_expanded),
//                 child: Text(_expanded ? "See Less" : "See More"),
//               ),

//             const SizedBox(height: 6),

//             // Tags
//             if (widget.tags != null)
//               Wrap(
//                 spacing: 6,
//                 children: widget.tags!
//                     .map((tag) => Chip(
//                           label: Text(tag),
//                           backgroundColor: Colors.blue.shade50,
//                         ))
//                     .toList(),
//               ),

//             const Divider(),

//             // Favorite + User Info
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                  FavoriteTile(post: postHive),
//                 Text(
//                   "User #${widget.userId ?? ''}",
//                   style: const TextStyle(
//                     fontWeight: FontWeight.w500,
//                     color: Colors.grey,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class CustomTile extends StatefulWidget {
  final Post? post;

  const CustomTile({super.key, this.post});

  @override
  State<CustomTile> createState() => _PostTileState();
}

class _PostTileState extends State<CustomTile> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final post = widget.post;

    if (post == null) return const SizedBox();

    final truncatedBody =
        post.body != null && post.body!.length > 120 && !_expanded
            ? "${post.body!.substring(0, 120)}..."
            : post.body;

    final postHive = PostHive.fromApiPost(post);

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              post.title ?? "",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            // Body
            if (truncatedBody != null)
              GestureDetector(
                onTap: () => setState(() => _expanded = !_expanded),
                child: Text(
                  truncatedBody,
                  style: const TextStyle(fontSize: 14, color: Colors.black87),
                ),
              ),
            if (post.body != null && post.body!.length > 120)
              TextButton(
                onPressed: () => setState(() => _expanded = !_expanded),
                child: Text(_expanded ? "See Less" : "See More"),
              ),

            const SizedBox(height: 6),

            // Tags
            if (post.tags != null)
              Wrap(
                spacing: 6,
                children: post.tags!
                    .map((tag) => Chip(
                          label: Text(tag),
                          backgroundColor: Colors.blue.shade50,
                        ))
                    .toList(),
              ),

            const Divider(),

            // Favorite + User info
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FavoriteTile(post: postHive), // favorite button
                Text(
                  "User #${post.userId ?? ''}",
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
