// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
//
// class UserHomePage extends StatelessWidget {
//   const UserHomePage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           Positioned.fill(
//             child: Image.asset(
//               "asset/registerui.png",
//               fit: BoxFit.cover,
//             ),
//           ),
//
//           SingleChildScrollView(
//             child: Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
//
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//
//                   // TOP BAR (PROFILE ICON)
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: const [
//                       CircleAvatar(
//                         backgroundColor: Colors.white,
//                         child: Icon(Icons.person, color: Colors.black),
//                       ),
//                     ],
//                   ),
//
//                   const SizedBox(height: 20),
//
//                   // GREETING
//                   const Text(
//                     "Hello,",
//                     style: TextStyle(fontSize: 24, fontWeight: FontWeight.w400),
//                   ),
//                   const Text(
//                     "Shruti",
//                     style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
//                   ),
//
//                   const SizedBox(height: 30),
//
//                   // PROGRESS + IMAGE
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//
//                       // CIRCULAR PROGRESS
//                       SizedBox(
//                         height: 130,
//                         width: 230,
//                         child: Stack(
//                           alignment: Alignment.center,
//                           children: [
//                             CircularProgressIndicator(
//                               value: 0.85,
//                               strokeWidth: 150,
//                               color: Colors.purple.shade100,
//                               backgroundColor: Colors.purple.shade50,
//                             ),
//                             const Text(
//                               "85%",
//                               style: TextStyle(
//                                 fontSize: 22,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//
//                       Padding(
//                         padding: const EdgeInsets.only(right: 20), // pushes image LEFT
//                         child:
//                         Image.asset(
//                           "asset/student.png",
//                           height: 200,
//                           width: 100,
//                         ),
//                       )
//                     ],
//                   ),
//
//                   const SizedBox(height: 25),
//
//                   // COURSES TITLE
//                   const Text(
//                     "Courses",
//                     style: TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//
//                   const SizedBox(height: 15),
//
//                   // COURSE BUTTONS
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       courseButton(Icons.computer, "Computer"),
//                       courseButton(Icons.settings, "Civil"),
//                     ],
//                   ),
//
//                   const SizedBox(height: 15),
//
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       courseButton(Icons.engineering, "Mechanical"),
//                       courseButton(Icons.science, "Chemical"),
//                     ],
//                   ),
//
//                   const SizedBox(height: 25),
//
//                   // BOTTOM CARDS
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       featureCard("asset/interview.png", "Interview\nQuestions"),
//                       featureCard("asset/company.png", "Company\nInsider"),
//                       //featureCard("asset/result.png", "Result")
//                     ],
//                   ),
//
//                   const SizedBox(height: 20),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//       bottomNavigationBar: Container(
//         height: 60,
//         color: Colors.white.withOpacity(0.35),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//           children: [
//
//             /// PROFILE
//             IconButton(
//               icon: const Icon(Icons.person, size: 28),
//               onPressed: () {
//                 print("Profile clicked");
//                 // Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilePage()));
//               },
//             ),
//
//             /// HOME
//             IconButton(
//               icon: const Icon(Icons.home, size: 28),
//               onPressed: () {
//                 Navigator.push(context, MaterialPageRoute(builder: (_) => UserHomePage()));
//               },
//             ),
//
//             /// STAR / RATING
//             IconButton(
//               icon: const Icon(Icons.star, size: 28),
//               onPressed: () {
//                 // Navigator.push(context, MaterialPageRoute(builder: (_) => rateus()));
//               },
//             ),
//
//             /// INFO PAGE
//             IconButton(
//               icon: const Icon(Icons.info_outline, size: 28),
//               onPressed: () {
//                 print("Info clicked");
//                 // Navigator.push(context, MaterialPageRoute(builder: (_) => InfoPage()));
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   // COURSE BUTTON WIDGET
//   Widget courseButton(IconData icon, String title) {
//     return Container(
//       width: 180,
//       padding: const EdgeInsets.symmetric(vertical: 15),
//       decoration: BoxDecoration(
//         color: Colors.purple.shade200,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Column(
//         children: [
//           Icon(icon, size: 30, color: Colors.black),
//           const SizedBox(height: 5),
//           Text(
//             title,
//             style: const TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   // FEATURE BOX WIDGET
//   Widget featureCard(String image, String title) {
//     return Container(
//       width: 180,
//       padding: const EdgeInsets.all(10),
//       decoration: BoxDecoration(
//         color: Colors.purple.shade200,
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Column(
//         children: [
//           Image.asset(image, height: 150),
//           const SizedBox(height: 8),
//           Text(
//             title,
//             textAlign: TextAlign.center,
//             style: const TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w600,
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:learnexa/UserAboutUs.dart';
import 'package:learnexa/UserChemicalCourse.dart';
import 'package:learnexa/UserCivilCourse.dart';
import 'package:learnexa/UserCompanyInsider.dart';
import 'package:learnexa/UserComputerCourse.dart';
import 'package:learnexa/UserInterviewQuestion.dart';
import 'package:learnexa/UserMechenicalCourse.dart';
import 'package:learnexa/UserProfile.dart';
import 'package:learnexa/UserRateus.dart';
import 'package:learnexa/UserResult.dart';
import 'package:learnexa/app_colors.dart';

class UserHomePage extends StatefulWidget {
  const UserHomePage({super.key});
  @override
  State<UserHomePage> createState() => _UserHomePageState();
}

class _UserHomePageState extends State<UserHomePage> with SingleTickerProviderStateMixin {
  String userName = "User";
  double overallPerformance = 0.0;
  int currentIndex = 1; // For bottom nav
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    fetchUserName();
    fetchOverallPerformance();
    
    // Animation setup
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  /// FETCH USER NAME FROM FIREBASE
  void fetchUserName() async {
    User? user = FirebaseAuth.instance.currentUser;

    if (user != null) {
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .get();

      setState(() {
        userName = userDoc["name"] ?? "User";
      });
    }
  }

  /// FETCH OVERALL PERFORMANCE FROM FIREBASE
  void fetchOverallPerformance() async {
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
            if (value is num) {
              performances.add(value.toDouble());
            }
          });

          if (performances.isNotEmpty) {
            double average = performances.reduce((a, b) => a + b) / performances.length;
            setState(() {
              overallPerformance = average / 100; // Convert to 0.0-1.0 for CircularProgressIndicator
            });
          } else {
            // Default to 0% if no data
            setState(() {
              overallPerformance = 0.0;
            });
          }
        } else {
          // Default to 0% if no performance data exists
          setState(() {
            overallPerformance = 0.0;
          });
        }
      }
    } catch (e) {
      print("Error fetching performance: $e");
      // Default to 0% on error
      setState(() {
        overallPerformance = 0.0;
      });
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
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Bar with Profile
                    _buildTopBar(),
                    const SizedBox(height: 30),
                    
                    // Greeting Section
                    _buildGreetingSection(),
                    const SizedBox(height: 30),
                    
                    // Performance Card
                    _buildPerformanceCard(),
                    const SizedBox(height: 25),
                    
                    // Quick Stats
                    _buildQuickStats(),
                    const SizedBox(height: 25),
                    
                    // Courses Section
                    _buildCoursesSection(),
                    const SizedBox(height: 25),
                    
                    // Features Section
                    _buildFeaturesSection(),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
// Bottom Navigation Bar is now handled by UserMainScreen
    );
  }

  Widget _buildTopBar() {

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: AppColors.cardGradient,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryBlue.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(Icons.menu, color: AppColors.white, size: 24),
        ),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => profile()),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryPurple.withOpacity(0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const CircleAvatar(
              radius: 24,
              backgroundColor: AppColors.white,
              child: Icon(Icons.person, color: AppColors.primaryBlue, size: 24),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGreetingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Hello,",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w400,
            color: AppColors.grey,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          userName,
          style: const TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: AppColors.darkBlue,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          "Ready to learn today?",
          style: TextStyle(
            fontSize: 16,
            color: AppColors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildPerformanceCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(28),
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Overall Progress",
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "${(overallPerformance * 100).toStringAsFixed(0)}%",
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: overallPerformance,
                  backgroundColor: Colors.white.withOpacity(0.3),
                  valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            ),
          ),
          const SizedBox(width: 20),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Image.asset(
              "asset/boyhome.png",
              height: 120,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.school,
                  size: 80,
                  color: AppColors.white,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickStats() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            Icons.book,
            "4",
            "Courses",
            const Color(0xFF6366F1),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            Icons.quiz,
            "12",
            "Quizzes",
            const Color(0xFF8B5CF6),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            Icons.emoji_events,
            "8",
            "Achievements",
            const Color(0xFFEC4899),
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(IconData icon, String value, String label, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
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
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.darkBlue,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCoursesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Courses",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBlue,
              ),
            ),
            TextButton(
              onPressed: () {},
              child: Text(
                "See All",
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.primaryBlue,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: _buildModernCourseButton(Icons.computer, "Computer", const Color(0xFF6366F1), () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => usercomp()));
            })),
            const SizedBox(width: 12),
            Expanded(child: _buildModernCourseButton(Icons.construction, "Civil", const Color(0xFF8B5CF6), () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => usercivil()));
            })),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(child: _buildModernCourseButton(Icons.engineering, "Mechanical", const Color(0xFFEC4899), () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => usermech()));
            })),
            const SizedBox(width: 12),
            Expanded(child: _buildModernCourseButton(Icons.science, "Chemical", const Color(0xFF10B981), () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => userchem()));
            })),
          ],
        ),
      ],
    );
  }

  Widget _buildModernCourseButton(IconData icon, String title, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.15),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color, color.withOpacity(0.7)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: AppColors.white, size: 32),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeaturesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Features",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: AppColors.darkBlue,
          ),
        ),
        const SizedBox(height: 16),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              _buildModernFeatureCard("asset/interview.png", "Interview\nQuestions", const Color(0xFF6366F1), () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => inter_question()));
              }),
              const SizedBox(width: 16),
              _buildModernFeatureCard("asset/company.jpg", "Company\nInsider", const Color(0xFF8B5CF6), () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => company_insider()));
              }),
              const SizedBox(width: 16),
              _buildModernFeatureCard("asset/result.png", "Results", const Color(0xFFEC4899), () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => UserResult()));
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildModernFeatureCard(String image, String title, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 180,
        height: 220,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color, color.withOpacity(0.7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                  opacity: const AlwaysStoppedAnimation(0.2),
                  errorBuilder: (context, error, stackTrace) {
                    return Container();
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "Explore",
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward, size: 14, color: AppColors.white),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildModernBottomNav() {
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
          _buildNavItem(Icons.person_outline, Icons.person, "Profile", 0, () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => profile()));
          }),
          _buildNavItem(Icons.home_outlined, Icons.home, "Home", 1, () {
            Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const UserHomePage()));
          }),
          _buildNavItem(Icons.star_outline, Icons.star, "Rate", 2, () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => UserRateus()));
          }),
          _buildNavItem(Icons.info_outline, Icons.info, "About", 3, () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const UserAboutUs()));
          }),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, IconData selectedIcon, String label, int index, VoidCallback onTap) {
    final isSelected = currentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() => currentIndex = index);
        onTap();
      },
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

}

