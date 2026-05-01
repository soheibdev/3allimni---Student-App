import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Central mock data store for the MVP.

class StudentProfile {
  final String name;
  final String avatarLetter;
  final Color avatarColor;
  int xp;
  int level;
  int streak;
  int stars;
  int completedLessons;

  StudentProfile({
    required this.name,
    required this.avatarLetter,
    required this.avatarColor,
    this.xp = 240,
    this.level = 5,
    this.streak = 7,
    this.stars = 84,
    this.completedLessons = 12,
  });

  double get levelProgress => (xp % 100) / 100;
  String get levelTitle {
    if (level <= 2) return 'مبتدئ';
    if (level <= 5) return 'مستكشف';
    if (level <= 8) return 'متقدم';
    return 'بطل';
  }
}

class StoryData {
  final String id;
  final String title;
  final String coverEmoji;
  final Color coverColor;
  final String difficulty;
  final List<String> pages;
  final String question;
  final List<String> options;
  final int correctOption;
  final int xpReward;

  const StoryData({
    required this.id, required this.title, required this.coverEmoji,
    required this.coverColor, required this.difficulty, required this.pages,
    required this.question, required this.options, required this.correctOption,
    this.xpReward = 30,
  });
}

class LessonData {
  final String id;
  final String title;
  final String description;
  final int level;
  final String emoji;
  final Color color;
  final bool unlocked;
  final bool completed;
  final List<LessonStep> steps;
  final int xpReward;

  const LessonData({
    required this.id, required this.title, required this.description,
    required this.level, required this.emoji, required this.color,
    this.unlocked = true, this.completed = false,
    required this.steps, this.xpReward = 25,
  });
}

class LessonStep {
  final String title;
  final String content;
  final String? emoji;
  const LessonStep({required this.title, required this.content, this.emoji});
}

class ChallengeData {
  final String id;
  final String title;
  final String description;
  final String type;
  final String emoji;
  final Color color;
  final int questionCount;
  final int timeLimitSeconds;
  final int xpReward;
  final List<QuizQuestion> questions;

  const ChallengeData({
    required this.id, required this.title, required this.description,
    required this.type, required this.emoji, required this.color,
    required this.questionCount, required this.timeLimitSeconds,
    required this.xpReward, required this.questions,
  });
}

class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctIndex;
  const QuizQuestion({required this.question, required this.options, required this.correctIndex});
}

class BadgeData {
  final String emoji;
  final String name;
  final bool earned;
  final Color color;
  const BadgeData({required this.emoji, required this.name, required this.earned, required this.color});
}

class MockData {
  MockData._();

  static StudentProfile defaultStudent = StudentProfile(
    name: 'سلمى', avatarLetter: 'س', avatarColor: AppColors.mango,
  );

  static const List<String> motivationalMessages = [
    'أنت بطل! واصل التعلم! 🌟',
    'كل يوم تتعلم شيئا جديدا! 📚',
    'أحسنت! أنت تتقدم بسرعة! 🚀',
    'لا تتوقف! النجاح قريب! 💪',
    'ما شاء الله! أداء رائع! ⭐',
  ];

  static const List<BadgeData> badges = [
    BadgeData(emoji: '🌟', name: 'نجمة أولى', earned: true, color: AppColors.sunny),
    BadgeData(emoji: '🔥', name: 'مثابر', earned: true, color: AppColors.coral),
    BadgeData(emoji: '📖', name: 'قارئ', earned: true, color: AppColors.sky),
    BadgeData(emoji: '🏆', name: 'بطل', earned: false, color: AppColors.sunny),
    BadgeData(emoji: '💎', name: 'ماسة', earned: false, color: AppColors.grape),
    BadgeData(emoji: '🎯', name: 'دقيق', earned: false, color: AppColors.mint),
    BadgeData(emoji: '⚡', name: 'سريع', earned: false, color: AppColors.mango),
    BadgeData(emoji: '🎨', name: 'مبدع', earned: false, color: AppColors.coral),
    BadgeData(emoji: '🌈', name: 'متنوع', earned: false, color: AppColors.sky),
  ];
}
