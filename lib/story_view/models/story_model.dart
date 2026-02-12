class StoryModel {
  final int userId;
  final String username;
  final String userProfile;
  final List<Story> stories;

  StoryModel({
    required this.userId,
    required this.username,
    required this.userProfile,
    required this.stories,
  });

  factory StoryModel.fromJson(Map<String, dynamic> json) {
    return StoryModel(
      userId: json['user_id'],
      username: json['username'],
      userProfile: json['userprofile'],
      stories: (json['stories'] as List)
          .map((story) => Story.fromJson(story))
          .toList(),
    );
  }
}

class Story {
  final int storyId;
  final String storyType;
  final String storyFile;
  final bool isLiked;

  Story({
    required this.storyId,
    required this.storyType,
    required this.storyFile,
    required this.isLiked,
  });

  factory Story.fromJson(Map<String, dynamic> json) {
    return Story(
      storyId: json['story_id'],
      storyType: json['storytype'],
      storyFile: json['storyfile'],
      isLiked: json['is_liked'],
    );
  }
} 