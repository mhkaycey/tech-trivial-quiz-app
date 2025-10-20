import 'package:flutter/material.dart';
import 'package:stage1task/screens/quiz_screen.dart';
import 'package:stage1task/styles/colors.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final userName = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  void _startQuiz() {
    final name = userName.text.trim();
    if (name.isEmpty) return;
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => QuizScreen(userName: name)));
  }

  @override
  Widget build(BuildContext context) {
    final username = userName.text.trim();
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 540),
            child: Card(
              color: AppColors.white,
              shadowColor: AppColors.gray800,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),

              elevation: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 24,
                      horizontal: 20,
                    ),
                    decoration: const BoxDecoration(
                      color: AppColors.yellow500,

                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24),
                      ),
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        Text(
                          'Tech Trivia Challenge',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                                color: AppColors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Prove your tech expertise!',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(color: AppColors.white),
                        ),
                      ],
                    ),
                  ),

                  // form
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      spacing: 16,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextField(
                          controller: userName,
                          onChanged: (value) => setState(() {}),
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.person),
                            hintText: 'Enter User Name',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(12),
                              ),
                            ),
                          ),
                        ),

                        Center(
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppColors.yellow500,

                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.black,
                                  spreadRadius: 1,

                                  offset: const Offset(7, 7),
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Column(
                                  children: [
                                    const Icon(Icons.bolt),
                                    Text('10 Questions'),
                                  ],
                                ),
                                Column(
                                  children: const [
                                    Icon(Icons.timer),
                                    Text(
                                      'Timed',
                                      // style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),

                        ElevatedButton(
                          onPressed: username.isEmpty ? null : _startQuiz,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: username.isEmpty
                                ? AppColors.gray200
                                : AppColors.yellow500,
                            foregroundColor: Colors.white,
                            shadowColor: AppColors.black,
                            elevation: 6,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.bolt),
                              const SizedBox(width: 8),
                              Text(
                                username.isEmpty
                                    ? 'Start Quiz'
                                    : 'Let\'s Go, $username!',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
