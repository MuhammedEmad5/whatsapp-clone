import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class HomeFloatingActionButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const HomeFloatingActionButton({
    super.key,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed ?? () {
        // Handle new chat action
      },
      backgroundColor: AppColors.fabBackground,
      child: const Icon(
        Icons.add_comment,
        color: Colors.black,
      ),
    );
  }
}
