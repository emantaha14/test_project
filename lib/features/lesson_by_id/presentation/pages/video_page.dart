import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pop_course/core/common_widgets/default_sized_box.dart';
import 'package:pop_course/features/buy_course_section/data/models/full_course_by_id_model.dart';
import 'package:vdocipher_flutter/vdocipher_flutter.dart';

import '../cubit/mark_as_finished/mark_finished_cubit.dart';
import '../widgets/video_widgets/description_txt.dart';
import '../widgets/video_widgets/mark_as_finished_button.dart';
import '../widgets/video_widgets/video_discription.dart';

class VideoPage extends StatefulWidget {
  final String otp;
  final String playBackInfo;
  final String title;
  final String description;
  final String lessonId;
  final Data courseData;

  const VideoPage({
    super.key,
    required this.otp,
    required this.playBackInfo,
    required this.title,
    required this.description,
    required this.lessonId,
    required this.courseData,
  });

  @override
  VideoPageState createState() => VideoPageState();
}

class VideoPageState extends State<VideoPage> {
  bool _isFinished = false;

  @override
  void initState() {
    super.initState();
    _isFinished = widget.courseData.userLessonProgress.any((progress) =>
        progress.lessonId == widget.lessonId && progress.finished);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MarkFinishedCubit, MarkFinishedState>(
      listener: (context, state) {
        if (state is MarkFinishedSuccessState &&
            state.lessonId == widget.lessonId) {
          setState(() {
            _isFinished = true;
          });
        }
      },
      child: VdoPlaybackView(
        otp: widget.otp,
        playBackInfo: widget.playBackInfo,
        controls: true,
        description: widget.description,
        title: widget.title,
        lessonId: widget.lessonId,
        courseData: widget.courseData,
        isFinished: _isFinished,
      ),
    );
  }
}

class VdoPlaybackView extends StatefulWidget {
  final String otp;
  final String playBackInfo;
  final bool controls;
  final String title;
  final String description;
  final String lessonId;
  final Data courseData;
  final bool isFinished;

  const VdoPlaybackView({
    super.key,
    required this.otp,
    required this.playBackInfo,
    this.controls = true,
    required this.description,
    required this.title,
    required this.lessonId,
    required this.courseData,
    required this.isFinished,
  });

  @override
  VdoPlaybackViewState createState() => VdoPlaybackViewState();
}


class VdoPlaybackViewState extends State<VdoPlaybackView> {
  VdoPlayerController? _controller;
  VdoPlayerValue? vdoPlayerValue;
  final double aspectRatio = 16 / 9;
  final ValueNotifier<bool> _isFullScreen = ValueNotifier(false);
  Duration? duration;
  EmbedInfo? embedInfo;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  @override
  void dispose() {
    _controller?.dispose();
    _isFullScreen.dispose();
    super.dispose();
  }

  void _initializePlayer() {
    if (widget.otp.isNotEmpty && widget.playBackInfo.isNotEmpty) {
      embedInfo = EmbedInfo.streaming(
        otp: widget.otp,
        playbackInfo: widget.playBackInfo,
      );
    } else {
      debugPrint("Error: OTP or playback info is null or empty");
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DefaultSizedBox.vertical(19.h),
          _buildVideoPlayer(),
          DefaultSizedBox.vertical(22.35.h),
          if (!widget.isFinished) _buildMarkAsFinishedButton(),
          DefaultSizedBox.vertical(29.h),
          DescriptionTxt(videoTitle: widget.title),
          DefaultSizedBox.vertical(11.h),
          VideoDescription(description: widget.description),
        ],
      ),
    );
  }

  Widget _buildVideoPlayer() {
    return Stack(
      alignment: Alignment.center,
      children: [
        SizedBox(
          width: _getPlayerWidth(),
          height: _getPlayerHeight(),
          child: embedInfo == null
              ? const Center(child: Text("Error: Video info not available"))
              : VdoPlayer(
            embedInfo: embedInfo!,
            aspectRatio: aspectRatio,
            onError: _onVdoError,
            onFullscreenChange: _onFullscreenChange,
            onPlayerCreated: _onPlayerCreated,
            controls: widget.controls,
            onPictureInPictureModeChanged: _onPictureInPictureModeChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildMarkAsFinishedButton() {
    return MarkAsFinishedButton(
      lessonId: widget.lessonId,
    );
  }

  void _onVdoError(VdoError vdoError) {
    if (kDebugMode) {
      print("Oops, the system encountered a problem: ${vdoError.message}");
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Video playback error: ${vdoError.message}")),
    );
  }

  void _onPlayerCreated(VdoPlayerController? controller) {
    if (controller != null) {
      setState(() {
        _controller = controller;
        _setupPlayerListeners();
      });
    }
  }

  void _setupPlayerListeners() {
    _controller?.addListener(() {
      if (!mounted) return;
      setState(() {
        vdoPlayerValue = _controller?.value;
      });
    });
  }

  void _onPictureInPictureModeChanged(bool isInPictureInPictureMode) {
    if (kDebugMode) {
      print("Picture-in-picture mode changed: $isInPictureInPictureMode");
    }
  }

  void _onFullscreenChange(bool isFullscreen) {
    _isFullScreen.value = isFullscreen;
    if (kDebugMode) {
      print("Fullscreen mode changed: $isFullscreen");
    }
  }

  double _getPlayerWidth() {
    return double.infinity;
  }

  double _getPlayerHeight() {
    return _isFullScreen.value ? MediaQuery.of(context).size.height : 293.65.h;
  }
}
