// import 'package:story_view_demo/const.dart';
// import 'package:story_view_demo/story_view/controller/story_controller.dart';
// import 'package:story_view_demo/story_view/widgets/story_view.dart';


class StoryModel {
  StoryModel({
    this.status,
    this.message,
    this.data,
  });

  StoryModel.fromJson(dynamic json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? Story.fromJson(json['data']) : null;
  }

  bool? status;
  String? message;
  Story? data;
}

class Story {
  final int userId;
  final String username;
  final String userprofile;
  final List<StoryItem> stories;

  Story({
    required this.userId,
    required this.username,
    required this.userprofile,
    required this.stories,
  });

  factory Story.fromJson(Map<String, dynamic> json) {
    return Story(
      userId: json['user_id'],
      username: json['username'],
      userprofile: json['userprofile'] ?? '',
      stories: (json['stories'] as List)
          .map((story) => StoryItem.fromJson(story))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user_id': userId,
      'username': username,
      'userprofile': userprofile,
      'stories': stories.map((e) => e.toJson()).toList(),
    };
  }
}

class StoryItem {
  final int storyId;
  final String storyType;
  final String storyFile;
  final bool isLiked;

  StoryItem({
    required this.storyId,
    required this.storyType,
    required this.storyFile,
    required this.isLiked,
  });

  factory StoryItem.fromJson(Map<String, dynamic> json) {
    return StoryItem(
      storyId: json['story_id'],
      storyType: json['storytype'],
      storyFile: json['storyfile'],
      isLiked: json['is_liked'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'story_id': storyId,
      'storytype': storyType,
      'storyfile': storyFile,
      'is_liked': isLiked,
    };
  }
}

class User {
  User({
    this.id,
    this.username,
    this.profile,
  });

  User.fromJson(dynamic json) {
    id = json['id'];
    username = json['username'];
    profile = json['profile'];
  }

  num? id;
  String? username;
  String? profile;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['username'] = username;
    map['profile'] = profile;
    return map;
  }
}
