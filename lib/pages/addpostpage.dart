import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AddPostPage extends StatefulWidget {
  const AddPostPage({super.key});

  @override
  State<AddPostPage> createState() => _AddPostPageState();
}

class _AddPostPageState extends State<AddPostPage> {
  final titleController = TextEditingController();
  final textController = TextEditingController();

  Future<void> addPost() async {
    await FirebaseFirestore.instance.collection("posts").add({
      "title": titleController.text.trim(),
      "text": textController.text.trim(),
      "authorEmail": FirebaseAuth.instance.currentUser!.email,
      "createdAt": Timestamp.now(),
    });

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Добавить пост")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: titleController, decoration: const InputDecoration(labelText: "Заголовок")),
            TextField(controller: textController, decoration: const InputDecoration(labelText: "Текст")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: addPost, child: const Text("Сохранить")),
          ],
        ),
      ),
    );
  }
}