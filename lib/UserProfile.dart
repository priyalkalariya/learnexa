import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:learnexa/UserAboutUs.dart';
import 'package:learnexa/UserHomePage.dart';
import 'package:learnexa/UserLogin.dart';
import 'package:learnexa/UserRateus.dart';

// Modern Color Scheme
class ProfileColors {
  static const Color primaryBlue = Color(0xFF6366F1);
  static const Color primaryPurple = Color(0xFF8B5CF6);
  static const Color accentPink = Color(0xFFEC4899);
  static const Color darkBlue = Color(0xFF1E293B);
  static const Color white = Color(0xFFFFFFFF);
  static const Color grey = Color(0xFF64748B);
  static const Color lightGrey = Color(0xFFF1F5F9);
  
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6366F1), Color(0xFF8B5CF6), Color(0xFFEC4899)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient cardGradient = LinearGradient(
    colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFF8FAFC),
      Color(0xFFE0E7FF),
      Color(0xFFF3E8FF),
    ],
  );
}


class profile extends StatefulWidget {
  const profile({super.key});

  @override
  State<profile> createState() => _profileState();
}

class _profileState extends State<profile> {
  String userName = "User";
  String userEmail = "email@example.com";
  double progressPercentage = 0.0;
  int courseCount = 0;
  int lessonCount = 0;

  @override
  void initState() {
    super.initState();
    fetchUserData();
    fetchPerformanceData();
  }

  /// FETCH USER DATA FROM FIREBASE
  void fetchUserData() async {
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      try {
        DocumentSnapshot userDoc = await FirebaseFirestore.instance
            .collection("users")
            .doc(user.uid)
            .get();

        if (userDoc.exists) {
          setState(() {
            userName = userDoc["name"] ?? user.displayName ?? "User";
            userEmail = user.email ?? userDoc["email"] ?? "email@example.com";
          });
        } else {
          setState(() {
            userName = user.displayName ?? "User";
            userEmail = user.email ?? "email@example.com";
          });
        }
      } catch (e) {
        setState(() {
          userName = user.displayName ?? "User";
          userEmail = user.email ?? "email@example.com";
        });
      }
    }
  }

  /// FETCH PERFORMANCE DATA FROM FIREBASE
  void fetchPerformanceData() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      
      if (user != null) {
        DocumentSnapshot perfDoc = await FirebaseFirestore.instance
            .collection("user_performance")
            .doc(user.uid)
            .get();

        if (perfDoc.exists && perfDoc.data() != null) {
          Map<String, dynamic> data = perfDoc.data() as Map<String, dynamic>;
          List<double> performances = [];
          

          data.forEach((key, value) {

            if (value is num && key != 'timestamp' && key != 'lastUpdated') {
              double perfValue = value.toDouble();

              if (perfValue >= 0 && perfValue <= 100) {
                performances.add(perfValue);
              }
            }
          });

          if (performances.isNotEmpty) {

            double sum = performances.reduce((a, b) => a + b);
            double average = sum / performances.length;
            

            int uniqueCourses = performances.length;
            
            setState(() {
              progressPercentage = average.clamp(0.0, 100.0);
              courseCount = uniqueCourses;

              lessonCount = uniqueCourses * 3;
            });
          } else {
            setState(() {
              progressPercentage = 0.0;
              courseCount = 0;
              lessonCount = 0;
            });
          }
        } else {
          // No performance data found
          setState(() {
            progressPercentage = 0.0;
            courseCount = 0;
            lessonCount = 0;
          });
        }
      } else {
        // User not logged in
        setState(() {
          progressPercentage = 0.0;
          courseCount = 0;
          lessonCount = 0;
        });
      }
    } catch (e) {
      print("Error fetching performance: $e");
      if (mounted) {
        setState(() {
          progressPercentage = 0.0;
          courseCount = 0;
          lessonCount = 0;
        });
      }
    }
  }

  /// SHOW LOGOUT CONFIRMATION DIALOG
  void showLogoutConfirmation() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Log Out"),
          content: const Text("Are you sure you want to log out?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
              },
              child: const Text("No"),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close dialog
                logout(); // Proceed with logout
              },
              child: const Text("Yes"),
            ),
          ],
        );
      },
    );
  }

  /// LOGOUT FUNCTION
  Future<void> logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      if (mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (_) => const UserLogin()),
          (route) => false,
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Error logging out: $e")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: ProfileColors.backgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Bar
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: ProfileColors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.arrow_back_ios_new, size: 20, color: ProfileColors.darkBlue),
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Text(
                        "My Profile",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: ProfileColors.darkBlue,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 30),

                  // Profile Card
                  Container(
                    padding: const EdgeInsets.all(28),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: ProfileColors.primaryGradient,
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: ProfileColors.primaryPurple.withOpacity(0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Profile Avatar
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: ProfileColors.white,
                            shape: BoxShape.circle,
                          ),
                          child: CircleAvatar(
                            radius: 50,
                            backgroundColor: ProfileColors.white,
                            child: ClipOval(
                              child: Image.asset(
                                "asset/profileicon.png",
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    width: 100,
                                    height: 100,
                                    decoration: BoxDecoration(
                                      gradient: ProfileColors.primaryGradient,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Center(
                                      child: Text(
                                        userName.isNotEmpty ? userName[0].toUpperCase() : "U",
                                        style: const TextStyle(
                                          fontSize: 48,
                                          fontWeight: FontWeight.bold,
                                          color: ProfileColors.white,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          userName,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: ProfileColors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          userEmail,
                          style: TextStyle(
                            fontSize: 16,
                            color: ProfileColors.white.withOpacity(0.9),
                            fontWeight: FontWeight.w500,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Stats Section
                  Row(
                    children: [
                      Expanded(
                        child: _buildModernStatCard(
                          "${progressPercentage.toStringAsFixed(0)}%",
                          "Progress",
                          Icons.trending_up,
                          const Color(0xFF6366F1),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildModernStatCard(
                          courseCount.toString(),
                          "Courses",
                          Icons.book,
                          const Color(0xFF8B5CF6),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildModernStatCard(
                          lessonCount.toString(),
                          "Lessons",
                          Icons.menu_book,
                          const Color(0xFFEC4899),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // Account Info Section
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: ProfileColors.white,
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
                        const Text(
                          "Account Information",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: ProfileColors.darkBlue,
                          ),
                        ),
                        const SizedBox(height: 20),
                        _buildModernInfoRow(Icons.email, "Email", userEmail),
                        const SizedBox(height: 16),
                        _buildModernInfoRow(Icons.person, "Name", userName),
                        const SizedBox(height: 16),
                        _buildModernInfoRow(Icons.account_circle, "Account Type", "Student"),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Logout Button
                  Container(
                    width: double.infinity,
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: ProfileColors.primaryGradient,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: ProfileColors.primaryPurple.withOpacity(0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: showLogoutConfirmation,
                      icon: const Icon(Icons.logout, color: ProfileColors.white, size: 24),
                      label: const Text(
                        "Log Out",
                        style: TextStyle(
                          color: ProfileColors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
// Bottom Navigation Bar is now handled by UserMainScreen
    );
  }


  /// BUILD MODERN INFO ROW WIDGET
  Widget _buildModernInfoRow(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ProfileColors.lightGrey,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: ProfileColors.primaryGradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: ProfileColors.white),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13,
                    color: ProfileColors.grey,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: ProfileColors.darkBlue,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// BUILD MODERN STAT CARD WIDGET
  Widget _buildModernStatCard(String value, String label, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: ProfileColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: ProfileColors.darkBlue,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: ProfileColors.grey,
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
