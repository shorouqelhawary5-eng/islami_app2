import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/feature/onboarding/on_boarding_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const IslamiApp());
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
     return ScreenUtilInit(
   designSize: Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
      return MaterialApp(
      home: const OnBoardingScreen(),
    );}
     );

   

   
     

  }
}

