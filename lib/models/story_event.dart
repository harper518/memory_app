class StoryEvent {
  final String id;
  final DateTime date;
  final String title;
  final String sceneId; // school/canteen/park/home/market/farm
  final String description;
  final String question;
  final String yesOutcome;
  final String noOutcome;
  final Map<String, int> yesGrowthEffects; // dimensionId -> delta
  final Map<String, int> noGrowthEffects;
  final String? photoPath;

  const StoryEvent({
    required this.id,
    required this.date,
    required this.title,
    required this.sceneId,
    required this.description,
    required this.question,
    required this.yesOutcome,
    required this.noOutcome,
    required this.yesGrowthEffects,
    required this.noGrowthEffects,
    this.photoPath,
  });
}
