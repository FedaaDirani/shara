import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:shrara_app/core/constants/app_colors.dart';

import '../../../../core/constants/app_images.dart';

class AudioWavePlayer extends StatefulWidget {
  final String audioUrl;

  AudioWavePlayer({super.key, required this.audioUrl});

  @override
  State<AudioWavePlayer> createState() => _AudioWavePlayerState();
}

class _AudioWavePlayerState extends State<AudioWavePlayer> {
  final AudioPlayer player = AudioPlayer();
  bool isPlaying = false;
  bool isLoading = false;
  void checkUrl() async {
    final url = widget.audioUrl;
    try {
      print("CHECKING URL...");
      final request = await HttpClient().getUrl(Uri.parse(url));
      final response = await request.close();
      print("STATUS CODE => ${response.statusCode}");
      print("CONTENT-LENGTH => ${response.contentLength}");
    } catch (e) {
      print("HTTP ERROR => $e");
    }
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    checkUrl();

    player.onPlayerStateChanged.listen((state) {
      setState(() {
        isPlaying = state == PlayerState.playing;
        if (state == PlayerState.playing ||
            state == PlayerState.paused ||
            state == PlayerState.completed) {
          isLoading = false;
        }
      });
    });

    player.onDurationChanged.listen((duration) {
      if (duration > Duration.zero) {
        setState(() => isLoading = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(.15),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () async {
              if (isLoading) return;

              if (isPlaying) {
                await player.pause();
              } else {
                setState(() => isLoading = true);

                await player.setSourceUrl(
                  widget.audioUrl,
                  mimeType: "audio/mpeg",
                );

                await player.resume();
              }
            },
            child: isLoading
                ? const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 3),
                  )
                : Container(
                    width: 54,
                    height: 54,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.lightBlueColor,
                    ),
                    child: Icon(
                      isPlaying ? Icons.pause : Icons.play_arrow,
                      size: 34,
                      color: AppColors.enabledButtonColor,
                    ),
                  ),
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Image.asset(
              AppImages.audioWavesImage,
              fit: BoxFit.cover,
              height: 40,
              width: 150,
            ),
          ),
        ],
      ),
    );
  }
}
