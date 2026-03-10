import 'package:flutter/material.dart';
import '../models/blog_post.dart';

class BlogCard extends StatelessWidget {
  final BlogPost blog;
  final VoidCallback onRead;
  final VoidCallback onDelete;
  final VoidCallback onEdit; // Add onEdit callback

  const BlogCard({
    super.key,
    required this.blog,
    required this.onRead,
    required this.onDelete,
    required this.onEdit, // Include the onEdit parameter
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onRead,
          child: Stack(
            children: [
              // MAIN CONTENT
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// TITLE
                    Text(
                      blog.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                    const SizedBox(height: 10),

                    /// SHORT DESCRIPTION
                    Text(
                      blog.content,
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.4,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 14),

                    /// BOTTOM ROW
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          blog.timestamp.toLocal().toString().split(".").first,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 13,
                          ),
                        ),
                        const Text(
                          "Read more →",
                          style: TextStyle(
                            color: Colors.teal,
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              Positioned(
                right: 50, // Shift the edit button left
                top: 10,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(50),
                    onTap: () {
                      // Prevent parent tap
                      onEdit(); // Call the edit callback
                    },
                    child: const CircleAvatar(
                      radius: 16,
                      backgroundColor:
                          Colors.blue, // Use a different color for edit
                      child: Icon(Icons.edit, size: 18, color: Colors.white),
                    ),
                  ),
                ),
              ),

              Positioned(
                right: 10,
                top: 10,
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(50),
                    onTap: () {
                      // Prevent parent tap
                      onDelete();
                    },
                    child: const CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.red,
                      child: Icon(Icons.delete, size: 18, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
