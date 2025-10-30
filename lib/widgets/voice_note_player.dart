import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

/// A reusable widget to play voice notes from a URL.
///
/// It includes a play/pause button and a simple progress bar, making it
/// a core component for the app's voice-first user experience.
class VoiceNotePlayer extends StatefulWidget {
  const VoiceNotePlayer({
    super.key,
    required this.audioUrl,
  });

  /// The URL of the voice note to be played.
  final String audioUrl;

  @override
  State<VoiceNotePlayer> createState() => _VoiceNotePlayerState();
}

class _VoiceNotePlayerState extends State<VoiceNotePlayer> {
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    // It's better to initialize asynchronously and not block the build method.
    _initAudioPlayer();
  }

  Future<void> _initAudioPlayer() async {
    try {
      // Set the audio source from the URL provided by the widget.
      await _audioPlayer.setUrl(widget.audioUrl);
      setState(() {
        _isInitialized = true;
      });
    } catch (e) {
      // Handle potential errors, e.g., invalid URL or network issues.
      print("Error initializing audio player: $e");
    }
  }

  @override
  void dispose() {
    // It's crucial to release the audio player's resources to avoid memory leaks.
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_isInitialized) {
      // Show a loading indicator while the audio is being prepared.
      return const Padding(
        padding: EdgeInsets.all(8.0),
        child: Row(
          children: [
            Icon(Icons.mic),
            Expanded(child: LinearProgressIndicator()),
          ],
        ),
      );
    }

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // This StreamBuilder rebuilds the play/pause icon based on player state.
            StreamBuilder<PlayerState>(
              stream: _audioPlayer.playerStateStream,
              builder: (context, snapshot) {
                final playerState = snapshot.data;
                final processingState = playerState?.processingState;
                final isPlaying = playerState?.playing ?? false;

                if (processingState == ProcessingState.loading ||
                    processingState == ProcessingState.buffering) {
                  return const SizedBox(
                    width: 24,
                    height: 24,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  );
                } else if (isPlaying != true) {
                  return IconButton(
                    icon: const Icon(Icons.play_arrow),
                    onPressed: _audioPlayer.play,
                  );
                } else if (processingState != ProcessingState.completed) {
                  return IconButton(
                    icon: const Icon(Icons.pause),
                    onPressed: _audioPlayer.pause,
                  );
                } else {
                  return IconButton(
                    icon: const Icon(Icons.replay),
                    onPressed: () => _audioPlayer.seek(Duration.zero),
                  );
                }
              },
            ),
            const SizedBox(width: 8),

            // This StreamBuilder updates the progress bar and duration text.
            Expanded(
              child: StreamBuilder<Duration>(
                stream: _audioPlayer.positionStream,
                builder: (context, snapshot) {
                  final position = snapshot.data ?? Duration.zero;
                  final duration = _audioPlayer.duration ?? Duration.zero;

                  return Slider(
                    value: position.inMilliseconds.toDouble(),
                    onChanged: (value) {
                      _audioPlayer.seek(Duration(milliseconds: value.toInt()));
                    },
                    min: 0.0,
                    max: duration.inMilliseconds.toDouble() + 1.0, // +1 to avoid error
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}