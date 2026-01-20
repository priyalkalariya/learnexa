import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:learnexa/AdminHomePage.dart';

class AdminDotNetLesson extends StatefulWidget {
  @override
  _AdminDotNetLessonState createState() => _AdminDotNetLessonState();
}

class _AdminDotNetLessonState extends State<AdminDotNetLesson> {
  final CollectionReference chaptersRef =
      FirebaseFirestore.instance.collection('computer_lessons').doc('dotnet').collection('chapters');

  void _showChapterDialog({DocumentSnapshot? doc}) {
    final data = doc?.data() as Map<String, dynamic>? ?? {};
    final titleCtrl = TextEditingController(text: data['title'] ?? '');
    final urlCtrl = TextEditingController(text: data['pdfUrl'] ?? '');
    final orderCtrl = TextEditingController(text: (data['order'] ?? '').toString());

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(doc == null ? "Add Chapter" : "Edit Chapter"),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(
                    labelText: "Chapter Title",
                    hintText: "e.g., Unit 1: Introduction to .NET",
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: urlCtrl,
                  decoration: const InputDecoration(
                    labelText: "PDF URL",
                    hintText: "https://example.com/dotnet-unit1.pdf",
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: orderCtrl,
                  decoration: const InputDecoration(
                    labelText: "Order",
                    hintText: "1",
                  ),
                  keyboardType: TextInputType.number,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
              onPressed: () async {
                final title = titleCtrl.text.trim();
                final url = urlCtrl.text.trim();
                final order = int.tryParse(orderCtrl.text.trim()) ?? 0;

                if (title.isEmpty || url.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please fill all fields")),
                  );
                  return;
                }

                final payload = {
                  'title': title,
                  'pdfUrl': url,
                  'order': order,
                  'updatedAt': FieldValue.serverTimestamp(),
                };

                try {
                  if (doc == null) {
                    await chaptersRef.add(payload);
                  } else {
                    await chaptersRef.doc(doc.id).set(payload, SetOptions(merge: true));
                  }
                  if (context.mounted) {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(doc == null ? "Chapter added!" : "Chapter updated!"),
                      ),
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Error: $e")),
                    );
                  }
                }
              },
              child: const Text("Save"),
            ),
          ],
        );
      },
    );
  }

  Widget _buildChapterCard(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    final title = data['title'] ?? 'Untitled';
    final url = data['pdfUrl'] ?? '';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 18),
      decoration: BoxDecoration(
        color: Colors.purple.shade200,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        children: [
          const Icon(Icons.arrow_right, size: 32, color: Colors.black),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (url.isNotEmpty)
                  Text(
                    url,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.blue),
            onPressed: () => _showChapterDialog(doc: doc),
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () async {
              final confirm = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Delete Chapter"),
                  content: const Text("Are you sure you want to delete this chapter?"),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text("Cancel"),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text("Delete", style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );

              if (confirm == true) {
                await chaptersRef.doc(doc.id).delete();
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Chapter deleted")),
                  );
                }
              }
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("asset/registerui.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.arrow_back, size: 32),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        ".NET - Admin",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 30),
                  StreamBuilder<QuerySnapshot>(
                    stream: chaptersRef.orderBy('order').snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (snapshot.hasError) {
                        return Center(child: Text("Error: ${snapshot.error}"));
                      }

                      final chapters = snapshot.data?.docs ?? [];

                      if (chapters.isEmpty) {
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(40),
                            child: Column(
                              children: const [
                                Icon(Icons.book_outlined, size: 80, color: Colors.grey),
                                SizedBox(height: 20),
                                Text(
                                  "No chapters yet",
                                  style: TextStyle(fontSize: 18, color: Colors.grey),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  "Tap + to add a new chapter",
                                  style: TextStyle(fontSize: 14, color: Colors.grey),
                                ),
                              ],
                            ),
                          ),
                        );
                      }

                      return Column(
                        children: chapters.map((doc) => _buildChapterCard(doc)).toList(),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purple,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () => _showChapterDialog(),
      ),
      bottomNavigationBar: Container(
        height: 60,
        color: Colors.white.withOpacity(0.35),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            IconButton(
              icon: const Icon(Icons.home, size: 28),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const AdminHomePage()),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.school, size: 28),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const StudentManagementPage()),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.settings, size: 28),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CourseManagementPage(category: null)),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.logout, size: 28),
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

