import 'package:figma_squircle_updated/figma_squircle.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:story_view_demo/const.dart';
import 'package:story_view_demo/font_extension.dart';
import 'package:story_view_demo/story_view/story.dart';
import 'package:story_view_demo/story_view/story_screen_controller.dart';
import 'package:story_view_demo/story_view/utils.dart';
import 'package:story_view_demo/story_view/widgets/story_view.dart';

class StoryScreen extends StatelessWidget {
  final List<Story> users;
  final int index;

  const StoryScreen({Key? key, required this.users, required this.index})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    StoryScreenController controller =
        StoryScreenController(users, index, PageController(initialPage: index));
    return Material(
      color: Colors.black,
      child: GetBuilder<StoryScreenController>(
          init: controller,
          builder: (context) {
            return PageView(
              allowImplicitScrolling: false,
              controller: controller.pageController,
              onPageChanged: controller.onPageChange,
              children: List.generate(controller.stories.length, (index) {
                final currentUser = users[index];
                return StoryView(
                  storyItems: controller.stories[index],
                  inline: true,
                  onStoryShow: controller.onStoryShow,
                  onBack: controller.onPreviousUser,
                  onComplete: controller.onNext,
                  progressPosition: ProgressPosition.top,
                  repeat: false,
                  controller: controller.storyController,
                  onVerticalSwipeComplete: (direction) {
                    if (direction == Direction.down) {
                      Get.back();
                    }
                  },
                  overlayWidget: (item) {
                    return Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 23, horizontal: 15),
                          child: GestureDetector(
                            onTap: () {
                              controller.storyController.pause();
                            },
                            child: Row(
                              children: [
                                if (currentUser.userprofile.isNotEmpty)
                                  ClipSmoothRect(
                                    radius: const SmoothBorderRadius.all(
                                        SmoothRadius(
                                            cornerRadius: 8,
                                            cornerSmoothing: cornerSmoothing)),
                                    child: Image.network(
                                      currentUser.userprofile,
                                      width: 40,
                                      height: 40,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Container(
                                          width: 40,
                                          height: 40,
                                          color: Colors.grey[300],
                                          child: const Icon(Icons.person),
                                        );
                                      },
                                    ),
                                  ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(
                                              currentUser.username,
                                              style: MyTextStyle.gilroyBold(
                                                  size: 16, color: cWhite),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        "@${currentUser.username}",
                                        style: MyTextStyle.gilroyLight(
                                            color: cWhite, size: 15),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const Spacer()
                      ],
                    );
                  },
                );
              }),
            );
          }),
    );
  }
}

// onNextTap: controller.onChangeOfStory,
// onStoryShowComplete: controller.onUserChange
