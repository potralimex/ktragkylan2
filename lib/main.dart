import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// ================= MODEL =================
class Lesson {
  final String title;
  final String description;
  final String content;
  final String image;

  Lesson({
    required this.title,
    required this.description,
    required this.content,
    required this.image,
  });
}

// ================= DATA =================
List<Lesson> lessons = [
  Lesson(
    title: "Lesson 1: Greetings",
    description: "Learn how to greet people",
    content:
        "Hello, Hi, Good morning, Good afternoon, Good evening.\n\nThese are common ways to greet people in English.",
    image:
        "https://images.unsplash.com/photo-1522202176988-66273c2fd55f",
  ),
  Lesson(
    title: "Lesson 2: Numbers",
    description: "Learn numbers in English",
    content:
        "One, Two, Three, Four, Five...\n\nNumbers are used in daily communication.",
    image:
        "https://images.unsplash.com/photo-1503676260728-1c00da094a0b",
  ),
  Lesson(
    title: "Lesson 3: Colors",
    description: "Learn colors",
    content:
        "Red, Blue, Green, Yellow...\n\nColors help describe things around us.",
    image:
        "https://images.unsplash.com/photo-1492724441997-5dc865305da7",
  ),
];

// ================= APP =================
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'English Lessons',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: LessonListScreen(),
    );
  }
}

// ================= LIST SCREEN =================
class LessonListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("English Lessons"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: lessons.length,
        itemBuilder: (context, index) {
          final lesson = lessons[index];

          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            elevation: 4,
            child: InkWell(
              borderRadius: BorderRadius.circular(15),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => LessonDetailScreen(lesson: lesson),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // IMAGE
                  ClipRRect(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(15)),
                    child: Image.network(
                      lesson.image,
                      height: 160,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  Padding(
                    padding: EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          lesson.title,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          lesson.description,
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// ================= DETAIL SCREEN =================
class LessonDetailScreen extends StatelessWidget {
  final Lesson lesson;

  LessonDetailScreen({required this.lesson});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(lesson.title),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              lesson.image,
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lesson.title,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    lesson.content,
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}