/*import 'package:flutter/material.dart';
import 'chapter_screen.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.switchScreen, {super.key});

  final void Function() switchScreen;

  final List<String> subjects = const [
    'Math',
    'Science',
    'History',
    'English',
    'Geography',
    'Economics',
  ];

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Welcome Suhani',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white, // better for gradient bg
            ),
          ),
          const SizedBox(height: 20),
          Image.asset(
            'assets/images/quiz2.png',
            width: 300,
            color: const Color.fromARGB(157, 234, 228, 227),
          ),
          const SizedBox(height: 40),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GridView.builder(
              shrinkWrap: true,
              itemCount: subjects.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 2.5,
              ),
              itemBuilder: (ctx, index) {
                final subject = subjects[index];
                return Center(
                  child: ElevatedButton(
                    onPressed: switchScreen, // or navigate to chapters
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 33, 37, 107),
                      shape: StadiumBorder(),
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 7),
                      minimumSize: const Size(10, 30),
                    ),
                    child: Text(
                      subject,
                      style: const TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
} 
*/
import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  Widget build(context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Welcome Student !',
            style: TextStyle(
                color: Colors.amberAccent,
                fontWeight: FontWeight.bold,
                fontSize: 30),
          ),
          const SizedBox(height: 40),
          Image.asset('assets/images/quiz1.jpeg',
              width: 300, color: const Color.fromARGB(157, 234, 228, 227)),
          const SizedBox(height: 80),
          const Text(
            'Quiz time',
            style: TextStyle(
              color: Colors.orange,
              fontSize: 25,
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          OutlinedButton.icon(
            onPressed: startQuiz,
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.deepOrangeAccent,
            ),
            icon: Icon(Icons.access_time_filled),
            label: const Text('Start Quiz'),
          ),
        ],
      ),
    );
  }
}
