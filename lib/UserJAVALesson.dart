import 'package:flutter/material.dart';
import 'package:learnexa/UserAboutUs.dart';
import 'package:learnexa/UserHomePage.dart';
import 'package:learnexa/UserProfile.dart';
import 'package:learnexa/UserRateus.dart';
import 'package:learnexa/download_helper.dart';

class UserJavaLesson extends StatefulWidget {
  @override
  _UserJavaLessonState createState() => _UserJavaLessonState();
}

class _UserJavaLessonState extends State<UserJavaLesson> {
  bool isDownloading = false;

  Future<void> downloadPdf(String url, String fileName) async {
    setState(() {
      isDownloading = true;
    });

    await DownloadHelper.downloadFile(
      url,
      "$fileName.pdf",
      (successMsg) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(successMsg), duration: const Duration(seconds: 3)),
          );
        }
        setState(() {
          isDownloading = false;
        });
      },
      (errorMsg) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(errorMsg), duration: const Duration(seconds: 3)),
          );
        }
        setState(() {
          isDownloading = false;
        });
      },
      (received, total) {
        if (total != -1 && mounted) {
          double progress = (received / total) * 100;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Downloading: ${progress.toStringAsFixed(0)}%"),
              duration: const Duration(seconds: 1),
            ),
          );
        }
      },
    );
  }


  Widget unitCard(String title, String pdfUrl) {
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
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          InkWell(
            onTap: isDownloading ? null : () => downloadPdf(pdfUrl, "$title.pdf"),
            child: Icon(
              Icons.download,
              size: 28,
              color: isDownloading ? Colors.grey : Colors.black,
            ),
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

                  // Title
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.arrow_back, size: 32),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        "JAVA",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 30),

                  unitCard(
                    "Unit 1: Introduction to Java Programming",
                    "https://www.w3schools.com/java/java_intro.asp",
                  ),
                  unitCard(
                    "Unit 2: Object-Oriented Programming Concepts",
                    "https://www.w3schools.com/java/java_oop.asp",
                  ),
                  unitCard(
                    "Unit 3: Java Collections Framework",
                    "https://www.w3schools.com/java/java_arraylist.asp",
                  ),
                  unitCard(
                    "Unit 4: Exception Handling and I/O",
                    "https://www.w3schools.com/java/java_try_catch.asp",
                  ),
                  unitCard(
                    "Unit 5: Multithreading and Concurrency",
                    "https://www.tutorialspoint.com/java/java_multithreading.htm",
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 60,
        color: Colors.white.withOpacity(0.35),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [

            /// PROFILE
            IconButton(
              icon: const Icon(Icons.person, size: 28),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const profile()),
                );
              },
            ),

            /// HOME
            IconButton(
              icon: const Icon(Icons.home, size: 28),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const UserHomePage()),
                );
              },
            ),

            /// STAR / RATING
            IconButton(
              icon: const Icon(Icons.star, size: 28),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => UserRateus()),
                );
              },
            ),

            /// INFO PAGE
            IconButton(
              icon: const Icon(Icons.info_outline, size: 28),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const UserAboutUs()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

