import 'package:flutter/material.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portfolio',
      theme: ThemeData(
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF4FFF4),
        fontFamily: 'Arial',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<String> skills = const [
    "Python",
    "Dart",
    "Flutter",
    "C",
    "Machine Learning",
    "Deep Learning",
    "SQL",
    "DBMS",
    "DSA"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [

            // NAVBAR
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 60,
                vertical: 25,
              ),
              child: Row(
                children: [
                  const Text(
                    "Portfolio",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  navItem("Home"),
                  navItem("Skills"),
                  navItem("Education"),
                  navItem("Projects"),
                  navItem("Contact"),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // ABOUT SECTION
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 80),
              child: Row(
                children: [

                  // LEFT SIDE
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [

                        const Text(
                          "About Me",
                          style: TextStyle(
                            fontSize: 56,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          "I'm Anannya MK, AI & Data Science Engineering Student from Kerala, India",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 25),

                        const Text(
                          "Passionate about Artificial Intelligence, Machine Learning, Flutter Development, and Software Engineering. I enjoy building innovative applications and solving real-world problems through technology.",
                          style: TextStyle(
                            fontSize: 18,
                            height: 1.8,
                            color: Colors.black54,
                          ),
                        ),

                        const SizedBox(height: 35),

                        Row(
                          children: [
                            ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor:
                                    Colors.green.shade600,
                                padding:
                                    const EdgeInsets.symmetric(
                                  horizontal: 30,
                                  vertical: 18,
                                ),
                                shape:
                                    RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(
                                          30),
                                ),
                              ),
                              child: const Text(
                                "Get In Touch",
                                style: TextStyle(
                                  color: Colors.white,
                                ),
                              ),
                            ),

                            const SizedBox(width: 20),

                            OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                padding:
                                    const EdgeInsets.symmetric(
                                  horizontal: 30,
                                  vertical: 18,
                                ),
                                shape:
                                    RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(
                                          30),
                                ),
                              ),
                              child: const Text(
                                "View Resume",
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 40),

                  // RIGHT SIDE IMAGE
                  Expanded(
                    child: Container(
                      height: 350,
                      decoration: BoxDecoration(
                        color: Colors.green.shade50,
                        borderRadius:
                            BorderRadius.circular(20),
                      ),
                      child: const Icon(
                        Icons.person,
                        size: 220,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 80),

            // SKILLS SECTION
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 80,
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [

                  const Text(
                    "Skills & Technologies",
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: skills.map((skill) {
                      return Container(
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(25),
                          border: Border.all(
                            color: Colors.green.shade200,
                          ),
                        ),
                        child: Text(
                          skill,
                          style: const TextStyle(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 80),

            // EDUCATION
            sectionTitle("Education"),

            sectionCard(
              title: "B.Tech AI & DATA SCIENCE ",
              subtitle:
                  "APJ Abdul Kalam Technological University",
              description:
                  "currently studying in Sree Narayana Guru College of Engineering and Technology",
            ),

            // PROJECTS
            sectionTitle("Projects"),

            sectionCard(
              title: "Portfolio Website",
              subtitle: "Flutter Web",
              description:
                  "Responsive personal portfolio website showcasing skills and projects.",
            ),

            const SizedBox(height: 80),

            // CONTACT
            Container(
              width: double.infinity,
              color: Colors.green.shade50,
              padding: const EdgeInsets.all(50),
              child: const Column(
                children: [
                  Text(
                    "Contact Me",
                    style: TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Email: su9746rm333@gmail.com",
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "LinkedIn: linkedin.com/in/Anannya MK",
                    style: TextStyle(fontSize: 18),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "GitHub: github.com/Anannya MK",
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget navItem(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 80,
        bottom: 20,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 38,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget sectionCard({
    required String title,
    required String subtitle,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 80,
        vertical: 10,
      ),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            blurRadius: 8,
            color: Colors.black12,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.blue,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: const TextStyle(
              fontSize: 16,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}