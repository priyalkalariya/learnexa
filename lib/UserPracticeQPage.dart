import 'package:flutter/material.dart';

class userpracticequestion extends StatefulWidget {
  @override
  _userpracticequestionState createState() => _userpracticequestionState();
}

class _userpracticequestionState extends State<userpracticequestion> {
  // Selected answers for each question
  List<String?> selectedAnswers = List.filled(5, null);

  // Correct answers
  List<String> correctAnswers = ["A", "A", "A", "A", "A"];

  // Question data
  final List<Map<String, dynamic>> questions = [
    {
      "q": "1. What is the software development process?",
      "options": {"A": "Testing", "B": "Deployment", "C": "Coding", "D": "Analysis"},
    },
    {
      "q": "2. What is OOP?",
      "options": {
        "A": "Object Oriented Programming",
        "B": "Old Operation Process",
        "C": "Only Output Program",
        "D": "Open Online Project"
      },
    },
    {
      "q": "3. Which one is a programming language?",
      "options": {"A": "Java", "B": "CSS", "C": "HTML", "D": "Photoshop"},
    },
    {
      "q": "4. Which of these is a database?",
      "options": {"A": "MySQL", "B": "Chrome", "C": "Android", "D": "YouTube"},
    },
    {
      "q": "5. Which one is used for version control?",
      "options": {"A": "Git", "B": "Excel", "C": "Word", "D": "PowerPoint"},
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: Icon(Icons.arrow_back, color: Colors.black),
        title: Text("Practice Questions",
            style: TextStyle(color: Colors.black, fontSize: 20)),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(12),
        child: Column(
          children: List.generate(
            5,
                (index) => buildQuestionBox(index),
          ),
        ),
      ),
    );
  }

  // 👉 MAIN BOX UI (same size, same color, same design)
  Widget buildQuestionBox(int index) {
    bool isCorrect = selectedAnswers[index] == correctAnswers[index];
    bool isWrong = selectedAnswers[index] != null &&
        selectedAnswers[index] != correctAnswers[index];

    Color boxColor = Colors.purple.shade200; // SAME FOR ALL

    if (isCorrect) boxColor = Colors.green.shade300;
    if (isWrong) boxColor = Colors.red.shade300;

    return Container(
      width: double.infinity,
      height: 260, // FIXED HEIGHT → SAME BOX SIZE
      margin: EdgeInsets.only(bottom: 20),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: boxColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // QUESTION TEXT
          Text(
            questions[index]["q"],
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 10),

          // OPTIONS LIST (A, B, C, D)
          Column(
            children: questions[index]["options"].entries.map<Widget>((entry) {
              return optionTile(index, entry.key, entry.value);
            }).toList(),
          ),
        ],
      ),
    );
  }

  // 👉 EACH OPTION BUTTON
  Widget optionTile(int qIndex, String key, String value) {
    bool isSelected = selectedAnswers[qIndex] == key;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedAnswers[qIndex] = key;
        });
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 5),
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white70,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Text("$key. ",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            Text(value, style: TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
