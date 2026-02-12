import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:story_view_demo/story_view/story.dart';
import 'package:story_view_demo/story_view/story_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Story View Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    int loginUserId = 77;
    final dummyData = {
      "status": true,
      "message": "Data found successfully",
      "data": [
        {
          "user_id": 70,
          "username": "User One",
          "userprofile":
              "https://images.unsplash.com/photo-1575936123452-b67c3203c357?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8aW1hZ2V8ZW58MHx8MHx8fDA%3D",
          "stories": [
            {
              "story_id": 1,
              "storytype": "video",
              "storyfile":
                  "https://media.istockphoto.com/id/1927839672/video/male-mannequin-wearing-casual-clothing-at-store-window.mp4?s=mp4-640x640-is&k=20&c=NuaZDvQrMD6WKmzji9Zqx1o3fDWsjnpJUMl_0SiGwf0=",
              "is_liked": false
            },
            {
              "story_id": 2,
              "storytype": "image",
              "storyfile":
                  "https://upload.wikimedia.org/wikipedia/commons/b/b6/Image_created_with_a_mobile_phone.png",
              "is_liked": false
            },
            {
              "story_id": 3,
              "storytype": "image",
              "storyfile":
                  "https://images.unsplash.com/photo-1575936123452-b67c3203c357?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8aW1hZ2V8ZW58MHx8MHx8fDA%3D",
              "is_liked": false
            },
            {
              "story_id": 4,
              "storytype": "image",
              "storyfile":
                  "https://images.pexels.com/photos/414612/pexels-photo-414612.jpeg?cs=srgb&dl=pexels-souvenirpixels-414612.jpg&fm=jpg",
              "is_liked": false
            },
          ]
        },
        {
          "user_id": 78,
          "username": "Tester 2",
          "userprofile": "",
          "stories": [
            {
              "story_id": 5,
              "storytype": "image",
              "storyfile":
                  "https://images.unsplash.com/photo-1575936123452-b67c3203c357?fm=jpg&q=60&w=3000&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8aW1hZ2V8ZW58MHx8MHx8fDA%3D",
              "is_liked": false
            },
            {
              "story_id": 6,
              "storytype": "video",
              "storyfile":
                  "https://cdn.pixabay.com/video/2017/01/15/7374-199627560_large.mp4",
              "is_liked": false
            },
          ]
        },
        {
          "user_id": 68,
          "username": "Admin Test",
          "userprofile":
              "https://cdn.pixabay.com/photo/2015/04/23/22/00/new-year-background-736885_1280.jpg",
          "stories": [
            {
              "story_id": 7,
              "storytype": "image",
              "storyfile":
                  "https://cdn.pixabay.com/photo/2015/04/23/22/00/new-year-background-736885_1280.jpg",
              "is_liked": false
            },
            {
              "story_id": 8,
              "storytype": "video",
              "storyfile":
                  "https://cdn.pixabay.com/video/2023/05/24/164241-830460864_large.mp4",
              "is_liked": false
            },
            {
              "story_id": 9,
              "storytype": "image",
              "storyfile":
                  "https://cdn.pixabay.com/photo/2015/04/23/22/00/new-year-background-736885_1280.jpg",
              "is_liked": false
            },
          ]
        },
      ]
    };

    final stories = (dummyData['data'] as List)
        .map((user) => Story.fromJson(user))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Story View Demo'),
      ),
      body: Column(
        children: [
          buildStoriesBar(stories, context),
          const Divider(height: 1),
          Expanded(child: buildPostFeed()),
        ],
      ),
    );
  }

  Widget buildPostFeed() {
    final List<Map<String, String>> posts = [
      {
        "username": "User One",
        "profile":
            "https://images.unsplash.com/photo-1575936123452-b67c3203c357?fm=jpg&q=60&w=3000&auto=format&fit=crop",
        "image":
            "https://images.unsplash.com/photo-1682687220742-aba13b6e50ba?w=500&auto=format&fit=crop",
        "caption": "Exploring the beautiful mountains! 🏔️ #nature #adventure"
      },
      {
        "username": "Tester 2",
        "profile":
            "https://cdn.pixabay.com/photo/2015/04/23/22/00/new-year-background-736885_1280.jpg",
        "image":
            "https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?w=500&auto=format&fit=crop",
        "caption": "Serenity at its best. 🌿 #peace #landscape"
      },
      {
        "username": "Admin Test",
        "profile":
            "https://cdn.pixabay.com/photo/2015/04/23/22/00/new-year-background-736885_1280.jpg",
        "image":
            "https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=500&auto=format&fit=crop",
        "caption": "Magic in the woods. ✨ #forest #mist"
      },
      {
        "username": "User One",
        "profile":
            "https://images.unsplash.com/photo-1575936123452-b67c3203c357?fm=jpg&q=60&w=3000&auto=format&fit=crop",
        "image":
            "https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=500&auto=format&fit=crop",
        "caption": "Sunset vibes. 🌅 #sunset #ocean"
      },
      {
        "username": "Tester 2",
        "profile":
            "https://cdn.pixabay.com/photo/2015/04/23/22/00/new-year-background-736885_1280.jpg",
        "image":
            "https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=500&auto=format&fit=crop",
        "caption": "Road trip memories! 🚗 #travel #explore"
      },
    ];

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        return _buildPostItem(posts[index]);
      },
    );
  }

  Widget _buildPostItem(Map<String, String> post) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundImage: NetworkImage(post['profile']!),
              ),
              const SizedBox(width: 10),
              Text(
                post['username']!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const Spacer(),
              const Icon(Icons.more_vert),
            ],
          ),
        ),
        Image.network(
          post['image']!,
          fit: BoxFit.cover,
          width: double.infinity,
          height: 300,
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Row(
            children: [
              Icon(Icons.favorite_border, size: 28),
              SizedBox(width: 16),
              Icon(Icons.chat_bubble_outline, size: 26),
              SizedBox(width: 16),
              Icon(Icons.send_outlined, size: 26),
              Spacer(),
              Icon(Icons.bookmark_border, size: 28),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.black, fontSize: 14),
              children: [
                TextSpan(
                  text: post['username'],
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const TextSpan(text: ' '),
                TextSpan(text: post['caption']),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget buildStoriesBar(List<Story> stories, BuildContext context) {
    return SizedBox(
      height: 120,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        itemCount: stories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final user = stories[index];
          final hasStories = user.stories.isNotEmpty;
          return GestureDetector(
            onTap: () {
              // Open that user's stories
              Get.to(() => StoryScreen(users: stories, index: index));
            },
            child: Column(
              children: [
                Stack(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(2),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: hasStories
                            ? const LinearGradient(
                                colors: [
                                  Colors.red,
                                  Colors.yellow,
                                  Colors.purple
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              )
                            : const LinearGradient(
                                colors: [Colors.grey, Colors.grey],
                              ),
                      ),
                      child: CircleAvatar(
                        radius: 32,
                        backgroundImage: user.userprofile.isNotEmpty
                            ? NetworkImage(user.userprofile)
                            : null,
                        backgroundColor: Colors.grey[300],
                        child: user.userprofile.isEmpty
                            ? const Icon(Icons.person, size: 32)
                            : null,
                      ),
                    ),
                    if (index == 0) // Optional: "Your story" add icon
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black12, width: 1),
                          ),
                          child: const Icon(Icons.add,
                              size: 18, color: Colors.blue),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: 70,
                  child: Text(
                    user.username,
                    style: const TextStyle(fontSize: 13),
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
