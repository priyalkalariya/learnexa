import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:learnexa/UserAboutUs.dart';
import 'package:learnexa/UserHomePage.dart';
import 'package:learnexa/UserProfile.dart';
import 'package:learnexa/UserRateus.dart';
import 'package:learnexa/app_colors.dart';

class UserResult extends StatefulWidget {
  const UserResult({super.key});

  @override
  State<UserResult> createState() => _UserResultState();
}

class _UserResultState extends State<UserResult> {
  String userName = "User";
  bool isLoading = true;
  
  // Subject performance data
  Map<String, double> subjectPerformance = {};
  String strongSubject = "N/A";
  String weakSubject = "N/A";

  @override
  void initState() {
    super.initState();
    fetchUserData();
  }

  Future<void> fetchUserData() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      
      if (user != null) {
        // Fetch user name
        DocumentSnapshot userDoc = await FirebaseFirestore.instance
            .collection("users")
            .doc(user.uid)
            .get();

        setState(() {
          userName = userDoc["name"] ?? "User";
        });

        // Fetch or calculate performance data
        await fetchPerformanceData(user.uid);
      }
    } catch (e) {
      print("Error fetching user data: $e");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> fetchPerformanceData(String userId) async {
    try {

      DocumentSnapshot perfDoc = await FirebaseFirestore.instance
          .collection("user_performance")
          .doc(userId)
          .get();

      Map<String, double> performance = {};

      if (perfDoc.exists && perfDoc.data() != null) {
        // if performance data exists in Firebaseuse it
        Map<String, dynamic> data = perfDoc.data() as Map<String, dynamic>;
        data.forEach((key, value) {
          if (value is num) {
            performance[key] = value.toDouble();
          }
        });
      } else {
        // if no data exists don't set default values
        // performance will be calculated when user answers practice questions
        performance = {};
      }

      // calculate strong and weak subjet
      if (performance.isNotEmpty) {
        var sortedSubjects = performance.entries.toList()
          ..sort((a, b) => b.value.compareTo(a.value));
        
        setState(() {
          subjectPerformance = performance;
          strongSubject = sortedSubjects.first.key;
          weakSubject = sortedSubjects.last.key;
        });
      }
    } catch (e) {
      print("Error fetching performance data: $e");
      // don't set default data == only show actual performance
      setState(() {
        subjectPerformance = {};
        strongSubject = "N/A";
        weakSubject = "N/A";
      });
    }
  }

  Color getPerformanceColor(double percentage) {
    if (percentage >= 80) return Colors.green;
    if (percentage >= 60) return Colors.orange;
    return Colors.red;
  }

  IconData getPerformanceIcon(double percentage) {
    if (percentage >= 80) return Icons.trending_up;
    if (percentage >= 60) return Icons.trending_flat;
    return Icons.trending_down;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: isLoading
              ? Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryBlue),
                  ),
                )
              : SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 10,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Icon(Icons.arrow_back_ios_new, size: 20, color: AppColors.darkBlue),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              gradient: AppColors.primaryGradient,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(Icons.analytics, size: 28, color: AppColors.white),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              "Results",
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: AppColors.darkBlue,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 30),
                      // User Name Card
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          gradient: AppColors.primaryGradient,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryPurple.withOpacity(0.4),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.25),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Icon(Icons.person, color: AppColors.white, size: 28),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Hello, $userName",
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.white.withOpacity(0.9),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    "Your Performance",
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 25),
                      // Strong / Weak Subjects
                      Row(
                        children: [
                          Expanded(
                            child: ResultBox(
                              title: "Strong Subject",
                              value: strongSubject,
                              color: Colors.green,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ResultBox(
                              title: "Weak Subject",
                              value: weakSubject,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 25),
                      // Overall Performance
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    gradient: AppColors.cardGradient,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(Icons.trending_up, color: AppColors.white, size: 24),
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  "Overall Performance",
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.darkBlue,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            _buildOverallProgress(),
                          ],
                        ),
                      ),
                      const SizedBox(height: 25),
                      // Subject Performance Header
                      const Text(
                        "Subject Performance",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkBlue,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Subject Performance List
                      subjectPerformance.isEmpty
                          ? Container(
                              padding: const EdgeInsets.all(32),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(24),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 15,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      gradient: AppColors.primaryGradient,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(Icons.assessment_outlined, size: 60, color: AppColors.white),
                                  ),
                                  const SizedBox(height: 24),
                                  const Text(
                                    "No performance data available",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.darkBlue,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    "Answer practice questions to see your results here!",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: AppColors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : Column(
                              children: subjectPerformance.entries.map((entry) {
                                return _buildSubjectCard(entry.key, entry.value);
                              }).toList(),
                            ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.person_outline, Icons.person, "Profile", false, () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const profile()));
          }),
          _buildNavItem(Icons.home_outlined, Icons.home, "Home", false, () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const UserHomePage()));
          }),
          _buildNavItem(Icons.star_outline, Icons.star, "Rate", false, () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => UserRateus()));
          }),
          _buildNavItem(Icons.info_outline, Icons.info, "About", false, () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const UserAboutUs()));
          }),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, IconData selectedIcon, String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          gradient: isSelected ? AppColors.cardGradient : null,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? selectedIcon : icon,
              color: isSelected ? AppColors.white : AppColors.grey,
              size: 26,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: isSelected ? AppColors.white : AppColors.grey,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOverallProgress() {
    if (subjectPerformance.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.lightGrey,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(
          child: Text(
            "No performance data available",
            style: TextStyle(
              fontSize: 16,
              color: AppColors.grey,
            ),
          ),
        ),
      );
    }

    double average = subjectPerformance.values.reduce((a, b) => a + b) / 
                     subjectPerformance.length;
    
    Color avgColor = getPerformanceColor(average);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Average: ${average.toStringAsFixed(1)}%",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: avgColor,
              ),
            ),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: avgColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                getPerformanceIcon(average),
                color: avgColor,
                size: 28,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: average / 100,
            backgroundColor: AppColors.lightGrey,
            valueColor: AlwaysStoppedAnimation<Color>(avgColor),
            minHeight: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildSubjectCard(String subject, double percentage) {
    Color perfColor = getPerformanceColor(percentage);
    IconData perfIcon = getPerformanceIcon(percentage);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: perfColor.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: perfColor.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: perfColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(perfIcon, color: perfColor, size: 24),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        subject,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkBlue,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [perfColor, perfColor.withOpacity(0.8)],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  "${percentage.toStringAsFixed(1)}%",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: percentage / 100,
              backgroundColor: AppColors.lightGrey,
              valueColor: AlwaysStoppedAnimation<Color>(perfColor),
              minHeight: 10,
            ),
          ),
        ],
      ),
    );
  }
}

class ResultBox extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const ResultBox({
    super.key,
    required this.title,
    required this.value,
    this.color = Colors.purple,
  });

  Color get lightColor {
    if (color == Colors.green) return Colors.green.shade200;
    if (color == Colors.red) return Colors.red.shade200;
    if (color == Colors.purple) return Colors.purple.shade200;
    return color.withOpacity(0.2);
  }

  Color get borderColor {
    if (color == Colors.green) return Colors.green.shade400;
    if (color == Colors.red) return Colors.red.shade400;
    if (color == Colors.purple) return Colors.purple.shade400;
    return color;
  }

  Color get textColor {
    if (color == Colors.green) return Colors.green.shade900;
    if (color == Colors.red) return Colors.red.shade900;
    if (color == Colors.purple) return Colors.purple.shade900;
    return color;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [lightColor, lightColor.withOpacity(0.8)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(
                  title == "Strong Subject" ? Icons.trending_up : Icons.trending_down,
                  color: AppColors.white,
                  size: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
