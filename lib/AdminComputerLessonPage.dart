// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:learnexa/AdminHomePage.dart';
// import 'package:learnexa/AdminLessonChaptersPage.dart';
//
// class AdminComputerLessonPage extends StatefulWidget {
//   const AdminComputerLessonPage({super.key});
//
//   @override
//   State<AdminComputerLessonPage> createState() => _AdminComputerLessonPageState();
// }
//
// class _AdminComputerLessonPageState extends State<AdminComputerLessonPage> {
//   final CollectionReference lessonsRef =
//       FirebaseFirestore.instance.collection('computer_lessons');
//
//   String _slugifyLessonId(String name) {
//     // Keep only a-z, 0-9 and underscore. Convert spaces/dashes to underscore.
//     final lower = name.trim().toLowerCase();
//     final underscored = lower.replaceAll(RegExp(r"[\s\-]+"), "_");
//     final cleaned = underscored.replaceAll(RegExp(r"[^a-z0-9_]"), "");
//     return cleaned;
//   }
//
//   Future<String?> _generateUniqueLessonId(String lessonName) async {
//     final base = _slugifyLessonId(lessonName);
//     if (base.isEmpty) return null;
//
//     var candidate = base;
//     var i = 1;
//     while (true) {
//       final snap = await lessonsRef.doc(candidate).get();
//       if (!snap.exists) return candidate;
//       i += 1;
//       candidate = "${base}_$i";
//     }
//   }
//
//   void _showAddLessonDialog() {
//     final lessonNameCtrl = TextEditingController();
//
//     showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           title: const Text("Add New Lesson Subject"),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               TextField(
//                 controller: lessonNameCtrl,
//                 decoration: const InputDecoration(
//                   labelText: "Lesson Name",
//                   hintText: "e.g., Java, DBMS, Python",
//                 ),
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text("Cancel"),
//             ),
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
//               onPressed: () async {
//                 final name = lessonNameCtrl.text.trim();
//                 if (name.isEmpty) {
//                   ScaffoldMessenger.of(context).showSnackBar(
//                     const SnackBar(content: Text("Please enter lesson name")),
//                   );
//                   return;
//                 }
//
//                 try {
//                   final id = await _generateUniqueLessonId(name);
//                   if (id == null) {
//                     if (context.mounted) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(content: Text("Invalid lesson name")),
//                       );
//                     }
//                     return;
//                   }
//
//                   await lessonsRef.doc(id).set({
//                     'name': name,
//                     'id': id,
//                     'createdAt': FieldValue.serverTimestamp(),
//                   });
//
//                   if (context.mounted) {
//                     Navigator.pop(context);
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(content: Text("Lesson '$name' added!")),
//                     );
//                   }
//                 } catch (e) {
//                   if (context.mounted) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(content: Text("Error: $e")),
//                     );
//                   }
//                 }
//               },
//               child: const Text("Add Lesson"),
//             ),
//           ],
//         );
//       },
//     );
//   }
//
//   void _showDeleteConfirmation(String lessonId, String lessonName) async {
//     final confirm = await showDialog<bool>(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text("Delete Lesson"),
//         content: Text("Are you sure you want to delete '$lessonName'? This will also delete all its chapters."),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context, false),
//             child: const Text("Cancel"),
//           ),
//           TextButton(
//             onPressed: () => Navigator.pop(context, true),
//             child: const Text("Delete"),
//           ),
//         ],
//       ),
//     );
//
//     if (confirm == true) {
//       try {
//         // Delete all chapters first
//         final chapters = await lessonsRef.doc(lessonId).collection('chapters').get();
//         for (var doc in chapters.docs) {
//           await doc.reference.delete();
//         }
//         // Delete the lesson document
//         await lessonsRef.doc(lessonId).delete();
//
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text("Lesson '$lessonName' deleted")),
//           );
//         }
//       } catch (e) {
//         if (mounted) {
//           ScaffoldMessenger.of(context).showSnackBar(
//             SnackBar(content: Text("Error deleting lesson: $e")),
//           );
//         }
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       extendBody: true,
//       extendBodyBehindAppBar: true,
//       body: Container(
//         width: double.infinity,
//         height: double.infinity,
//         decoration: const BoxDecoration(
//           image: DecorationImage(
//             image: AssetImage("asset/registerui.png"),
//             fit: BoxFit.cover,
//           ),
//         ),
//         child: SafeArea(
//           child: Padding(
//             padding: const EdgeInsets.all(16),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   children: [
//                     GestureDetector(
//                       onTap: () => Navigator.pop(context),
//                       child: const Icon(Icons.arrow_back_ios_new),
//                     ),
//                     const SizedBox(width: 10),
//                     const Text(
//                       "Lessons",
//                       style: TextStyle(
//                         fontSize: 28,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     )
//                   ],
//                 ),
//                 const SizedBox(height: 35),
//                 Expanded(
//                   child: StreamBuilder<QuerySnapshot>(
//                     stream: lessonsRef.snapshots(),
//                     builder: (context, snapshot) {
//                       if (snapshot.connectionState == ConnectionState.waiting) {
//                         return const Center(child: CircularProgressIndicator());
//                       }
//
//                       if (snapshot.hasError) {
//                         return Center(
//                           child: Text(
//                             "Error loading lessons",
//                             style: TextStyle(color: Colors.red),
//                           ),
//                         );
//                       }
//
//                       final lessons = snapshot.data?.docs ?? [];
//
//                       if (lessons.isEmpty) {
//                         return Center(
//                           child: Padding(
//                             padding: const EdgeInsets.all(40),
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: const [
//                                 Icon(Icons.book_outlined, size: 80, color: Colors.grey),
//                                 SizedBox(height: 20),
//                                 Text(
//                                   "No lessons yet",
//                                   style: TextStyle(fontSize: 18, color: Colors.grey),
//                                 ),
//                                 SizedBox(height: 10),
//                                 Text(
//                                   "Tap + to add a new lesson",
//                                   style: TextStyle(fontSize: 14, color: Colors.grey),
//                                 ),
//                               ],
//                             ),
//                           ),
//                         );
//                       }
//
//                       return SingleChildScrollView(
//                         child: Wrap(
//                           spacing: 20,
//                           runSpacing: 20,
//                           children: lessons.map((doc) {
//                             final data = doc.data() as Map<String, dynamic>? ?? {};
//                             final lessonName = data['name'] ?? 'Untitled';
//                             final lessonId = doc.id;
//
//                             return Dismissible(
//                               key: Key(lessonId),
//                               direction: DismissDirection.endToStart,
//                               background: Container(
//                                 alignment: Alignment.centerRight,
//                                 padding: const EdgeInsets.only(right: 20),
//                                 margin: const EdgeInsets.only(bottom: 8),
//                                 decoration: BoxDecoration(
//                                   color: Colors.red,
//                                   borderRadius: BorderRadius.circular(40),
//                                 ),
//                                 child: const Row(
//                                   mainAxisAlignment: MainAxisAlignment.end,
//                                   children: [
//                                     Icon(
//                                       Icons.delete,
//                                       color: Colors.white,
//                                       size: 28,
//                                     ),
//                                     SizedBox(width: 8),
//                                     Text(
//                                       "Delete",
//                                       style: TextStyle(
//                                         color: Colors.white,
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               confirmDismiss: (direction) async {
//                                 return await showDialog<bool>(
//                                   context: context,
//                                   builder: (context) => AlertDialog(
//                                     title: const Text("Delete Lesson"),
//                                     content: Text("Are you sure you want to delete '$lessonName'? This will also delete all its chapters."),
//                                     actions: [
//                                       TextButton(
//                                         onPressed: () => Navigator.pop(context, false),
//                                         child: const Text("Cancel"),
//                                       ),
//                                       TextButton(
//                                         onPressed: () => Navigator.pop(context, true),
//                                         child: const Text("Delete", style: TextStyle(color: Colors.red)),
//                                       ),
//                                     ],
//                                   ),
//                                 ) ?? false;
//                               },
//                               onDismissed: (direction) async {
//                                 final lessonsRef = FirebaseFirestore.instance.collection('computer_lessons');
//                                 try {
//                                   // Delete all chapters first
//                                   final chapters = await lessonsRef.doc(lessonId).collection('chapters').get();
//                                   for (var doc in chapters.docs) {
//                                     await doc.reference.delete();
//                                   }
//                                   // Delete the lesson document
//                                   await lessonsRef.doc(lessonId).delete();
//
//                                   if (context.mounted) {
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       SnackBar(
//                                         content: Text("Lesson '$lessonName' deleted"),
//                                         backgroundColor: Colors.red,
//                                         behavior: SnackBarBehavior.floating,
//                                         shape: RoundedRectangleBorder(
//                                           borderRadius: BorderRadius.circular(12),
//                                         ),
//                                       ),
//                                     );
//                                   }
//                                 } catch (e) {
//                                   if (context.mounted) {
//                                     ScaffoldMessenger.of(context).showSnackBar(
//                                       SnackBar(
//                                         content: Text("Error deleting lesson: $e"),
//                                         backgroundColor: Colors.red,
//                                       ),
//                                     );
//                                   }
//                                 }
//                               },
//                               child: LessonCard(
//                                 title: lessonName,
//                                 onTap: () {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (_) => AdminLessonChaptersPage(
//                                         lessonsCollection: 'computer_lessons',
//                                         lessonId: lessonId,
//                                         lessonName: lessonName,
//                                       ),
//                                     ),
//                                   );
//                                 },
//                               ),
//                             );
//                           }).toList(),
//                         ),
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         backgroundColor: Colors.purple,
//         child: const Icon(Icons.add, color: Colors.white),
//         onPressed: _showAddLessonDialog,
//       ),
//       bottomNavigationBar: Container(
//         height: 60,
//         color: Colors.white.withOpacity(0.35),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//             IconButton(
//               icon: const Icon(Icons.home, size: 28),
//               onPressed: () {
//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(builder: (_) => const AdminHomePage()),
//                 );
//               },
//             ),
//             IconButton(
//               icon: const Icon(Icons.school, size: 28),
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => const StudentManagementPage()),
//                 );
//               },
//             ),
//             IconButton(
//               icon: const Icon(Icons.settings, size: 28),
//               onPressed: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => CourseManagementPage(category: null)),
//                 );
//               },
//             ),
//             IconButton(
//               icon: const Icon(Icons.logout, size: 28),
//               onPressed: () => Navigator.pop(context),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
// }
//
// class LessonCard extends StatelessWidget {
//   final String title;
//   final VoidCallback onTap;
//
//   const LessonCard({
//     super.key,
//     required this.title,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         width: 160,
//         padding: const EdgeInsets.symmetric(vertical: 18),
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: [
//               Colors.deepPurple.shade400,
//               Colors.purple.shade300,
//             ],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.circular(40),
//         ),
//         child: Center(
//           child: Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10),
//             child: Text(
//               title,
//               textAlign: TextAlign.center,
//               style: const TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.w700,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
//


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:learnexa/AdminHomePage.dart';
import 'package:learnexa/AdminLessonChaptersPage.dart';

class AdminComputerLessonPage extends StatefulWidget {
  const AdminComputerLessonPage({super.key});

  @override
  State<AdminComputerLessonPage> createState() =>
      _AdminComputerLessonPageState();
}

class _AdminComputerLessonPageState extends State<AdminComputerLessonPage> {
  final CollectionReference lessonsRef =
  FirebaseFirestore.instance.collection('computer_lessons');

  String _slugifyLessonId(String name) {
    final lower = name.trim().toLowerCase();
    final underscored = lower.replaceAll(RegExp(r"[\s\-]+"), "_");
    return underscored.replaceAll(RegExp(r"[^a-z0-9_]"), "");
  }

  Future<String?> _generateUniqueLessonId(String lessonName) async {
    final base = _slugifyLessonId(lessonName);
    if (base.isEmpty) return null;

    var candidate = base;
    var i = 1;
    while (true) {
      final snap = await lessonsRef.doc(candidate).get();
      if (!snap.exists) return candidate;
      candidate = "${base}_$i";
      i++;
    }
  }

  void _showAddLessonDialog() {
    final lessonNameCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add New Lesson"),
        content: TextField(
          controller: lessonNameCtrl,
          decoration: const InputDecoration(
            labelText: "Lesson Name",
            hintText: "Java, DBMS, Python",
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
              final name = lessonNameCtrl.text.trim();
              if (name.isEmpty) return;

              final id = await _generateUniqueLessonId(name);
              if (id == null) return;

              await lessonsRef.doc(id).set({
                'name': name,
                'id': id,
                'createdAt': FieldValue.serverTimestamp(),
              });

              if (mounted) Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("asset/registerui.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(Icons.arrow_back_ios_new),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      "Lessons",
                      style:
                      TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 35),
                Expanded(
                  child: StreamBuilder<QuerySnapshot>(
                    stream: lessonsRef.snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState ==
                          ConnectionState.waiting) {
                        return const Center(
                            child: CircularProgressIndicator());
                      }

                      final lessons = snapshot.data?.docs ?? [];

                      if (lessons.isEmpty) {
                        return const Center(
                          child: Text(
                            "No lessons found",
                            style: TextStyle(color: Colors.grey),
                          ),
                        );
                      }

                      return SingleChildScrollView(
                        child: Wrap(
                          spacing: 20,
                          runSpacing: 20,
                          children: lessons.map((doc) {
                            final data =
                                doc.data() as Map<String, dynamic>? ?? {};
                            final lessonName = data['name'] ?? 'Untitled';
                            final lessonId = doc.id;

                            return Dismissible(
                              key: Key(lessonId),
                              direction: DismissDirection.endToStart,

                              background: Container(
                                alignment: Alignment.centerRight,
                                padding:
                                const EdgeInsets.only(right: 20),
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius:
                                  BorderRadius.circular(40),
                                ),
                                child: const Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.end,
                                  children: [
                                    Icon(Icons.delete,
                                        color: Colors.white),
                                    SizedBox(width: 8),
                                    Text(
                                      "Delete",
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),

                              confirmDismiss: (_) async {
                                return await showDialog<bool>(
                                  context: context,
                                  builder: (_) => AlertDialog(
                                    title:
                                    const Text("Delete Lesson"),
                                    content: Text(
                                      "Delete '$lessonName' and all its chapters?",
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(context, false),
                                        child: const Text("Cancel"),
                                      ),
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(context, true),
                                        child: const Text(
                                          "Delete",
                                          style: TextStyle(
                                              color: Colors.red),
                                        ),
                                      ),
                                    ],
                                  ),
                                ) ??
                                    false;
                              },

                              onDismissed: (_) async {
                                final chapters = await lessonsRef
                                    .doc(lessonId)
                                    .collection('chapters')
                                    .get();

                                for (var c in chapters.docs) {
                                  await c.reference.delete();
                                }

                                await lessonsRef
                                    .doc(lessonId)
                                    .delete();

                                if (mounted) {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    SnackBar(
                                      content: Text(
                                          "Lesson '$lessonName' deleted"),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              },

                              child: LessonCard(
                                title: lessonName,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          AdminLessonChaptersPage(
                                            lessonsCollection:
                                            'computer_lessons',
                                            lessonId: lessonId,
                                            lessonName: lessonName,
                                          ),
                                    ),
                                  );
                                },
                              ),
                            );
                          }).toList(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purple,
        onPressed: _showAddLessonDialog,
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(
              icon: Icon(Icons.school), label: ""),
          BottomNavigationBarItem(
              icon: Icon(Icons.settings), label: ""),
        ],
      ),
    );
  }
}

class LessonCard extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const LessonCard({
    super.key,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.deepPurple.shade400,
              Colors.purple.shade300,
            ],
          ),
          borderRadius: BorderRadius.circular(40),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
