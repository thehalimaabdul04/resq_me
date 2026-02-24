class OnboardingData {
  final String image;
  final String title;
  final String description;
  

  OnboardingData({
    required this.image,
    required this.title,
    required this.description,
  });
}


final List<OnboardingData> onboardingScreens = [
  OnboardingData(
    image: 'assets/images/onboarding_1.png',
    title: 'Instant Help When You Need It',
    description:
        'Summon help with a single tap and share your live location automatically with trusted contacts.',
  ),
  OnboardingData(
     image: 'assets/images/onboarding_2.png',
    title: 'Not sure? Chat with AI',
    description:
        'Describe what happened. Our AI will assess severity and guide you on the best action.',
   
  ),
  OnboardingData(
    image: 'assets/images/onboarding_3.png',
    title: 'Help others. Stay protected',
    description:
        'Report incidents for someone in need. Your data stays private and secure.',
    
  ),
];
