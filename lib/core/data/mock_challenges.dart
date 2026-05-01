import '../theme/app_colors.dart';
import 'mock_data.dart';

/// Challenges mock data.
class MockChallenges {
  MockChallenges._();

  static const List<ChallengeData> all = [
    ChallengeData(
      id: 'daily_1', title: 'تحدي اليوم', description: 'أجب عن 5 أسئلة في دقيقة واحدة',
      type: 'daily', emoji: '⚡', color: AppColors.mango,
      questionCount: 5, timeLimitSeconds: 60, xpReward: 50,
      questions: [
        QuizQuestion(question: 'ما هو أول حرف في الأبجدية العربية؟', options: ['ب', 'أ', 'ت', 'ث'], correctIndex: 1),
        QuizQuestion(question: 'كم حرفا في الأبجدية العربية؟', options: ['26', '28', '30', '24'], correctIndex: 1),
        QuizQuestion(question: 'ما هو الحرف الذي يأتي بعد الباء؟', options: ['أ', 'ج', 'ت', 'د'], correctIndex: 2),
        QuizQuestion(question: 'أي كلمة تبدأ بحرف الجيم؟', options: ['كتاب', 'جمل', 'قلم', 'باب'], correctIndex: 1),
        QuizQuestion(question: 'ما هي الحركة التي توضع تحت الحرف؟', options: ['الفتحة', 'الضمة', 'الكسرة', 'السكون'], correctIndex: 2),
      ],
    ),
    ChallengeData(
      id: 'daily_2', title: 'تحدي الكلمات', description: 'اختبر معرفتك بالكلمات',
      type: 'daily', emoji: '📚', color: AppColors.mint,
      questionCount: 5, timeLimitSeconds: 90, xpReward: 40,
      questions: [
        QuizQuestion(question: 'أي حيوان يعيش في الصحراء؟', options: ['الدلفين', 'الجمل', 'البطريق', 'الدب'], correctIndex: 1),
        QuizQuestion(question: 'ما هو عكس كلمة "كبير"؟', options: ['طويل', 'صغير', 'عريض', 'ثقيل'], correctIndex: 1),
        QuizQuestion(question: 'ما هو لون السماء؟', options: ['أحمر', 'أخضر', 'أزرق', 'أصفر'], correctIndex: 2),
        QuizQuestion(question: 'كم يوما في الأسبوع؟', options: ['5', '6', '7', '8'], correctIndex: 2),
        QuizQuestion(question: 'ما هو أول حرف في كلمة "مدرسة"؟', options: ['د', 'م', 'ر', 'س'], correctIndex: 1),
      ],
    ),
    ChallengeData(
      id: 'weekly_1', title: 'تحدي الأسبوع', description: 'تحدي شامل لكل ما تعلمته',
      type: 'weekly', emoji: '🏆', color: AppColors.grape,
      questionCount: 8, timeLimitSeconds: 180, xpReward: 100,
      questions: [
        QuizQuestion(question: 'أي كلمة فيها حرف العين؟', options: ['كتاب', 'عصفور', 'قلم', 'باب'], correctIndex: 1),
        QuizQuestion(question: 'كم نقطة لحرف الشين؟', options: ['1', '2', '3', '0'], correctIndex: 2),
        QuizQuestion(question: 'ما هو جمع كلمة "كتاب"؟', options: ['كتب', 'كاتب', 'مكتبة', 'كتابة'], correctIndex: 0),
        QuizQuestion(question: 'أي فصل يأتي بعد الربيع؟', options: ['الشتاء', 'الخريف', 'الصيف', 'الربيع'], correctIndex: 2),
        QuizQuestion(question: 'أي لون هو لون العشب؟', options: ['أزرق', 'أحمر', 'أخضر', 'أصفر'], correctIndex: 2),
        QuizQuestion(question: 'كم عدد أصابع اليد الواحدة؟', options: ['4', '5', '6', '3'], correctIndex: 1),
        QuizQuestion(question: 'ما هو أكبر حيوان في العالم؟', options: ['الفيل', 'الزرافة', 'الحوت الأزرق', 'الأسد'], correctIndex: 2),
        QuizQuestion(question: 'أي حرف يشبه الصحن؟', options: ['أ', 'ب', 'ج', 'د'], correctIndex: 1),
      ],
    ),
  ];
}
