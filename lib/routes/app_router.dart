import 'package:flutter/material.dart';
import '../features/splash/splash_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/auth/auth_screen.dart';
import '../features/dashboard/dashboard_screen.dart';
import '../features/home/home_map_screen.dart';
import '../features/lesson/lesson_screen.dart';
import '../features/game/game_screen.dart';
import '../features/game/match_picture_screen.dart';
import '../features/game/pronounce_screen.dart';
import '../features/celebrate/celebrate_screen.dart';
import '../features/rewards/rewards_screen.dart';
import '../features/stories/stories_list_screen.dart';
import '../features/stories/story_read_screen.dart';
import '../features/challenges/challenges_screen.dart';
import '../features/challenges/challenge_quiz_screen.dart';
import '../features/lessons/lessons_list_screen.dart';
import '../features/lessons/lesson_detail_screen.dart';
import '../core/data/mock_data.dart';

/// Centralized route definitions with slide transitions.
class AppRouter {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String auth = '/auth';
  static const String dashboard = '/dashboard';
  static const String home = '/home';
  static const String lesson = '/lesson';
  static const String game = '/game';
  static const String matchPicture = '/match';
  static const String pronounce = '/pronounce';
  static const String celebrate = '/celebrate';
  static const String rewards = '/rewards';
  static const String stories = '/stories';
  static const String storyRead = '/story-read';
  static const String challenges = '/challenges';
  static const String challengeQuiz = '/challenge-quiz';
  static const String lessonsList = '/lessons-list';
  static const String lessonDetail = '/lesson-detail';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    Widget page;
    switch (settings.name) {
      case splash:
        page = const SplashScreen();
        break;
      case onboarding:
        page = const OnboardingScreen();
        break;
      case auth:
        page = const AuthScreen();
        break;
      case dashboard:
        page = const DashboardScreen();
        break;
      case home:
        page = const HomeMapScreen();
        break;
      case lesson:
        page = const LessonScreen();
        break;
      case game:
        page = const GameScreen();
        break;
      case matchPicture:
        page = const MatchPictureScreen();
        break;
      case pronounce:
        page = const PronounceScreen();
        break;
      case celebrate:
        page = const CelebrateScreen();
        break;
      case rewards:
        page = const RewardsScreen();
        break;
      case stories:
        page = const StoriesListScreen();
        break;
      case storyRead:
        final story = settings.arguments as StoryData;
        page = StoryReadScreen(story: story);
        break;
      case challenges:
        page = const ChallengesScreen();
        break;
      case challengeQuiz:
        final challenge = settings.arguments as ChallengeData;
        page = ChallengeQuizScreen(challenge: challenge);
        break;
      case lessonsList:
        page = const LessonsListScreen();
        break;
      case lessonDetail:
        final lessonData = settings.arguments as LessonData;
        page = LessonDetailScreen(lesson: lessonData);
        break;
      default:
        page = const SplashScreen();
    }

    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0.05, 0),
              end: Offset.zero,
            ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 350),
    );
  }
}
