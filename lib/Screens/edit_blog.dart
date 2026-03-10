import 'package:flutter/material.dart';
import '../Service/database_helper.dart';
import '../models/blog_post.dart';

class EditBlogScreen extends StatefulWidget {
  final BlogPost blog;

  const EditBlogScreen({Key? key, required this.blog}) : super(key: key);

  @override
  _EditBlogScreenState createState() => _EditBlogScreenState();
}

class _EditBlogScreenState extends State<EditBlogScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late String _title;
  late String _content;

  @override
  void initState() {
    super.initState();
    // Initialize with the current blog data
    _title = widget.blog.title;
    _content = widget.blog.content;
  }

  Future<void> _updateBlog() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save(); // Save the form data

      // Update the blog in the database
      await DatabaseHelper.instance.updateBlog(
        BlogPost(id: widget.blog.id, title: _title, content: _content),
      );

      Navigator.pop(
        context,
        true,
      ); // Pop the screen and return true to notify changes
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Edit Blog"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: _title,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a title';
                  }
                  return null;
                },
                onSaved: (value) {
                  _title = value!;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                initialValue: _content,
                decoration: const InputDecoration(
                  labelText: 'Content',
                  border: OutlineInputBorder(),
                ),
                maxLines: 10,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter content';
                  }
                  return null;
                },
                onSaved: (value) {
                  _content = value!;
                },
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _updateBlog,
                child: const Text("Update Blog"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
