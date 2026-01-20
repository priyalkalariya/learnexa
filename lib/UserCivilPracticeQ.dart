import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:learnexa/UserAboutUs.dart';
import 'package:learnexa/UserHomePage.dart';
import 'package:learnexa/UserProfile.dart';
import 'package:learnexa/UserRateus.dart';
import 'package:learnexa/app_colors.dart';

class UserCivilPracticeQ extends StatefulWidget {
  @override
  _UserCivilPracticeQState createState() => _UserCivilPracticeQState();
}

class _UserCivilPracticeQState extends State<UserCivilPracticeQ> {
  // Loaded from Firestore
  List<Map<String, dynamic>> questions = [];
  List<String> correctAnswers = [];
  List<String> subjects = [];
  List<String?> selectedAnswers = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    try {
      final snap = await FirebaseFirestore.instance
          .collection('civil_practice_questions')
          .orderBy('createdAt', descending: false)
          .get();

      final List<Map<String, dynamic>> qList = [];
      final List<String> cList = [];
      final List<String> sList = [];

      for (final doc in snap.docs) {
        final data = doc.data() as Map<String, dynamic>;
        final qText = (data['question'] ?? '').toString();
        final optionA = (data['optionA'] ?? '').toString();
        final optionB = (data['optionB'] ?? '').toString();
        final optionC = (data['optionC'] ?? '').toString();
        final optionD = (data['optionD'] ?? '').toString();
        final correct = (data['correctOption'] ?? 'A').toString();
        final subject = (data['subject'] ?? 'General').toString();

        if (qText.isEmpty) continue;

        qList.add({
          'q': qText,
          'options': {
            'A': optionA,
            'B': optionB,
            'C': optionC,
            'D': optionD,
          },
        });
        cList.add(correct);
        sList.add(subject);
      }

      setState(() {
        questions = qList;
        correctAnswers = cList;
        subjects = sList;
        selectedAnswers = List<String?>.filled(questions.length, null);
        loading = false;
      });
    } catch (e) {
      setState(() {
        loading = false;
      });
    }
  }

  final List<Map<String, dynamic>> question = [
    {
      "q": "1. What is the primary purpose of structural analysis?",
      "options": {
        "A": "To design buildings",
        "B": "To determine forces and stresses in structures",
        "C": "To construct buildings",
        "D": "To paint structures"
      },
    },
    {
      "q": "2. What is the main component of concrete?",
      "options": {
        "A": "Cement, aggregates, water",
        "B": "Sand only",
        "C": "Gravel only",
        "D": "Water only"
      },
    },
    {
      "q": "3. What does GPS stand for in surveying?",
      "options": {
        "A": "General Positioning System",
        "B": "Geographic Pointing System",
        "C": "Global Pointing System",
        "D": "Global Positioning System"
      },
    },
    {
      "q": "4. What is the purpose of a theodolite?",
      "options": {
        "A": "To measure weight",
        "B": "To measure temperature",
        "C": "To measure horizontal and vertical angles",
        "D": "To measure pressure"
      },
    },
    {
      "q": "5. What is the water-cement ratio in concrete?",
      "options": {
        "A": "Ratio of water to cement by weight",
        "B": "Ratio of cement to water",
        "C": "Ratio of sand to water",
        "D": "Ratio of aggregate to water"
      },
    },
    {
      "q": "6. What is the purpose of reinforcement in concrete?",
      "options": {
        "A": "To reduce cost",
        "B": "To increase tensile strength",
        "C": "To reduce weight",
        "D": "To improve appearance"
      },
    },
    {
      "q": "7. What is the main purpose of highway planning?",
      "options": {
        "A": "To build roads quickly",
        "B": "To reduce traffic",
        "C": "To increase speed",
        "D": "To optimize transportation network"
      },
    },
    {
      "q": "8. What is the purpose of wastewater treatment?",
      "options": {
        "A": "To generate energy",
        "B": "To store water",
        "C": "To remove contaminants from water",
        "D": "To increase water temperature"
      },
    },
    {
      "q": "9. What is the main purpose of environmental impact assessment?",
      "options": {
        "A": "To evaluate environmental effects of projects",
        "B": "To build structures",
        "C": "To measure pollution",
        "D": "To design buildings"
      },
    },
    {
      "q": "10. What is the purpose of a truss in structural engineering?",
      "options": {
        "A": "To support loads efficiently",
        "B": "To reduce weight",
        "C": "To increase height",
        "D": "To improve aesthetics"
      },
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.backgroundGradient,
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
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
                      child: Icon(Icons.quiz, size: 28, color: AppColors.white),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        "Practice Questions",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkBlue,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Progress Card
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  gradient: AppColors.cardGradient,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryPurple.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.assignment, color: AppColors.white, size: 24),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Questions Attended",
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.white.withOpacity(0.9),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "${selectedAnswers.where((a) => a != null).length} / ${questions.length}",
                            style: const TextStyle(
                              fontSize: 20,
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
              const SizedBox(height: 20),
              // Questions List
              Expanded(
                child: loading
                    ? Center(
                        child: CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(AppColors.primaryBlue),
                        ),
                      )
                    : questions.isEmpty
                        ? Center(
                            child: Container(
                              padding: const EdgeInsets.all(40),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      gradient: AppColors.primaryGradient,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(Icons.quiz_outlined, size: 60, color: AppColors.white),
                                  ),
                                  const SizedBox(height: 24),
                                  const Text(
                                    "No questions available",
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.darkBlue,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : SingleChildScrollView(
                            physics: const BouncingScrollPhysics(),
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              children: [
                                ...List.generate(
                                  questions.length,
                                  (index) => buildQuestionBox(index),
                                ),
                                const SizedBox(height: 20),
                              ],
                            ),
                          ),
              ),
            ],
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

  Widget buildQuestionBox(int index) {
    bool isCorrect = selectedAnswers[index] == correctAnswers[index];
    bool isWrong = selectedAnswers[index] != null &&
        selectedAnswers[index] != correctAnswers[index];

    Color borderColor = AppColors.grey;
    Color bgColor = AppColors.white;
    if (isCorrect) {
      borderColor = Colors.green;
      bgColor = Colors.green.shade50;
    }
    if (isWrong) {
      borderColor = Colors.red;
      bgColor = Colors.red.shade50;
    }

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 2),
        boxShadow: [
          BoxShadow(
            color: borderColor.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  gradient: AppColors.cardGradient,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "Q${index + 1}",
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
              ),
              if (isCorrect)
                Container(
                  margin: const EdgeInsets.only(left: 12),
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.check, color: AppColors.white, size: 16),
                ),
              if (isWrong)
                Container(
                  margin: const EdgeInsets.only(left: 12),
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.close, color: AppColors.white, size: 16),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            questions[index]["q"],
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.darkBlue,
            ),
          ),
          const SizedBox(height: 16),
          Column(
            children: questions[index]["options"].entries.map<Widget>((entry) {
              return optionTile(index, entry.key, entry.value);
            }).toList(),
          ),
        ],
      ),
    );
  }

  // Calculate and save performance to Firebase
  Future<void> calculateAndSavePerformance() async {
    
    User? user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    Map<String, int> subjectCorrect = {};
    Map<String, int> subjectTotal = {};

    for (int i = 0; i < selectedAnswers.length; i++) {
      if (selectedAnswers[i] != null && i < subjects.length && i < correctAnswers.length) {
        String subject = subjects[i];
        subjectTotal[subject] = (subjectTotal[subject] ?? 0) + 1;
        
        if (selectedAnswers[i] == correctAnswers[i]) {
          subjectCorrect[subject] = (subjectCorrect[subject] ?? 0) + 1;
        }
      }
    }

    Map<String, double> subjectPerformance = {};
    subjectTotal.forEach((subject, total) {
      int correct = subjectCorrect[subject] ?? 0;
      double percentage = (correct / total) * 100;
      subjectPerformance[subject] = percentage;
    });

    if (subjectPerformance.isNotEmpty) {
      try {
        DocumentSnapshot perfDoc = await FirebaseFirestore.instance
            .collection("user_performance")
            .doc(user.uid)
            .get();

        Map<String, dynamic> existingData = {};
        if (perfDoc.exists && perfDoc.data() != null) {
          existingData = perfDoc.data() as Map<String, dynamic>;
        }

        subjectPerformance.forEach((subject, percentage) {
          existingData[subject] = percentage;
        });

        await FirebaseFirestore.instance
            .collection("user_performance")
            .doc(user.uid)
            .set(existingData, SetOptions(merge: true));
      } catch (e) {
        print("Error saving performance: $e");
      }
    }
  }

  Widget optionTile(int qIndex, String key, String value) {
    bool isSelected = selectedAnswers[qIndex] == key;
    bool isCorrect = key == correctAnswers[qIndex];
    bool isWrong = isSelected && key != correctAnswers[qIndex];

    Color optionColor = AppColors.white;
    Color borderColor = AppColors.grey.withOpacity(0.3);
    Color textColor = AppColors.darkBlue;
    
    if (isSelected) {
      if (isCorrect) {
        optionColor = Colors.green.shade50;
        borderColor = Colors.green;
        textColor = Colors.green.shade900;
      } else if (isWrong) {
        optionColor = Colors.red.shade50;
        borderColor = Colors.red;
        textColor = Colors.red.shade900;
      }
    }

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedAnswers[qIndex] = key;
        });
        calculateAndSavePerformance();
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: optionColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: borderColor,
            width: isSelected ? 2.5 : 1.5,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: borderColor.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                gradient: isSelected
                    ? (isCorrect
                        ? LinearGradient(colors: [Colors.green, Colors.green.shade700])
                        : LinearGradient(colors: [Colors.red, Colors.red.shade700]))
                    : LinearGradient(colors: [AppColors.grey.withOpacity(0.2), AppColors.grey.withOpacity(0.1)]),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  key,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: isSelected
                        ? AppColors.white
                        : AppColors.darkBlue,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                value,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                  color: textColor,
                ),
              ),
            ),
            if (isSelected)
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: isCorrect ? Colors.green : Colors.red,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isCorrect ? Icons.check : Icons.close,
                  color: AppColors.white,
                  size: 18,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

