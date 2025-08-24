import 'package:flutter/material.dart';

/// Centralized animation constants and utilities for the app
class AppAnimations {
  // Duration constants
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  
  // Curve constants
  static const Curve bounce = Curves.elasticOut;
  static const Curve smooth = Curves.easeInOutCubic;
  static const Curve slide = Curves.easeOutCubic;
  static const Curve fade = Curves.easeOut;
  
  // Animation values
  static const double scaleMin = 0.8;
  static const double scaleMax = 1.0;
  static const double slideDistance = 50.0;
  
  /// Creates a slide animation from right to left
  static Animation<Offset> createSlideAnimation(
    AnimationController controller, {
    Offset begin = const Offset(1.0, 0.0),
    Offset end = Offset.zero,
    Curve curve = slide,
  }) {
    return Tween<Offset>(
      begin: begin,
      end: end,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: curve,
    ));
  }
  
  /// Creates a fade animation
  static Animation<double> createFadeAnimation(
    AnimationController controller, {
    double begin = 0.0,
    double end = 1.0,
    Curve curve = fade,
  }) {
    return Tween<double>(
      begin: begin,
      end: end,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: curve,
    ));
  }
  
  /// Creates a scale animation
  static Animation<double> createScaleAnimation(
    AnimationController controller, {
    double begin = scaleMin,
    double end = scaleMax,
    Curve curve = bounce,
  }) {
    return Tween<double>(
      begin: begin,
      end: end,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: curve,
    ));
  }
  
  /// Creates a slide animation for message bubbles
  static Animation<double> createMessageSlideAnimation(
    AnimationController controller, {
    double begin = slideDistance,
    double end = 0.0,
    Curve curve = slide,
  }) {
    return Tween<double>(
      begin: begin,
      end: end,
    ).animate(CurvedAnimation(
      parent: controller,
      curve: curve,
    ));
  }
}
