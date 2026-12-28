import 'package:islami_app/core/assets_manager.dart';

class OnboardingModel {
  final String image;
  final int index;
  final String title;
  final String? discrebtion;

  OnboardingModel({
    required this.index,
    required this.image,
    required this.title,
    this.discrebtion,
  });

  static final List<OnboardingModel> model = [
    OnboardingModel(
      index: 0,
      image: ImageManager.onBoarding_1,
      title: "Welcome to Islami App",
    ),
    OnboardingModel(
      index: 1,
      image: ImageManager.onBoarding_2,
      title: "Welcome to Islami App",
      discrebtion: "We Are Very Excited To Have You In Our Community",
    ),
    OnboardingModel(
      index: 2,
      image: ImageManager.onBoarding_3,
      title: "Reading the Quran",
      discrebtion: "Read, and your Lord is the Most Generous",
    ),
    OnboardingModel(
      index: 3,
      image: ImageManager.onBoarding_4,
      title: "Tasbeeh",
      discrebtion: "Praise the name of your Lord, the Most High",
    ),
    OnboardingModel(
      index: 4,
      image: ImageManager.onBoarding_5,
      title: "Holy Quran Radio",
      discrebtion: "You can listen to the Holy Quran Radio through the application for free and easily",
    ),
  ];
}
