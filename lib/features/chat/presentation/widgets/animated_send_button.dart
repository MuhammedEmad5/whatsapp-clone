import 'package:flutter/material.dart';
import '../../../../core/animations/animations.dart';

class AnimatedSendButton extends StatefulWidget {
  final VoidCallback onPressed;
  final bool isTextEmpty;
  final bool showCheckmark;

  const AnimatedSendButton({
    super.key,
    required this.onPressed,
    required this.isTextEmpty,
    this.showCheckmark = false,
  });

  @override
  State<AnimatedSendButton> createState() => _AnimatedSendButtonState();
}

class _AnimatedSendButtonState extends State<AnimatedSendButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _checkmarkAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: AppAnimations.normal,
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: AppAnimations.scaleMin,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: AppAnimations.bounce,
    ));

    _checkmarkAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: const Interval(0.5, 1.0, curve: AppAnimations.smooth),
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onTap() {
    if (!widget.isTextEmpty) {
      _animationController.forward().then((_) {
        _animationController.reverse();
        widget.onPressed();
      });
    } else {
      widget.onPressed();
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _onTap,
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: FloatingActionButton(
              onPressed: null, // Disabled since we handle tap with GestureDetector
              mini: true,
              backgroundColor: const Color(0xFF25D366),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Icon(
                    widget.isTextEmpty ? Icons.mic : Icons.send,
                    color: Colors.white,
                  ),
                  if (widget.showCheckmark && !widget.isTextEmpty)
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: FadeTransition(
                        opacity: _checkmarkAnimation,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.check,
                            size: 12,
                            color: Color(0xFF25D366),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
