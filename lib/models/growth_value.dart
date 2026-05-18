class GrowthDimension {
  final String id;
  final String name;
  final String icon;
  final int value; // 0-100
  final int maxValue;
  final String description;

  const GrowthDimension({
    required this.id,
    required this.name,
    required this.icon,
    this.value = 0,
    this.maxValue = 100,
    this.description = '',
  });

  GrowthDimension copyWith({int? value}) {
    return GrowthDimension(
      id: id,
      name: name,
      icon: icon,
      value: value ?? this.value,
      maxValue: maxValue,
      description: description,
    );
  }

  double get percentage => value / maxValue;
}
