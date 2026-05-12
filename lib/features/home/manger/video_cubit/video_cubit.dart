import 'package:bloc_statemanagement/features/home/manger/video_cubit/video_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:video_player/video_player.dart';

class VideoCubit extends Cubit<VideoState> {

  VideoCubit() : super(VideoInitial());

  static VideoCubit get(context) =>
      BlocProvider.of(context);

  late VideoPlayerController controller;

  bool isMuted = false;

  Future initVideo(String path) async {

    emit(VideoLoading());

    controller = VideoPlayerController.asset(path);

    await controller.initialize();

    await controller.setVolume(1.0);

    controller.addListener(() {

      if (!isClosed) {
        emit(VideoReady());
      }
    });

    emit(VideoReady());
  }

  void playPause() {

    if (controller.value.isPlaying) {

      controller.pause();

      emit(VideoPaused());

    } else {

      controller.play();

      emit(VideoPlaying());
    }
  }

  void toggleVolume() {

    isMuted = !isMuted;

    controller.setVolume(
      isMuted ? 0.0 : 1.0,
    );

    emit(VideoReady());
  }

  @override
  Future<void> close() {

    controller.dispose();

    return super.close();
  }
}