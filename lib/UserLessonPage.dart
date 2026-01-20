import 'package:flutter/material.dart';
import 'package:learnexa/UserHomePage.dart';
import 'package:learnexa/UserRateus.dart';


class userlesson extends StatelessWidget {
  const userlesson({super.key});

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
            image: AssetImage("asset/registerui.png"), // background
            fit: BoxFit.cover,
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // TOP BAR
                Row(
                  children: const [
                    Icon(Icons.arrow_back_ios_new),
                    SizedBox(width: 10),
                    Text(
                      "Lessons",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    )
                  ],
                ),

                const SizedBox(height: 35),

                // LESSONS BUTTONS GRID
                Wrap(
                  spacing: 20,
                  runSpacing: 20,
                  children: const [
                    LessonButton(title: "DBMS"),
                    LessonButton(title: "JAVA"),
                    LessonButton(title: ".NET"),
                    LessonButton(title: "C++"),
                  ],
                )
              ],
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
                print("Profile clicked");
                // Navigator.push(context, MaterialPageRoute(builder: (_) => ProfilePage()));
              },
            ),

            /// HOME
            IconButton(
              icon: const Icon(Icons.home, size: 28),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => UserHomePage()));
              },
            ),

            /// STAR / RATING
            IconButton(
              icon: const Icon(Icons.star, size: 28),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => UserRateus()));
              },
            ),

            /// INFO PAGE
            IconButton(
              icon: const Icon(Icons.info_outline, size: 28),
              onPressed: () {
                print("Info clicked");
                // Navigator.push(context, MaterialPageRoute(builder: (_) => InfoPage()));
              },
            ),
          ],
        ),
      ),
    );
  }
}

class LessonButton extends StatelessWidget {
  final String title;

  const LessonButton({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        color: Colors.purple.shade200,
        borderRadius: BorderRadius.circular(40), // round pill shape
      ),
      child: Center(
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
