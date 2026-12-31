import 'package:flutter/material.dart';
import '../core/theme/app_animations.dart';
import '../core/theme/app_theme.dart';
import '../models/quiz_question_model.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const List<QuizQuestion> _questions = [
    QuizQuestion(
      category: 'Traffic Rules',
      question:
          'What is the legal blood alcohol content (BAC) limit for driving in India?',
      options: [
        '50 mg per 100 ml of blood',
        '30 mg per 100 ml of blood',
        '80 mg per 100 ml of blood',
        '100 mg per 100 ml of blood',
      ],
      correctIndex: 1,
      explanation:
          'Under Section 185 of the Motor Vehicles Act, driving with BAC above 30 mg per 100 ml is an offence.',
    ),
    QuizQuestion(
      category: 'Indian Laws',
      question: 'Which helpline number is India’s unified emergency number?',
      options: ['100', '108', '112', '1930'],
      correctIndex: 2,
      explanation:
          '112 is India’s unified emergency number for Police, Fire, and Ambulance services.',
    ),
    QuizQuestion(
      category: 'Safety',
      question: 'Which number should you call immediately to report online financial fraud?',
      options: ['1930', '1098', '1915', '15100'],
      correctIndex: 0,
      explanation:
          'Calling 1930 or reporting at cybercrime.gov.in helps freeze fraudulent transactions quickly.',
    ),
    QuizQuestion(
      category: 'Indian Laws',
      question:
          'Under which Act is a workplace required to have an Internal Complaints Committee (ICC)?',
      options: [
        'Consumer Protection Act, 2019',
        'POSH Act, 2013',
        'Right to Education Act, 2009',
        'Motor Vehicles Act, 1988',
      ],
      correctIndex: 1,
      explanation:
          'The Sexual Harassment of Women at Workplace (Prevention, Prohibition and Redressal) Act, 2013 mandates an ICC.',
    ),
    QuizQuestion(
      category: 'Traffic Rules',
      question: 'Are digital Driving Licence and RC in DigiLocker legally valid in India?',
      options: [
        'Yes, they are legally valid nationwide',
        'No, only physical cards are accepted',
        'Valid only on national highways',
        'Valid only for four-wheelers',
      ],
      correctIndex: 0,
      explanation:
          'Electronic copies of Driving Licence, RC, and Insurance in DigiLocker or mParivahan are legally valid.',
    ),
  ];

  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _completed = false;

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      if (index == _questions[_currentIndex].correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < _questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      setState(() => _completed = true);
    }
  }

  void _restartQuiz() {
    setState(() {
      _currentIndex = 0;
      _score = 0;
      _selectedOption = null;
      _completed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_completed) {
      final percent = ((_score / _questions.length) * 100).round();
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz Result')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: FadeSlideTransition(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.emoji_events_rounded,
                        size: 64,
                        color: AppTheme.primaryBlue,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'You scored $_score / ${_questions.length}',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textDark,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '$percent% Accuracy',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primaryBlue,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ElevatedButton.icon(
                        onPressed: _restartQuiz,
                        icon: const Icon(Icons.refresh_rounded),
                        label: const Text('Retake Quiz'),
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

    final question = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / _questions.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Legal & Safety Quiz')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                borderRadius: BorderRadius.circular(8),
                backgroundColor: AppTheme.lightBlue,
                color: AppTheme.primaryBlue,
              ),
              const SizedBox(height: 12),
              Text(
                'Question ${_currentIndex + 1} of ${_questions.length} • ${question.category}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primaryBlue,
                ),
              ),
              const SizedBox(height: 12),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Text(
                    question.question,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textDark,
                      height: 1.35,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ...List.generate(question.options.length, (i) {
                final isSelected = _selectedOption == i;
                final isCorrect = i == question.correctIndex;
                Color borderColor = AppTheme.primaryBlue.withValues(alpha: 0.2);
                Color fillColor = AppTheme.surfaceWhite;

                if (_selectedOption != null) {
                  if (isCorrect) {
                    borderColor = Colors.green;
                    fillColor = Colors.green.withValues(alpha: 0.1);
                  } else if (isSelected) {
                    borderColor = Colors.red;
                    fillColor = Colors.red.withValues(alpha: 0.1);
                  }
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: InkWell(
                    onTap: () => _selectOption(i),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: fillColor,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: borderColor, width: 1.5),
                      ),
                      child: Text(
                        question.options[i],
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.textDark,
                        ),
                      ),
                    ),
                  ),
                );
              }),
              if (_selectedOption != null) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: AppTheme.lightBlue,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    question.explanation,
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppTheme.textDark,
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _nextQuestion,
                  child: Text(
                    _currentIndex < _questions.length - 1
                        ? 'Next Question'
                        : 'View Results',
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
