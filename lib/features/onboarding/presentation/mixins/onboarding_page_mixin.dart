
import 'package:joy_bor/core/constants/app_images.dart';

import '../../data/models/onboarding_model.dart';

mixin OnboardingPageMixin {

  List<OnboardingModel> list = [
    OnboardingModel(id: 0, image: AppImages.onboarding1, title: "Where do you want to discover?", subtitle: "We’ve got everything you need to find your next trip. We are ready to go big in 2023."),
    OnboardingModel(id: 1, image: AppImages.onboarding2, title: "Which places are you eager to explore?", subtitle: "We’ve got everything you need to go big in 2023."),
    OnboardingModel(id: 2, image: AppImages.onboarding3, title: "Where do you want to go next?", subtitle: "We’ve got everything you need to go big in 2023."),
  ];
}