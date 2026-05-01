import '../theme/app_colors.dart';
import 'mock_data.dart';

/// Lessons mock data.
class MockLessons {
  MockLessons._();

  static const List<LessonData> all = [
    LessonData(
      id: 'lesson_1', title: 'الحروف الهجائية',
      description: 'تعلم الحروف العربية من الألف إلى الياء',
      level: 1, emoji: '🔤', color: AppColors.mango,
      unlocked: true, completed: true,
      steps: [
        LessonStep(title: 'مقدمة', content: 'اللغة العربية لها 28 حرفا. كل حرف له شكل وصوت خاص. هيا نتعلمها معا!', emoji: '📚'),
        LessonStep(title: 'الألف والباء', content: 'الألف (أ) هو أول حرف. الباء (ب) هو ثاني حرف. الألف يشبه العصا والباء يشبه الصحن.', emoji: '✏️'),
        LessonStep(title: 'تمرين', content: 'هل تستطيع أن تقول: أ - ب - ت - ث؟ أحسنت! هذه أول أربعة حروف.', emoji: '🎯'),
      ],
    ),
    LessonData(
      id: 'lesson_2', title: 'أشكال الحروف',
      description: 'تعلم كيف تتغير أشكال الحروف',
      level: 1, emoji: '✨', color: AppColors.mint,
      unlocked: true, completed: true,
      steps: [
        LessonStep(title: 'مقدمة', content: 'كل حرف عربي له أشكال مختلفة حسب مكانه في الكلمة.', emoji: '🔍'),
        LessonStep(title: 'حرف الباء', content: 'في البداية: بَيت\nفي الوسط: كَبير\nفي النهاية: كِتاب', emoji: '📖'),
        LessonStep(title: 'تطبيق', content: 'حاول أن تجد حرف الباء في: باب، حبيب، كتب. أحسنت!', emoji: '⭐'),
      ],
      xpReward: 25,
    ),
    LessonData(
      id: 'lesson_3', title: 'الحركات والتشكيل',
      description: 'الفتحة والضمة والكسرة',
      level: 2, emoji: '🎵', color: AppColors.grape,
      unlocked: true, completed: false,
      steps: [
        LessonStep(title: 'ما هي الحركات؟', content: 'الحركات علامات صغيرة فوق أو تحت الحرف تساعدنا في النطق الصحيح.', emoji: '🎶'),
        LessonStep(title: 'الفتحة', content: 'الفتحة فوق الحرف وشكلها خط مائل صغير. مثال: بَ - تَ - كَ', emoji: '📝'),
        LessonStep(title: 'الضمة والكسرة', content: 'الضمة فوق الحرف: بُ\nالكسرة تحت الحرف: بِ', emoji: '✍️'),
      ],
      xpReward: 30,
    ),
    LessonData(
      id: 'lesson_4', title: 'الكلمات الأولى',
      description: 'تعلم كلمات بسيطة وسهلة',
      level: 2, emoji: '📝', color: AppColors.coral,
      unlocked: true, completed: false,
      steps: [
        LessonStep(title: 'كلمات الحيوانات', content: 'قط - كلب - حصان - جمل\nهذه أسماء حيوانات. هل تعرف حيوانات أخرى؟', emoji: '🐱'),
        LessonStep(title: 'كلمات الفواكه', content: 'تفاح - موز - برتقال - عنب\nهذه أسماء فواكه لذيذة!', emoji: '🍎'),
        LessonStep(title: 'كلمات العائلة', content: 'أب - أم - أخ - أخت\nالعائلة هي أغلى ما نملك!', emoji: '👨‍👩‍👧‍👦'),
      ],
      xpReward: 25,
    ),
    LessonData(
      id: 'lesson_5', title: 'الجمل البسيطة',
      description: 'كون جملا قصيرة ومفيدة',
      level: 3, emoji: '💬', color: AppColors.sky,
      unlocked: false, completed: false,
      steps: [
        LessonStep(title: 'ما هي الجملة؟', content: 'الجملة مجموعة كلمات لها معنى. مثال: القط جميل.', emoji: '💡'),
        LessonStep(title: 'جمل بسيطة', content: 'الشمس مشرقة\nالطفل سعيد\nالكتاب مفيد', emoji: '☀️'),
        LessonStep(title: 'كون جملتك', content: 'حاول أن تكون جملة من: كبير - البيت - جميل', emoji: '🏠'),
      ],
      xpReward: 35,
    ),
    LessonData(
      id: 'lesson_6', title: 'الأرقام العربية',
      description: 'تعلم الأرقام من 1 إلى 10',
      level: 3, emoji: '🔢', color: AppColors.sunny,
      unlocked: false, completed: false,
      steps: [
        LessonStep(title: 'العد من 1 إلى 5', content: 'واحد - اثنان - ثلاثة - أربعة - خمسة', emoji: '🖐️'),
        LessonStep(title: 'العد من 6 إلى 10', content: 'ستة - سبعة - ثمانية - تسعة - عشرة', emoji: '👏'),
        LessonStep(title: 'تمرين العد', content: 'كم تفاحة في الصورة؟ عد معنا: 1، 2، 3!', emoji: '🍎'),
      ],
      xpReward: 25,
    ),
  ];
}
