import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/prefs_manager/prefs_manager.dart';
import 'package:islami_app/feature/home/home_screen/home_screen.dart';
import 'package:islami_app/feature/home/sebha_tab/provider/sebha_provider.dart';
import 'package:islami_app/feature/onboarding/on_boarding_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

void main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  await PrefsManager.init();

  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  final bool seen = await PrefsManager.isOnboarding();
  runApp(
    ChangeNotifierProvider(
      create: (_) => SebhaProvider(),

      child: IslamiApp(showOnboarding: !seen),
    ),
  );

  FlutterNativeSplash.remove();
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key, required this.showOnboarding});

  final bool showOnboarding;

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: showOnboarding ? const OnBoardingScreen() : HomeScreen(),
        );
      },
    );
  }
}
