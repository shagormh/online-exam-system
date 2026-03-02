import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/auto_submit_dialog_widget.dart';
import './widgets/bottom_nav_widget.dart';
import './widgets/question_card_widget.dart';
import './widgets/question_palette_widget.dart';
import './widgets/timer_header_widget.dart';

class ExamInterfaceScreen extends StatefulWidget {
  const ExamInterfaceScreen({super.key});

  @override
  State<ExamInterfaceScreen> createState() => _ExamInterfaceScreenState();
}

class _ExamInterfaceScreenState extends State<ExamInterfaceScreen>
    with WidgetsBindingObserver {
  late Timer _timer;
  int _remainingSeconds = 45 * 60; // 45 minutes
  int _currentQuestionIndex = 0;
  bool _showPalette = false;
  bool _isSubmitting = false;
  bool _examSubmitted = false;

  final List<Map<String, dynamic>> _questions = [
    {
      "id": 1,
      "question":
          "Which data structure uses LIFO (Last In First Out) principle?",
      "options": ["Queue", "Stack", "Linked List", "Tree"],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 2,
      "question": "What is the time complexity of binary search algorithm?",
      "options": ["O(n)", "O(n²)", "O(log n)", "O(n log n)"],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 3,
      "question":
          "Which of the following is NOT an object-oriented programming concept?",
      "options": [
        "Encapsulation",
        "Polymorphism",
        "Compilation",
        "Inheritance",
      ],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 4,
      "question":
          "In SQL, which command is used to retrieve data from a database?",
      "options": ["INSERT", "UPDATE", "SELECT", "DELETE"],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 5,
      "question": "What does HTTP stand for?",
      "options": [
        "HyperText Transfer Protocol",
        "High Transfer Text Protocol",
        "HyperText Transmission Protocol",
        "High Text Transfer Protocol",
      ],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 6,
      "question":
          "Which sorting algorithm has the best average-case time complexity?",
      "options": [
        "Bubble Sort",
        "Insertion Sort",
        "Merge Sort",
        "Selection Sort",
      ],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 7,
      "question": "What is the primary purpose of an operating system?",
      "options": [
        "Run applications",
        "Manage hardware resources",
        "Provide internet access",
        "Store data permanently",
      ],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 8,
      "question":
          "Which protocol is used for secure communication over the internet?",
      "options": ["FTP", "HTTP", "HTTPS", "SMTP"],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 9,
      "question": "What is a primary key in a relational database?",
      "options": [
        "A key that can be null",
        "A unique identifier for each record",
        "A foreign key reference",
        "An index key",
      ],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 10,
      "question": "Which of the following is a compiled programming language?",
      "options": ["Python", "JavaScript", "Ruby", "C++"],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 11,
      "question": "What does RAM stand for?",
      "options": [
        "Random Access Memory",
        "Read Access Memory",
        "Rapid Access Module",
        "Random Array Memory",
      ],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 12,
      "question":
          "Which design pattern ensures only one instance of a class exists?",
      "options": ["Factory", "Observer", "Singleton", "Decorator"],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 13,
      "question": "What is the purpose of a firewall in network security?",
      "options": [
        "Speed up internet connection",
        "Monitor and control network traffic",
        "Store backup data",
        "Encrypt files",
      ],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 14,
      "question": "Which HTML tag is used to create a hyperlink?",
      "options": ["<link>", "<href>", "<a>", "<url>"],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 15,
      "question": "What is recursion in programming?",
      "options": [
        "A loop that runs indefinitely",
        "A function that calls itself",
        "A method to sort arrays",
        "A type of variable",
      ],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 16,
      "question": "Which layer of the OSI model handles routing?",
      "options": ["Physical", "Data Link", "Network", "Transport"],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 17,
      "question": "What is the difference between == and === in JavaScript?",
      "options": [
        "No difference",
        "=== checks type and value, == only checks value",
        "== checks type and value, === only checks value",
        "=== is used for strings only",
      ],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 18,
      "question":
          "Which data structure is best for implementing a priority queue?",
      "options": ["Array", "Linked List", "Heap", "Stack"],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 19,
      "question": "What is the purpose of version control systems like Git?",
      "options": [
        "Compile code faster",
        "Track changes and collaborate on code",
        "Debug applications",
        "Deploy applications",
      ],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 20,
      "question": "Which CSS property is used to change the text color?",
      "options": ["font-color", "text-color", "color", "foreground-color"],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 21,
      "question": "What is polymorphism in OOP?",
      "options": [
        "Hiding implementation details",
        "One interface, multiple implementations",
        "Creating multiple objects",
        "Inheriting from multiple classes",
      ],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 22,
      "question": "Which algorithm is used in public-key cryptography?",
      "options": ["AES", "DES", "RSA", "MD5"],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 23,
      "question": "What is the purpose of an API?",
      "options": [
        "Store application data",
        "Allow different software to communicate",
        "Compile source code",
        "Manage user interfaces",
      ],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 24,
      "question": "Which of the following is a NoSQL database?",
      "options": ["MySQL", "PostgreSQL", "MongoDB", "SQLite"],
      "selectedAnswer": null,
      "markedForReview": false,
    },
    {
      "id": 25,
      "question": "What does CPU stand for?",
      "options": [
        "Central Processing Unit",
        "Computer Processing Unit",
        "Central Program Utility",
        "Core Processing Unit",
      ],
      "selectedAnswer": null,
      "markedForReview": false,
    },
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _startTimer();
    _enforceFullscreen();
  }

  void _enforceFullscreen() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 0) {
        timer.cancel();
        _autoSubmit();
      } else {
        setState(() {
          _remainingSeconds--;
        });
        if (_remainingSeconds == 300) {
          _showFiveMinuteWarning();
        }
      }
    });
  }

  void _showFiveMinuteWarning() {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          '⚠️ Only 5 minutes remaining! Please review your answers.',
        ),
        duration: Duration(seconds: 4),
        backgroundColor: Color(0xFFD97706),
      ),
    );
  }

  void _autoSubmit() {
    if (_examSubmitted) return;
    setState(() => _isSubmitting = true);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AutoSubmitDialogWidget(
        onConfirm: () {
          Navigator.of(ctx).pop();
          _submitExam();
        },
        isAutoSubmit: true,
      ),
    );
  }

  void _submitExam() {
    setState(() {
      _examSubmitted = true;
      _isSubmitting = false;
    });
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    Navigator.of(context, rootNavigator: true).pushNamed('/student-dashboard');
  }

  void _onAnswerSelected(int optionIndex) {
    HapticFeedback.lightImpact();
    setState(() {
      _questions[_currentQuestionIndex]['selectedAnswer'] = optionIndex;
    });
  }

  void _toggleMarkForReview() {
    HapticFeedback.mediumImpact();
    setState(() {
      _questions[_currentQuestionIndex]['markedForReview'] =
          !(_questions[_currentQuestionIndex]['markedForReview'] as bool);
    });
  }

  void _goToPrevious() {
    if (_currentQuestionIndex > 0) {
      setState(() => _currentQuestionIndex--);
    }
  }

  void _goToNext() {
    if (_currentQuestionIndex < _questions.length - 1) {
      setState(() => _currentQuestionIndex++);
    }
  }

  void _goToQuestion(int index) {
    setState(() {
      _currentQuestionIndex = index;
      _showPalette = false;
    });
  }

  void _showSubmitConfirmation() {
    showDialog(
      context: context,
      builder: (ctx) => AutoSubmitDialogWidget(
        onConfirm: () {
          Navigator.of(ctx).pop();
          _submitExam();
        },
        isAutoSubmit: false,
        answeredCount: _questions
            .where((q) => q['selectedAnswer'] != null)
            .length,
        totalCount: _questions.length,
      ),
    );
  }

  int get _answeredCount =>
      _questions.where((q) => q['selectedAnswer'] != null).length;

  int get _markedCount =>
      _questions.where((q) => q['markedForReview'] as bool).length;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      if (!_examSubmitted && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              '⚠️ Warning: Leaving the exam app may result in automatic submission!',
            ),
            duration: Duration(seconds: 3),
            backgroundColor: Color(0xFFDC2626),
          ),
        );
      }
    }
    if (state == AppLifecycleState.resumed) {
      _enforceFullscreen();
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    WidgetsBinding.instance.removeObserver(this);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentQuestion = _questions[_currentQuestionIndex];
    final isMarked = currentQuestion['markedForReview'] as bool;
    final selectedAnswer = currentQuestion['selectedAnswer'] as int?;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
          child: Stack(
            children: [
              Column(
                children: [
                  TimerHeaderWidget(
                    remainingSeconds: _remainingSeconds,
                    currentQuestion: _currentQuestionIndex + 1,
                    totalQuestions: _questions.length,
                    onSubmit: _showSubmitConfirmation,
                  ),
                  SizedBox(height: 1.5.h),
                  Expanded(
                    child: GestureDetector(
                      onHorizontalDragEnd: (details) {
                        if (details.primaryVelocity != null) {
                          if (details.primaryVelocity! < -300) {
                            _goToNext();
                          } else if (details.primaryVelocity! > 300) {
                            _goToPrevious();
                          }
                        }
                      },
                      child: QuestionCardWidget(
                        questionNumber: _currentQuestionIndex + 1,
                        question: currentQuestion['question'] as String,
                        options: (currentQuestion['options'] as List)
                            .map((o) => o as String)
                            .toList(),
                        selectedAnswer: selectedAnswer,
                        isMarked: isMarked,
                        onAnswerSelected: _onAnswerSelected,
                        onToggleMark: _toggleMarkForReview,
                      ),
                    ),
                  ),
                  SizedBox(height: 1.h),
                  BottomNavWidget(
                    currentIndex: _currentQuestionIndex,
                    totalQuestions: _questions.length,
                    onPrevious: _goToPrevious,
                    onNext: _goToNext,
                  ),
                ],
              ),
              _showPalette
                  ? Positioned.fill(
                      child: GestureDetector(
                        onTap: () => setState(() => _showPalette = false),
                        child: Container(
                          color: Colors.black.withValues(alpha: 0.5),
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: GestureDetector(
                              onTap: () {},
                              child: QuestionPaletteWidget(
                                questions: _questions,
                                currentIndex: _currentQuestionIndex,
                                onQuestionTap: _goToQuestion,
                                answeredCount: _answeredCount,
                                markedCount: _markedCount,
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
              Positioned(
                bottom: 10.h,
                right: 0,
                child: FloatingActionButton.small(
                  onPressed: () => setState(() => _showPalette = !_showPalette),
                  backgroundColor: theme.colorScheme.primary,
                  tooltip: 'Question Palette',
                  child: CustomIconWidget(
                    iconName: 'grid_view',
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
