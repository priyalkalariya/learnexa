import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:learnexa/UserAboutUs.dart';
import 'package:learnexa/UserHomePage.dart';
import 'package:learnexa/UserProfile.dart';
import 'package:learnexa/app_colors.dart';

class UserRateus extends StatefulWidget {
  @override
  _UserRateusState createState() => _UserRateusState();
}

class _UserRateusState extends State<UserRateus> {
  int selectedStars = 0;
  bool isSubmitting = false;
  bool hasRated = false;
  bool isCheckingRating = true;

  @override
  void initState() {
    super.initState();
    checkExistingRating();
    // Safety timeout to ensure page always shows content
    Future.delayed(const Duration(seconds: 15), () {
      if (mounted && isCheckingRating) {
        setState(() {
          isCheckingRating = false;
        });
      }
    });
  }

  Future<void> checkExistingRating() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        DocumentSnapshot ratingDoc = await FirebaseFirestore.instance
            .collection("user_ratings")
            .doc(user.uid)
            .get()
            .timeout(const Duration(seconds: 10));

        if (ratingDoc.exists && mounted) {
          setState(() {
            hasRated = true;
            selectedStars = ratingDoc["rating"] ?? 0;
          });
        }
      } else {
        // User not logged in, still show the page
        if (mounted) {
          setState(() {
            isCheckingRating = false;
          });
        }
        return;
      }
    } catch (e) {
      print("Error checking rating: $e");
      // Even if there's an error, show the page
    } finally {
      if (mounted) {
        setState(() {
          isCheckingRating = false;
        });
      }
    }
  }

  Future<void> submitRating() async {
    if (selectedStars == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Please select a rating"),
          backgroundColor: AppColors.primaryPurple,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text("Please login to submit a rating"),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    setState(() {
      isSubmitting = true;
    });

    try {
        // Get user name
        DocumentSnapshot userDoc = await FirebaseFirestore.instance
            .collection("users")
            .doc(user.uid)
            .get();
        String userName = userDoc["name"] ?? user.email ?? "Anonymous";

        // Save rating to Firebase
        await FirebaseFirestore.instance
            .collection("user_ratings")
            .doc(user.uid)
            .set({
          "rating": selectedStars,
          "userName": userName,
          "userEmail": user.email ?? "",
          "timestamp": FieldValue.serverTimestamp(),
          "userId": user.uid,
        }, SetOptions(merge: true));

        if (mounted) {
          setState(() {
            hasRated = true;
            isSubmitting = false;
          });

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Thank you for your ${selectedStars}-star rating!"),
              backgroundColor: Colors.green,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              duration: const Duration(seconds: 2),
            ),
          );
        }
    } catch (e) {
      if (mounted) {
        setState(() {
          isSubmitting = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error submitting rating: $e"),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isCheckingRating) {
      return Scaffold(
        extendBody: true,
        extendBodyBehindAppBar: true,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: AppColors.backgroundGradient,
          ),
          child: Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryPurple),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      extendBody: true,
      extendBodyBehindAppBar: true,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Top Bar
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
                    ],
                  ),
                  const SizedBox(height: 40),
                  
                  // Enhanced Logo Design
                  // Simple Logo Design
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      // Optional: subtle shadow to lift it off the background slightly if needed,
                      // or completely plain as requested.
                      // Adding a very subtle shadow just for depth since it's on a gradient background
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Image.asset(
                      "asset/logo.png",
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Icon(Icons.school, size: 100, color: AppColors.white);
                      },
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Title Card
                  Container(
                    padding: const EdgeInsets.all(28),
                    width: double.infinity,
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
                    child: Column(
                      children: [
                        const Text(
                          "Rate Our App",
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: AppColors.white,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          hasRated
                              ? "You rated us $selectedStars star${selectedStars > 1 ? 's' : ''}"
                              : "How would you rate your experience?",
                          style: TextStyle(
                            fontSize: 17,
                            color: AppColors.white.withOpacity(0.9),
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 35),

                        // Star Rating
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 4,
                          children: List.generate(5, (index) {
                            return GestureDetector(
                              onTap: hasRated ? null : () {
                                setState(() {
                                  selectedStars = index + 1;
                                });
                              },
                              child: Container(
                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 200),
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: index < selectedStars
                                        ? Colors.amber.withOpacity(0.2)
                                        : Colors.transparent,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.star,
                                    size: 40,
                                    color: index < selectedStars
                                        ? Colors.amber
                                        : AppColors.white.withOpacity(0.4),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),

                        const SizedBox(height: 35),

                        // Submit Button
                        if (!hasRated)
                          Container(
                            width: double.infinity,
                            height: 56,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ElevatedButton(
                              onPressed: isSubmitting ? null : submitRating,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                              child: isSubmitting
                                  ? SizedBox(
                                      height: 24,
                                      width: 24,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2.5,
                                        valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryBlue),
                                      ),
                                    )
                                  : const Text(
                                      "Submit Rating",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.primaryBlue,
                                      ),
                                    ),
                            ),
                          )
                        else
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.green.shade50,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.green.shade300, width: 2),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Colors.green,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(Icons.check, color: AppColors.white, size: 18),
                                ),
                                const SizedBox(width: 12),
                                const Text(
                                  "Rating Submitted",
                                  style: TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Thank You Message
                  if (hasRated)
                    Container(
                      padding: const EdgeInsets.all(24),
                      width: double.infinity,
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
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Colors.red.shade400, Colors.pink.shade400],
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(Icons.favorite, color: AppColors.white, size: 32),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            "Thank you for your feedback!",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkBlue,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Your rating helps us improve",
                            style: TextStyle(
                              fontSize: 16,
                              color: AppColors.grey,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
// Bottom Navigation Bar is now handled by UserMainScreen
    );
  }
}
