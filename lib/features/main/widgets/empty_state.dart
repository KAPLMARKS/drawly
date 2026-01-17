import 'package:flutter/material.dart';
import 'package:drawly/core/widgets/app_button.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.onCreatePost});

  final VoidCallback onCreatePost;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
      child: Column(
        children: [
          const Spacer(),
          const Text(
            'Нет изображений',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(height: 24),
          AppButton(
            type: ButtonType.gradient,
            text: 'Создать пост',
            onPressed: onCreatePost,
          ),
        ],
      ),
    );
  }
}
