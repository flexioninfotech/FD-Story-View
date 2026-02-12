import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:video_player/video_player.dart';

import '../controller/story_controller.dart';
import '../utils.dart';

class VideoLoader {
  String url;

  File? videoFile;

  Map<String, dynamic>? requestHeaders;

  LoadState state = LoadState.loading;

  VideoLoader(this.url, {this.requestHeaders});

  void loadVideo(VoidCallback onComplete) {
    if (videoFile != null) {
      state = LoadState.success;
      onComplete();
    }

    final fileStream = DefaultCacheManager()
        .getFileStream(url, headers: requestHeaders as Map<String, String>?);

    fileStream.listen((fileResponse) {
      if (fileResponse is FileInfo) {
        if (videoFile == null) {
          state = LoadState.success;
          videoFile = fileResponse.file;
          onComplete();
        }
      }
    });
  }
}

class StoryVideo extends StatefulWidget {
  final StoryController? storyController;
  final VideoLoader videoLoader;

  StoryVideo(this.videoLoader, {this.storyController, Key? key})
      : super(key: key ?? UniqueKey());

  static StoryVideo url(String url,
      {StoryController? controller,
      Map<String, dynamic>? requestHeaders,
      Key? key}) {
    return StoryVideo(
      VideoLoader(url, requestHeaders: requestHeaders),
      storyController: controller,
      key: key,
    );
  }

  @override
  State<StatefulWidget> createState() {
    return StoryVideoState();
  }
}

class StoryVideoState extends State<StoryVideo> {
  Future<void>? playerLoader;
  StreamSubscription? _streamSubscription;
  VideoPlayerController? playerController;
  bool _isDisposed = false;

  @override
  void initState() {
    super.initState();

    widget.storyController!.pause();

    widget.videoLoader.loadVideo(() {
      if (_isDisposed) return;
      
      if (widget.videoLoader.state == LoadState.success) {
        try {
          playerController = VideoPlayerController.file(widget.videoLoader.videoFile!);

          playerController!.initialize().then((v) {
            if (!mounted || _isDisposed) return;
            setState(() {});
            widget.storyController!.play();
          }).catchError((error) {
            print('Error initializing video: $error');
            if (!mounted || _isDisposed) return;
            setState(() {});
          });

          if (widget.storyController != null) {
            _streamSubscription = widget.storyController!.playbackNotifier.listen((playbackState) {
              if (!mounted || _isDisposed) return;
              
              if (playbackState == PlaybackState.pause) {
                playerController?.pause();
              } else if (playbackState == PlaybackState.playFromStart) {
                playerController?.seekTo(const Duration(seconds: 0));
                playerController?.play();
              } else {
                playerController?.play();
              }
            });
          }
        } catch (e) {
          print('Error creating video controller: $e');
          if (!mounted || _isDisposed) return;
          setState(() {});
        }
      } else {
        if (!mounted || _isDisposed) return;
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _isDisposed = true;
    if (playerController != null) {
      playerController!.pause();
      playerController!.dispose();
      playerController = null;
    }
    _streamSubscription?.cancel();
    super.dispose();
  }

  Widget getContentView() {
    if (widget.videoLoader.state == LoadState.success &&
        playerController?.value.isInitialized == true) {
      var width = playerController!.value.size.width;
      var height = playerController!.value.size.height;
      return Stack(
        children: [
          SizedBox.expand(
            child: FittedBox(
              fit: width >= height ? BoxFit.fitWidth : BoxFit.cover,
              child: SizedBox(
                width: width,
                height: height,
                child: VideoPlayer(playerController!),
              ),
            ),
          ),
        ],
      );
    }

    return const Center(
      child: SizedBox(
        width: 70,
        height: 70,
        child: CircularProgressIndicator(
          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
          strokeWidth: 3,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      height: double.infinity,
      width: double.infinity,
      child: getContentView(),
    );
  }
}
