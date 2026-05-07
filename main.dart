import 'package:flutter/material.dart';

// MAIN FUNCTION
// Starting point of the Flutter app
void main() {
  runApp(const FeelGood());
}

// MAIN APP CLASS
class FeelGood extends StatelessWidget {
  const FeelGood({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp is the root widget of the app
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "FeelGood",

      // First screen of the app
      home: const HomePage(),
    );
  }
}

// HOME PAGE
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // LIST OF DATA
  // Each item contains title, description and image
  final List<Map<String, String>> doThat = const [
    {
      "title": "Sad / Low",
      "desc":
          "Talk to someone, go outside, sleep properly, don’t isolate yourself.",
      "image":
          "https://images.unsplash.com/photo-1517841905240-472988babdf9?q=80&w=1000",
    },
    {
      "title": "Anxious / Overthinking",
      "desc": "Deep breathing, write thoughts down, focus on one small task.",
      "image":
          "https://images.unsplash.com/photo-1493836512294-502baa1986e2?q=80&w=1000",
    },
    {
      "title": "Angry",
      "desc":
          "Stay quiet for a few minutes, drink water, avoid instant reactions.",
      "image":
          "https://images.unsplash.com/photo-1500648767791-00dcc994a43e?q=80&w=1000",
    },
    {
      "title": "Lonely",
      "desc":
          "Call a friend/family member, join activities, spend less time scrolling.",
      "image":
          "https://images.unsplash.com/photo-1516589178581-6cd7833ae3b2?q=80&w=1000",
    },
    {
      "title": "Tired / Burned Out",
      "desc": "Rest, eat well, take breaks, reduce pressure for a day.",
      "image":
          "https://images.unsplash.com/photo-1521737604893-d14cc237f11d?q=80&w=1000",
    },
    {
      "title": "Confused",
      "desc": "Slow down, list options, take advice from trusted people.",
      "image":
          "https://images.unsplash.com/photo-1516321318423-f06f85e504b3?q=80&w=1000",
    },
    {
      "title": "Unmotivated",
      "desc": "Start with very small goals, don’t wait for the perfect mood.",
      "image":
          "https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?q=80&w=1000",
    },
    {
      "title": "Stressed",
      "desc": "Prioritize tasks, exercise a little, avoid multitasking.",
      "image":
          "https://images.unsplash.com/photo-1499750310107-5fef28a66643?q=80&w=1000",
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Scaffold gives the basic structure of the page
    return Scaffold(
      // APP BAR
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("FeelGood"),

        // BUTTONS ON RIGHT SIDE
        actions: [
          // ABOUT BUTTON
          TextButton(
            // When button is clicked
            onPressed: () {
              // Navigator.push opens a new page
              Navigator.push(
                context,

                // MaterialPageRoute creates route animation
                MaterialPageRoute(
                  // Opens AboutPage
                  builder: (context) => const AboutPage(),
                ),
              );
            },

            child: const Text("About", style: TextStyle(color: Colors.white)),
          ),

          // SERVICES BUTTON
          TextButton(
            onPressed: () {
              // Open Services Page
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ServicesPage()),
              );
            },
            child: const Text(
              "Services",
              style: TextStyle(color: Colors.white),
            ),
          ),

          // CONTACT BUTTON
          TextButton(
            onPressed: () {
              // Open Contact Page
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ContactPage()),
              );
            },
            child: const Text("Contact", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),

      // BODY OF PAGE
      body: SingleChildScrollView(
        // Allows scrolling when content is large
        child: Column(
          children: [
            // ================= HEADER =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: Colors.blue.shade100,

              child: const Column(
                children: [
                  // APP TITLE
                  Text(
                    "FeelGood",
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 10),

                  // SUBTITLE
                  Text(
                    "Discover your better side ❤️",
                    style: TextStyle(fontSize: 18),
                  ),
                ],
              ),
            ),

            // ================= CARD SECTION =================
            Padding(
              padding: const EdgeInsets.all(16),

              child: Column(
                // map() loops through all items
                children: doThat.map((item) {
                  // CARD WIDGET
                  return Card(
                    elevation: 5,
                    margin: const EdgeInsets.only(bottom: 20),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // IMAGE SECTION
                        ClipRRect(
                          // Rounded corners for image
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15),
                          ),

                          child: Image.network(
                            // Load image from internet
                            item["image"]!,

                            height: 500,
                            width: double.infinity,

                            // Makes image cover full area
                            fit: BoxFit.cover,
                          ),
                        ),

                        // TEXT SECTION
                        Padding(
                          padding: const EdgeInsets.all(15),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              // TITLE
                              Text(
                                item["title"]!,

                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 10),

                              // DESCRIPTION
                              Text(
                                item["desc"]!,

                                style: const TextStyle(fontSize: 16),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );

                  // Convert all cards into list
                }).toList(),
              ),
            ),

            // ================= FOOTER =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: Colors.blueGrey,

              child: const Column(
                children: [
                  // FOOTER TITLE
                  Text(
                    "FeelGood",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  // FOOTER TEXT
                  Text(
                    "Take care of your mental health every day.",
                    style: TextStyle(color: Colors.white70),
                  ),

                  SizedBox(height: 10),

                  // COPYRIGHT TEXT
                  Text(
                    "© 2026 FeelGood App",
                    style: TextStyle(color: Colors.white54),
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

// ================= ABOUT PAGE =================

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // TOP BAR
      appBar: AppBar(title: const Text("About"), backgroundColor: Colors.blue),

      // PAGE CONTENT
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(20),

          child: Text(
            "FeelGood is a mental wellness app that helps people improve mood and reduce stress.",

            style: TextStyle(fontSize: 22),

            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}

// ================= SERVICES PAGE =================

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Services"),
        backgroundColor: Colors.blue,
      ),

      body: const Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // PAGE TITLE
            Text(
              "Our Services",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 20),

            // SERVICES LIST
            Text("• Mood Improvement Tips", style: TextStyle(fontSize: 20)),

            SizedBox(height: 10),

            Text("• Stress Management", style: TextStyle(fontSize: 20)),

            SizedBox(height: 10),

            Text("• Mental Wellness Advice", style: TextStyle(fontSize: 20)),

            SizedBox(height: 10),

            Text(
              "• Daily Self-Care Activities",
              style: TextStyle(fontSize: 20),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= CONTACT PAGE =================

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contact"),
        backgroundColor: Colors.blue,
      ),

      body: const Center(
        child: Text(
          "Email: support@feelgood.com",

          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}