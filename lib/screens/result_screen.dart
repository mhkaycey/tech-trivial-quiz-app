import 'package:flutter/material.dart';
import 'package:stage1task/model/question_mode.dart';

import 'package:stage1task/screens/welcome_screen.dart';
import 'package:stage1task/styles/colors.dart';

class ResultsScreen extends StatelessWidget {
  final String userName;

  final List<int?> selectedAnswers;
  final List<Question> answeredQuestions;

  const ResultsScreen({
    super.key,
    required this.userName,

    required this.selectedAnswers,
    required this.answeredQuestions,
  });

  int _calculateScore() {
    var score = 0;
    for (var i = 0; i < answeredQuestions.length; i++) {
      if (selectedAnswers[i] == answeredQuestions[i].correct) score++;
    }
    return score;
  }

  Map<String, Map<String, int>> _categoryScores() {
    final Map<String, Map<String, int>> categories = {};
    for (var i = 0; i < answeredQuestions.length; i++) {
      final q = answeredQuestions[i];
      categories.putIfAbsent(q.category, () => {'correct': 0, 'total': 0});
      categories[q.category]!['total'] = categories[q.category]!['total']! + 1;
      if (selectedAnswers[i] == q.correct) {
        categories[q.category]!['correct'] =
            categories[q.category]!['correct']! + 1;
      }
    }
    return categories;
  }

  @override
  Widget build(BuildContext context) {
    final score = _calculateScore();
    final percent = ((score / answeredQuestions.length) * 100).round();
    final categories = _categoryScores();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Results',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // header
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.yellow500,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black,
                        blurRadius: 1,
                        offset: const Offset(7, 7),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Quiz Complete, $userName!',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$score/${answeredQuestions.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                    ],
                  ),
                ),

                const SizedBox(height: 12),

                // stats grid
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _statTile('Correct', '$score'),
                    _statTile('Wrong', '${answeredQuestions.length - score}'),
                    _statTile('Score', '$percent%'),
                    // _statTile('Time', _formatTime(timeSpent)),
                  ],
                ),

                const SizedBox(height: 12),

                // category performance
                Card(
                  color: AppColors.white,
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Performance by Category',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        ...categories.entries.map((e) {
                          final correct = e.value['correct']!;
                          final total = e.value['total']!;
                          final pct = (correct / total) * 100;
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 6),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(child: Text(e.key)),
                                const SizedBox(width: 12),
                                Expanded(
                                  flex: 2,
                                  child: LinearProgressIndicator(
                                    value: pct / 100,
                                    minHeight: 10,
                                    backgroundColor: AppColors.gray200,
                                    color: AppColors.yellow500,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Text('$correct/$total'),
                              ],
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // question review
                const Text(
                  'Question Review',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                ...List.generate(answeredQuestions.length, (i) {
                  final q = answeredQuestions[i];
                  final isCorrect = selectedAnswers[i] == q.correct;
                  return Card(
                    color: AppColors.white,
                    elevation: 2,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: isCorrect
                            ? AppColors.green500
                            : AppColors.red500,
                        child: Icon(
                          isCorrect ? Icons.check : Icons.close,
                          color: AppColors.white,
                        ),
                      ),
                      title: Text('${i + 1}. ${q.question}'),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 6),
                          Text(
                            'Your answer: ${selectedAnswers[i] != null ? q.options[selectedAnswers[i]!] : '—'}',
                            style: TextStyle(
                              color: isCorrect
                                  ? AppColors.green500
                                  : AppColors.red500,
                            ),
                          ),
                          if (!isCorrect)
                            Text(
                              'Correct: ${q.options[q.correct]}',
                              style: const TextStyle(color: AppColors.green500),
                            ),
                          const SizedBox(height: 6),
                          Text('Category: ${q.category} • ${q.difficulty}'),
                        ],
                      ),
                    ),
                  );
                }),

                const SizedBox(height: 12),

                // actions
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (_) => const WelcomeScreen(),
                          ),
                        ),
                        child: const Text('Try Again'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _statTile(String title, String value) => Expanded(
    child: Card(
      color: AppColors.white,
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Text(
              value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(title),
          ],
        ),
      ),
    ),
  );
}
