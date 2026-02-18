import 'package:flutter/material.dart';

class AnswerOptionButton extends StatelessWidget {
  final String text;
  final bool isSelected;
  final bool isCorrect; 
  final VoidCallback onTap;

  const AnswerOptionButton({
    super.key,
    required this.text,
    this.isSelected = false,
    this.isCorrect = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color bgColor = Colors.white;
    Color textColor = Colors.black87;
    Color borderColor = Colors.grey.shade300;

    if (isSelected) {
      bgColor = isCorrect ? Colors.green.shade100 : Colors.orange.shade100;
      borderColor = isCorrect ? Colors.green : Colors.orange;
      textColor = isCorrect ? Colors.green.shade900 : Colors.orange.shade900;
    }

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor, width: 2),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: textColor,
            ),
          ),
        ),
      ),
    );
  }
}