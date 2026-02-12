import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:story_view_demo/story_view/controller/story_controller.dart';
import 'package:story_view_demo/story_view/story.dart';
import 'package:story_view_demo/story_view/widgets/story_view.dart'
    as story_view;

class StoryScreenController extends GetxController {
  final List<Story> users;
  final int initialIndex;
  final PageController pageController;
  final StoryController storyController = StoryController();
  late List<List<story_view.StoryItem>> stories;

  StoryScreenController(this.users, this.initialIndex, this.pageController) {
    stories = users.map((user) {
      return user.stories.map((story) {
        if (story.storyType == "video") {
          return story_view.StoryItem.pageVideo(
            story.storyFile,
            controller: storyController,
            duration: const Duration(seconds: 10),
          );
        } else {
          return story_view.StoryItem.pageImage(
            url: story.storyFile,
            controller: storyController,
            duration: const Duration(seconds: 3),
          );
        }
      }).toList();
    }).toList();
    // pageController.addListener(_onPageScroll);
  }
  // void _onPageScroll() {
  //   if (pageController.page != null && pageController.page! % 1 != 0) {
  //     storyController.pause();
  //   }
  // }

  Future<void> onPageChange(int index) async {
    // await Future.delayed(const Duration(milliseconds: 200));
    // storyController.playFromStart();
    storyController.play();
  }

  void onStoryShow(story_view.StoryItem item) {
    // Handle story show event if needed
  }

  void onPreviousUser() {
    final currentPage = pageController.page?.round() ?? 0;
    if (currentPage > 0) {
      // If not on first user, go to previous user
      pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
    // If on first user, do nothing (don't go back)
  }

  void onNext() {
    final currentPage = pageController.page?.round() ?? 0;
    if (currentPage < users.length - 1) {
      // If not on last user, go to next user
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      // If on last user's last story, go back to previous screen
      Get.back();
    }
  }

  @override
  void onClose() {
    // pageController.removeListener(_onPageScroll);

    storyController.dispose();
    pageController.dispose();
    super.onClose();
  }
}
