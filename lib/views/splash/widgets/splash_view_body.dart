import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hwee_tawseel_driver/components/app_colors.dart';
import 'package:hwee_tawseel_driver/components/app_text_styles.dart';
import 'package:hwee_tawseel_driver/views/onboarding/widgets/onboarding_view4.dart';
import 'package:provider/provider.dart';

import '../../../prov/prov.dart';
import '../../main/main_view.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  Box? tokenBox;

  @override
  void initState() {
    super.initState();
    // تأكد من تهيئة اللغة بعد تحميل الواجهة
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<Control>(context, listen: false).initLang();
    });

    // تشغيل تهيئة التطبيق
    initializeApp();
  }

  Future<void> initializeApp() async {
    try {
      // فتح صندوق Hive بأمان
      tokenBox = await Hive.openBox('token');

      // الحصول على التوكن
      final token = tokenBox?.get('token');

      // تأخير بسيط لإظهار شاشة البداية
      await Future.delayed(const Duration(seconds: 2));

      // تأكد إن الـ widget لسه شغالة
      if (!mounted) return;

      // التنقل للشاشة المناسبة
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => (token == null || token == "")
              ? const OnboardingView4()
              : const MainView(),
        ),
      );
    } catch (e) {
      // لو حصل أي خطأ أثناء فتح الصندوق أو القراءة منه
      debugPrint("❌ SplashView error: $e");

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingView4()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        "هاوي توصيل",
        style: AppTextStyles.style32W400(context).copyWith(
          color: AppColors.white,
          fontFamily: "VEXA",
        ),
      ),
    );
  }
}
