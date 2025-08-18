class StoryModel {
  final String name;
  final String imageUrl;
  final String time;
  final bool isNew;

  const StoryModel({
    required this.name,
    required this.imageUrl,
    required this.time,
    this.isNew = false,
  });

  StoryModel copyWith({
    String? name,
    String? imageUrl,
    String? time,
    bool? isNew,
  }) {
    return StoryModel(
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      time: time ?? this.time,
      isNew: isNew ?? this.isNew,
    );
  }
}
