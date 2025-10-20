import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:stage1task/data/quiz_data.dart';
import 'package:stage1task/model/question_mode.dart';
import 'package:stage1task/screens/result_screen.dart';
import 'package:stage1task/styles/colors.dart';
import 'package:stage1task/utils/utils.dart';
import 'dart:developer' as log;

class QuizScreen extends StatefulWidget {
  final String userName;

  const QuizScreen({super.key, required this.userName});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestion = 0;
  late List<int?> selectedAnswers;
  int _countdownSeconds = 10;
  Timer? _countdownTimer;
  List<Question> questions = [];

  int? selectedOption;
  bool showResults = false;

  @override
  void initState() {
    super.initState();
    questions = getRandomQuestions();
    selectedAnswers = List<int?>.filled(questions.length, null);

    _startQuestionTimer();
  }

  List<Question> getRandomQuestions() {
    final random = Random();

    final shuffled = List<Question>.from(quizQuestions)..shuffle(random);
    return shuffled.take(10).toList();
  }

  void _startQuestionTimer() {
    _countdownSeconds = 10;
    _countdownTimer?.cancel();
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() {
        if (_countdownSeconds > 0) {
          _countdownSeconds--;
        } else {
          _autoNext();
        }
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _selectOption(int idx) {
    setState(() => selectedOption = idx);
  }

  void _next() {
    if (selectedOption == null) return;
    selectedAnswers[currentQuestion] = selectedOption;
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedOption = selectedAnswers[currentQuestion];
      });
      _startQuestionTimer();
    } else {
      _navigateToResults();
    }
  }

  void _navigateToResults() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => ResultsScreen(
          userName: widget.userName,

          selectedAnswers: selectedAnswers,
          answeredQuestions: questions,
        ),
      ),
    );
  }

  void _autoNext() {
    selectedAnswers[currentQuestion] = selectedOption;

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedOption = selectedAnswers[currentQuestion];
      });
      _startQuestionTimer();
    } else {
      _countdownTimer?.cancel();
      _navigateToResults();
    }
  }

  void _previous() {
    if (currentQuestion == 0) return;
    selectedAnswers[currentQuestion] = selectedOption;
    setState(() {
      currentQuestion--;
      selectedOption = selectedAnswers[currentQuestion];
    });
    _startQuestionTimer();
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestion];
    log.log('Building question ${currentQuestion + 1}');
    final answeredCount = selectedAnswers.where((a) => a != null).length;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Card(
              color: AppColors.yellow300,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              elevation: 8,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),

                      decoration: BoxDecoration(
                        color: AppColors.yellow500,

                        boxShadow: [
                          BoxShadow(
                            color: AppColors.black,
                            spreadRadius: 1,

                            offset: const Offset(7, 7),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.bolt, color: Colors.yellow),
                              const SizedBox(width: 8),
                              const Text(
                                'Tech Trivia',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.timer,
                                      color: Colors.white,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      formatTime(_countdownSeconds),
                                      style: TextStyle(
                                        color: _countdownSeconds <= 3
                                            ? Colors.red
                                            : Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                child: Text(
                                  '${currentQuestion + 1}/${questions.length}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Progress
                    Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Progress: ${(((currentQuestion + 1) / questions.length) * 100).toInt()}%',
                              style: const TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'Answered: $answeredCount/${questions.length}',
                              style: const TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: questions.asMap().entries.map((entry) {
                            final index = entry.key;
                            return Expanded(
                              child: Container(
                                height: 8,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: index < currentQuestion
                                      ? Colors.green
                                      : index == currentQuestion
                                      ? AppColors.gray200
                                      : AppColors.gray800.withValues(
                                          alpha: 0.3,
                                        ),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.purple[100],
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            question.category,
                            style: const TextStyle(color: Colors.purple),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: question.difficulty == 'Easy'
                                ? Colors.green[100]
                                : question.difficulty == 'Medium'
                                ? Colors.yellow[100]
                                : Colors.red[100],
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            question.difficulty,
                            style: TextStyle(
                              color: question.difficulty == 'Easy'
                                  ? Colors.green
                                  : question.difficulty == 'Medium'
                                  ? Colors.yellow[700]
                                  : Colors.red,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Question
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.yellow500,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.black,
                            spreadRadius: 1,

                            offset: const Offset(7, 7),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.2),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.bolt,
                                  color: Colors.yellow,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Question ${currentQuestion + 1}',
                                style: const TextStyle(
                                  color: AppColors.white,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            question.question,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Options
                    ...question.options.asMap().entries.map((entry) {
                      final index = entry.key;
                      final option = entry.value;
                      final isSelected = selectedOption == index;
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: ElevatedButton(
                          onPressed: () => _selectOption(index),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isSelected
                                ? AppColors.yellow500
                                : Colors.white,
                            foregroundColor: isSelected
                                ? Colors.white
                                : Colors.black,
                            side: BorderSide(
                              color: isSelected
                                  ? AppColors.yellow300
                                  : Colors.grey,
                            ),
                            padding: const EdgeInsets.all(16),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: isSelected
                                      ? Colors.white
                                      : Colors.purple[100],
                                ),
                                child: Center(
                                  child: Text(
                                    String.fromCharCode(
                                      65 + index,
                                    ), // A, B, C, D
                                    style: TextStyle(
                                      color: isSelected
                                          ? AppColors.yellow500
                                          : Colors.purple[800],
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Text(
                                  option,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    const SizedBox(height: 24),
                    // Navigation
                    Row(
                      children: [
                        if (currentQuestion > 0)
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _previous,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: AppColors.yellow500,
                                side: const BorderSide(
                                  color: AppColors.yellow500,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(Icons.chevron_left),
                                  SizedBox(width: 8),
                                  Text('Back'),
                                ],
                              ),
                            ),
                          ),
                        if (currentQuestion > 0) const SizedBox(width: 16),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: selectedOption == null ? null : _next,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: selectedOption == null
                                  ? Colors.grey
                                  : AppColors.yellow500,
                              foregroundColor: Colors.white,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  currentQuestion == questions.length - 1
                                      ? 'Finish Quiz'
                                      : 'Next Question',
                                ),
                                if (currentQuestion < questions.length - 1)
                                  const Icon(Icons.chevron_right),
                                if (currentQuestion == questions.length - 1)
                                  const Icon(Icons.emoji_events),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
