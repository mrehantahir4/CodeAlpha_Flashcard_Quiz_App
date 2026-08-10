import 'dart:math';
import 'package:flutter/material.dart';
import '../models/flashcard.dart';

class FlashcardWidget extends StatefulWidget {
  final Flashcard card;
  final bool showAnswer;
  final VoidCallback onToggleAnswer;

  const FlashcardWidget({
    super.key,
    required this.card,
    required this.showAnswer,
    required this.onToggleAnswer,
  });

  @override
  State<FlashcardWidget> createState() => _FlashcardWidgetState();
}

class _FlashcardWidgetState extends State<FlashcardWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    _animation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutBack),
    );

    if (widget.showAnswer) {
      _controller.value = 1.0;
    }
  }

  @override
  void didUpdateWidget(FlashcardWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.showAnswer != oldWidget.showAnswer) {
      if (widget.showAnswer) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: widget.onToggleAnswer,
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          final angle = _animation.value * pi;
          final isBackView = _animation.value >= 0.5;

          return Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001) // perspective
              ..rotateY(angle),
            alignment: Alignment.center,
            child: Container(
              width: double.infinity,
              constraints: const BoxConstraints(
                minHeight: 200,
                maxHeight: 340,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  colors: isBackView
                      ? [
                          theme.colorScheme.tertiaryContainer,
                          theme.colorScheme.surfaceContainerHigh,
                        ]
                      : [
                          theme.colorScheme.primaryContainer,
                          theme.colorScheme.surfaceContainerHigh,
                        ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: isBackView
                        ? theme.colorScheme.tertiary.withAlpha(40)
                        : theme.colorScheme.primary.withAlpha(50),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
                border: Border.all(
                  color: isBackView
                      ? theme.colorScheme.tertiary.withAlpha(60)
                      : theme.colorScheme.primary.withAlpha(60),
                  width: 1.5,
                ),
              ),
              padding: const EdgeInsets.all(20.0),
              child: Transform(
                transform: Matrix4.identity()
                  ..rotateY(isBackView ? pi : 0), // counter-rotate content
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Top header: Category badge & Side Label
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: isBackView
                                ? theme.colorScheme.tertiary.withAlpha(40)
                                : theme.colorScheme.primary.withAlpha(40),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                isBackView
                                    ? Icons.category_rounded
                                    : Icons.topic_rounded,
                                size: 14,
                                color: isBackView
                                    ? theme.colorScheme.onTertiaryContainer
                                    : theme.colorScheme.onPrimaryContainer,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                widget.card.category.toUpperCase(),
                                style: theme.textTheme.labelSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.0,
                                  color: isBackView
                                      ? theme.colorScheme.onTertiaryContainer
                                      : theme.colorScheme.onPrimaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: isBackView
                                ? theme.colorScheme.tertiary
                                : theme.colorScheme.primary,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            isBackView ? 'ANSWER' : 'QUESTION',
                            style: TextStyle(
                              color: isBackView
                                  ? theme.colorScheme.onTertiary
                                  : theme.colorScheme.onPrimary,
                              fontWeight: FontWeight.w800,
                              fontSize: 11,
                              letterSpacing: 1.0,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Main Content (Question or Answer)
                    Expanded(
                      child: Center(
                        child: SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                isBackView
                                    ? Icons.lightbulb_rounded
                                    : Icons.help_outline_rounded,
                                size: 36,
                                color: isBackView
                                    ? theme.colorScheme.tertiary
                                    : theme.colorScheme.primary,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                isBackView
                                    ? widget.card.answer
                                    : widget.card.question,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  height: 1.35,
                                  color: isBackView
                                      ? theme.colorScheme.onTertiaryContainer
                                      : theme.colorScheme.onPrimaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Bottom Toggle Button
                    Center(
                      child: OutlinedButton.icon(
                        onPressed: widget.onToggleAnswer,
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 10,
                          ),
                          side: BorderSide(
                            color: isBackView
                                ? theme.colorScheme.tertiary
                                : theme.colorScheme.primary,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        icon: Icon(
                          isBackView
                              ? Icons.visibility_off_rounded
                              : Icons.flip_rounded,
                          size: 18,
                          color: isBackView
                              ? theme.colorScheme.tertiary
                              : theme.colorScheme.primary,
                        ),
                        label: Text(
                          isBackView ? 'Hide Answer' : 'Show Answer',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: isBackView
                                ? theme.colorScheme.tertiary
                                : theme.colorScheme.primary,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
