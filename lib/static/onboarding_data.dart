class OnboardingContent {
  String image;
  String title;
  String description;

  OnboardingContent({
    required this.image,
    required this.title,
    required this.description,
  });
}

List<OnboardingContent> contents = [
  OnboardingContent(
    title: 'Find Pharmacies',
    image: 'assets/search.png',
    description: 'Locate the nearest pharmacies based on your \nlocation with real-time availability.',
  ),
  OnboardingContent(
    title: 'Medication Information',
    image: 'assets/medicinedoc.png',
    description: 'Access detailed information about medications \nincluding usage, side effects, and interactions.',
  ),
  OnboardingContent(
    title: 'Prescription Management',
    image: 'assets/prescription.png',
    description: 'Keep track of your prescriptions and set up reminders \nfor refills and medications.',
  ),
  OnboardingContent(
    title: 'New her ?',
    image: 'assets/get_started.png',
    description: 'Let’s get you started on your health journey!',
  ),
];
