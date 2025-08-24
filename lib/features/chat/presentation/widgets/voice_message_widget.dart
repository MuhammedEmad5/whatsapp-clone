import 'package:flutter/material.dart';

class VoiceMessageWidget extends StatelessWidget {
  const VoiceMessageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.play_arrow,
          color: Colors.grey[600],
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Container(
            height: 20,
            child: Row(
              children: List.generate(
                20,
                (index) => Container(
                  width: 2,
                  height: (index % 3 == 0) ? 20 : 10,
                  margin: const EdgeInsets.symmetric(horizontal: 1),
                  decoration: BoxDecoration(
                    color: Colors.grey[600],
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '0:15',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}
