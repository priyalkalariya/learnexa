import 'package:flutter/material.dart';
import 'package:learnexa/UserAboutUs.dart';
import 'package:learnexa/UserHomePage.dart';
import 'package:learnexa/UserProfile.dart';
import 'package:learnexa/UserRateus.dart';
import 'package:learnexa/download_helper.dart';

class UserReactionEngineering extends StatefulWidget {
  const UserReactionEngineering({super.key});

  @override
  State<UserReactionEngineering> createState() => _UserReactionEngineeringState();
}

class _UserReactionEngineeringState extends State<UserReactionEngineering> {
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
            child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          ),
          InkWell(
            onTap: isDownloading ? null : () => downloadPdf(pdfUrl, title),
            child: Icon(Icons.download, size: 28, color: isDownloading ? Colors.grey : Colors.black),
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
          image: DecorationImage(image: AssetImage("asset/registerui.png"), fit: BoxFit.cover),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(Icons.arrow_back, size: 32),
                      ),
                      const SizedBox(width: 10),
                      const Text("Chemical Reaction Engineering", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold))
                    ],
                  ),
                  const SizedBox(height: 30),
                  unitCard("Unit 1: Rate Laws and Kinetics", "https://www.khanacademy.org/science/chemistry/chem-kinetics"),
                  unitCard("Unit 2: Reactor Design", "https://www.khanacademy.org/science/chemistry/chemical-equilibrium"),
                  unitCard("Unit 3: Catalysis", "https://www.khanacademy.org/science/chemistry/chem-kinetics/reaction-rates/v/catalysts"),
                  unitCard("Unit 4: Non-Ideal Reactors", "https://www.khanacademy.org/science/chemistry/chemical-equilibrium"),
                  unitCard("Unit 5: Reactor Safety", "https://www.khanacademy.org/science/chemistry/chemical-reactions-stoichiome"),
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
            IconButton(
              icon: const Icon(Icons.person, size: 28),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const profile()));
              },
            ),
            IconButton(
              icon: const Icon(Icons.home, size: 28),
              onPressed: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const UserHomePage()));
              },
            ),
            IconButton(
              icon: const Icon(Icons.star, size: 28),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => UserRateus()));
              },
            ),
            IconButton(
              icon: const Icon(Icons.info_outline, size: 28),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const UserAboutUs()));
              },
            ),
          ],
        ),
      ),
    );
  }
}

