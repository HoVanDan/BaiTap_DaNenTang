import 'package:flutter/material.dart';

void main() => runApp(const QuizApp());

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final List<Map<String, Object>> _questions = [
    {'question': 'Flutter được phát triển bởi Google?', 'answer': true},
    {'question': 'Ngôn ngữ chính của Flutter là Java?', 'answer': false},
    {'question': 'Widget trong Flutter là bất biến (immutable)?', 'answer': true},
    {'question': 'Flutter chỉ chạy được trên Android?', 'answer': false},
    {'question': 'StatelessWidget có thể thay đổi trạng thái?', 'answer': false},
  ];

  int _questionIndex = 0;
  int _score = 0;

  void _checkAnswer(bool userAnswer) {
    bool correctAnswer = _questions[_questionIndex]['answer'] as bool;

    if (userAnswer == correctAnswer) {
      _score++;
    }

    setState(() {
      _questionIndex++;
    });

    if (_questionIndex >= _questions.length) {
      _showResult();
    }
  }

  void _showResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text('Kết quả'),
        content: Text('Bạn đúng $_score / ${_questions.length} câu'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              _resetQuiz();
            },
            child: const Text('Làm lại'),
          ),
        ],
      ),
    );
  }

  void _resetQuiz() {
    setState(() {
      _questionIndex = 0;
      _score = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade900,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: _questionIndex < _questions.length
              ? Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _questions[_questionIndex]['question'] as String,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () => _checkAnswer(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Đúng', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () => _checkAnswer(false),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Sai', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 30),
              Text(
                'Điểm: $_score',
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
            ],
          )
              : const SizedBox.shrink(),
        ),
      ),
    );
  }
}
