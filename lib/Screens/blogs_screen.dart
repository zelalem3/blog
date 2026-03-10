import 'package:flutter/material.dart';
import '../Service/database_helper.dart';
import '../models/blog_post.dart';
import 'blog.dart';
import '../widgets/BlogCard.dart';
import 'edit_blog.dart'; // Import your EditBlogScreen

class BlogsScreen extends StatefulWidget {
  const BlogsScreen({super.key});

  @override
  State<BlogsScreen> createState() => _BlogsScreenState();
}

class _BlogsScreenState extends State<BlogsScreen> {
  final DatabaseHelper _db = DatabaseHelper.instance;
  late Future<List<BlogPost>> _blogs;

  @override
  void initState() {
    super.initState();
    _blogs = _db.fetchBlogs();
  }

  Future<void> _deleteBlog(int id) async {
    await _db.deleteBlog(id); // Delete the blog from the database
    setState(() {
      _blogs = _db.fetchBlogs(); // Refresh the blog list
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Your Blogs",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.teal,
        centerTitle: true,
        elevation: 6,
        shadowColor: Colors.black26,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.teal.withOpacity(0.1),
              Colors.white.withOpacity(0.9),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: FutureBuilder<List<BlogPost>>(
          future: _blogs,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(
                child: Text(
                  "Error: ${snapshot.error}",
                  style: const TextStyle(fontSize: 16, color: Colors.red),
                ),
              );
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(
                child: Text(
                  "No blogs available",
                  style: TextStyle(fontSize: 18, color: Colors.black54),
                ),
              );
            }

            final blogs = snapshot.data!;

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: blogs.length,
              itemBuilder: (context, index) {
                final blog = blogs[index];
                return BlogCard(
                  blog: blog,
                  onRead: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            Blog(title: blog.title, body: blog.content),
                      ),
                    );
                  },
                  onEdit: () {
                    // Navigate to EditBlogScreen
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditBlogScreen(blog: blog),
                      ),
                    ).then((_) {
                      setState(() {
                        _blogs = _db.fetchBlogs(); // Refresh the blog list
                      });
                    });
                  },
                  onDelete: () async {
                    // Ask for confirmation before deleting
                    final confirmDelete = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text("Confirm Deletion"),
                        content: const Text(
                          "Are you sure you want to delete this blog?",
                        ),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(false),
                            child: const Text("Cancel"),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(true),
                            child: const Text("Delete"),
                          ),
                        ],
                      ),
                    );

                    // If confirmed, delete the blog and refresh the list
                    if (confirmDelete == true) {
                      await _deleteBlog(blog.id!);
                    }
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}
