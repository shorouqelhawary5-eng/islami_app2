import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_app/core/assets_manager.dart';
import 'package:islami_app/core/colors_manager.dart';
import 'package:islami_app/models/onboarding_model/onboarding_model.dart';
import 'package:material_ui/material_ui.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  List<OnboardingModel> model = OnboardingModel.model;

  int currentPage = 0;

  final PageController pageController = PageController();

  void _goToNextPage() {
    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _goToPreviousPage() {
    pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  void _finishOnboarding() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const _HomeScreen()),
      (route) => false,
    );
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.asset(ImageManager.imageHeader),
            SizedBox(height: 35.h),

            Expanded(
              child: PageView.builder(
                itemCount: model.length,
                controller: pageController,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(
                          height: 356.h,
                          child: Image.asset(model[index].image),
                        ),
                        SizedBox(height: 41.h),
                        Text(
                          model[index].title,
                          style: TextStyle(
                            fontSize: 24.sp,
                            fontWeight: FontWeight.w700,
                            color: ColorsManager.gold,
                          ),
                        ),
                        SizedBox(height: 30.h),
                        if (index != 0)
                          Text(
                            model[index].discrebtion!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.w700,
                              color: ColorsManager.gold,
                            ),
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (currentPage == 0)
                  const SizedBox(width: 80)
                else
                  TextButton(
                    key: const Key('onboarding_back_button'),
                    onPressed: _goToPreviousPage,
                    child: Text(
                      'Back',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        color: ColorsManager.gold,
                      ),
                    ),
                  ),

                DotsIndicator(
                  dotsCount: model.length,
                  position: currentPage.toDouble(),
                  decorator: DotsDecorator(
                    color: ColorsManager.white,
                    activeColor: ColorsManager.gold,
                    // size: const Size.square(9.0),
                    activeSize: const Size(18.0, 9.0),
                    activeShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                ),

                TextButton(
                  key: Key(
                    currentPage == model.length - 1
                        ? 'onboarding_finish_button'
                        : 'onboarding_next_button',
                  ),
                  onPressed: currentPage == model.length - 1
                      ? _finishOnboarding
                      : _goToNextPage,
                  child: Text(
                    currentPage == model.length - 1 ? 'Finish' : 'Next',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                      color: ColorsManager.gold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeScreen extends StatelessWidget {
  const _HomeScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.black,
      body: const Center(
        child: Text(
          'Islami',
          style: TextStyle(
            color: ColorsManager.gold,
            fontSize: 32,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
