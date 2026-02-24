import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:social_posts_app/pages/addpostpage.dart';

class PostsPage extends StatelessWidget {
  const PostsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final posts = FirebaseFirestore.instance.collection("posts");

    return Scaffold(
      appBar: AppBar(
        title: const Text("Посты"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pop(context);
            },
          )
        ],
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => const AddPostPage()));
        },
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: posts.orderBy("createdAt", descending: true).snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

          final docs = snapshot.data!.docs;

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (_, i) {
              final data = docs[i];

              return ListTile(
                title: Text(data["title"]),
                subtitle: Text(data["text"]),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => posts.doc(data.id).delete(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}