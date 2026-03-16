import 'package:flutter/material.dart';
import 'package:vyoma/features/home/screens/editor/screens/editor_screen.dart';
import 'package:vyoma/features/home/screens/editor/screens/saved_articles_section.dart';

class Editor extends StatefulWidget {
  const Editor({super.key});

  @override
  State<Editor> createState() => _EditorState();
}

class _EditorState extends State<Editor> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Floating Action Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => EditorScreen(article: null)),
        ),
        backgroundColor: Colors.greenAccent,
        elevation: 4,
        icon: const Icon(Icons.add_rounded, color: Colors.black),
        label: const Text(
          'New Article',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
      ),
      backgroundColor: Colors.grey.shade200,
      body: SafeArea(child: SavedArticlesSection()),
    );
  }
}
