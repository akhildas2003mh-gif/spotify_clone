import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

/// Simple song model. Replace the urls with your own (network or asset).
class Song {
  const Song({
    required this.title,
    required this.artist,
    required this.url,
  });

  final String title;
  final String artist;
  final String url;
}

const List<Song> kSongs = [
  Song(
    title: 'Earnmegam',
    artist: 'M. G. Sreekumar',
    url: 'https://www.youtube.com/watch?v=tjghhOQNwLg',
  ),
  Song(
    title: 'Song Two',
    artist: 'Mohanlal',
    url: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3',
  ),
  Song(
    title: 'Song Three',
    artist: 'Mohanlal',
    url: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3',
  ),
  Song(
    title: 'Song Four',
    artist: 'Mohanlal',
    url: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3',
  ),
  Song(
    title: 'Song Five',
    artist: 'Mohanlal',
    url: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-5.mp3',
  ),
  Song(
    title: 'Song Six',
    artist: 'Mohanlal',
    url: 'https://www.soundhelix.com/examples/mp3/SoundHelix-Song-6.mp3',
  ),
];

const String kHeaderImage =
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT6hYqZm9kCWbo_4A9R8f56IG8c1HplvSfN75YLx-7Zug&s=10';

class Mohanlal extends StatefulWidget {
  const Mohanlal({super.key});

  @override
  State<Mohanlal> createState() => _MohanlalState();
}

class _MohanlalState extends State<Mohanlal> {
  final AudioPlayer _player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _initPlayer();
  }

  Future<void> _initPlayer() async {
    // Surface playback errors (bad url, no network, ...) to the user.
    _player.playbackEventStream.listen(
      (_) {},
      onError: (Object e, StackTrace st) => _showError('Playback error: $e'),
    );

    try {
      await _player.setAudioSources(
        kSongs
            .map((s) => AudioSource.uri(Uri.parse(s.url), tag: s))
            .toList(),
        initialIndex: 0,
        initialPosition: Duration.zero,
      );
    } catch (e) {
      _showError('Could not load songs: $e');
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Future<void> _playIndex(int index) async {
    await _player.seek(Duration.zero, index: index);
    _player.play();
  }

  void _openFullPlayer() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF121212),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => SizedBox(
        height: MediaQuery.of(context).size.height * 0.9,
        child: _FullPlayer(player: _player),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool isWide = constraints.maxWidth >= 900;

        final Widget list = _SongListView(
          player: _player,
          onSongTap: _playIndex,
        );

        if (isWide) {
          // Tablet / desktop / web: list on the left, full player on the right.
          return Scaffold(
            backgroundColor: const Color(0xFF0B0B0B),
            body: Row(
              children: [
                Expanded(child: list),
                Container(
                  width: math.min(420, constraints.maxWidth * 0.36),
                  decoration: const BoxDecoration(
                    color: Color(0xFF121212),
                    border: Border(left: BorderSide(color: Colors.white12)),
                  ),
                  child: SafeArea(child: _FullPlayer(player: _player)),
                ),
              ],
            ),
          );
        }

        // Phone: list + mini player docked at the bottom.
        return Scaffold(
          backgroundColor: const Color(0xFF0B0B0B),
          body: list,
          bottomNavigationBar: _MiniPlayer(
            player: _player,
            onTap: _openFullPlayer,
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Song list (your original SliverAppBar + slivers)
// ---------------------------------------------------------------------------

class _SongListView extends StatelessWidget {
  const _SongListView({required this.player, required this.onSongTap});

  final AudioPlayer player;
  final ValueChanged<int> onSongTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final double height = MediaQuery.of(context).size.height;

        // Keep rows readable on wide panes: max 700px, centered.
        const double maxContentWidth = 700;
        final double sidePadding =
            width > maxContentWidth + 32 ? (width - maxContentWidth) / 2 : 16;

        // Header height adapts to screen height (portrait / landscape).
        final double expandedHeight = (height * 0.38).clamp(180.0, 350.0);

        return CustomScrollView(
          slivers: [
            SliverAppBar(
              actions: [
                IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert)),
              ],
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              expandedHeight: expandedHeight,
              pinned: true,
              floating: false,
              flexibleSpace: FlexibleSpaceBar(
                centerTitle: true,
                title: const Text(
                  'Mohanlal',
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                background: Image.network(
                  kHeaderImage,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      const ColoredBox(color: Colors.black26),
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.fromLTRB(sidePadding, 24, sidePadding, 24),
              sliver: SliverList.separated(
                itemCount: kSongs.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, index) => _SongTile(
                  player: player,
                  index: index,
                  song: kSongs[index],
                  onTap: () => onSongTap(index),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _SongTile extends StatelessWidget {
  const _SongTile({
    required this.player,
    required this.index,
    required this.song,
    required this.onTap,
  });

  final AudioPlayer player;
  final int index;
  final Song song;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int?>(
      stream: player.currentIndexStream,
      builder: (context, indexSnap) {
        final bool isCurrent = indexSnap.data == index;
        return StreamBuilder<bool>(
          stream: player.playingStream,
          builder: (context, playingSnap) {
            final bool isPlaying = isCurrent && (playingSnap.data ?? false);
            return Material(
              color: isCurrent ? Colors.green.shade600 : Colors.green.shade800,
              borderRadius: BorderRadius.circular(10),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: onTap,
                child: SizedBox(
                  height: 65,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 32,
                          child: Center(
                            child: isCurrent
                                ? Icon(
                                    isPlaying
                                        ? Icons.equalizer_rounded
                                        : Icons.pause_rounded,
                                    color: Colors.white,
                                  )
                                : Text(
                                    '${index + 1}',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 16,
                                    ),
                                  ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                song.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                song.artist,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          isPlaying
                              ? Icons.pause_circle_filled_rounded
                              : Icons.play_circle_fill_rounded,
                          color: Colors.white,
                          size: 32,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Mini player (phone)
// ---------------------------------------------------------------------------

class _MiniPlayer extends StatelessWidget {
  const _MiniPlayer({required this.player, required this.onTap});

  final AudioPlayer player;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<int?>(
      stream: player.currentIndexStream,
      builder: (context, snap) {
        final int? index = snap.data;
        final Song? song =
            (index != null && index < kSongs.length) ? kSongs[index] : null;

        return Material(
          color: const Color(0xFF1B1B1B),
          child: SafeArea(
            top: false,
            child: InkWell(
              onTap: onTap,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _MiniProgress(player: player),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: Colors.green.shade700,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.music_note_rounded,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                song?.title ?? 'Nothing playing',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                song?.artist ?? '',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white60,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: player.seekToPrevious,
                          icon: const Icon(Icons.skip_previous_rounded),
                          color: Colors.white,
                        ),
                        _PlayPauseButton(player: player, size: 28),
                        IconButton(
                          onPressed: player.seekToNext,
                          icon: const Icon(Icons.skip_next_rounded),
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _MiniProgress extends StatelessWidget {
  const _MiniProgress({required this.player});

  final AudioPlayer player;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Duration?>(
      stream: player.durationStream,
      builder: (context, durSnap) {
        final int total = durSnap.data?.inMilliseconds ?? 0;
        return StreamBuilder<Duration>(
          stream: player.positionStream,
          builder: (context, posSnap) {
            final int pos = posSnap.data?.inMilliseconds ?? 0;
            return LinearProgressIndicator(
              value: total > 0 ? (pos / total).clamp(0.0, 1.0) : 0,
              minHeight: 2,
              backgroundColor: Colors.white12,
              color: Colors.greenAccent,
            );
          },
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Full player (bottom sheet on phone, side panel on wide screens)
// ---------------------------------------------------------------------------

class _FullPlayer extends StatelessWidget {
  const _FullPlayer({required this.player});

  final AudioPlayer player;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Artwork scales with the available space (works in landscape too).
        final double artSize = math
            .min(constraints.maxWidth * 0.75, constraints.maxHeight * 0.4)
            .clamp(120.0, 340.0);

        return SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight - 40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                StreamBuilder<int?>(
                  stream: player.currentIndexStream,
                  builder: (context, snap) {
                    final int? index = snap.data;
                    final Song? song = (index != null && index < kSongs.length)
                        ? kSongs[index]
                        : null;
                    return Column(
                      children: [
                        Container(
                          width: artSize,
                          height: artSize,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Colors.green.shade400,
                                Colors.green.shade900,
                              ],
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black54,
                                blurRadius: 24,
                                offset: Offset(0, 12),
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.music_note_rounded,
                            size: artSize * 0.4,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          song?.title ?? 'Nothing playing',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          song?.artist ?? '',
                          style: const TextStyle(
                            color: Colors.white60,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 20),
                _SeekBarSection(player: player),
                const SizedBox(height: 8),
                _Controls(player: player),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SeekBarSection extends StatefulWidget {
  const _SeekBarSection({required this.player});

  final AudioPlayer player;

  @override
  State<_SeekBarSection> createState() => _SeekBarSectionState();
}

class _SeekBarSectionState extends State<_SeekBarSection> {
  double? _dragValue; // ms while the user is dragging

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Duration?>(
      stream: widget.player.durationStream,
      builder: (context, durSnap) {
        final Duration duration = durSnap.data ?? Duration.zero;
        final double max = math.max(duration.inMilliseconds.toDouble(), 1);

        return StreamBuilder<Duration>(
          stream: widget.player.positionStream,
          builder: (context, posSnap) {
            final Duration position = posSnap.data ?? Duration.zero;
            final double value = (_dragValue ?? position.inMilliseconds.toDouble())
                .clamp(0.0, max);

            return Column(
              children: [
                SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 4,
                    activeTrackColor: Colors.greenAccent,
                    inactiveTrackColor: Colors.white24,
                    thumbColor: Colors.greenAccent,
                    overlayShape: SliderComponentShape.noOverlay,
                  ),
                  child: Slider(
                    min: 0,
                    max: max,
                    value: value,
                    onChanged: duration == Duration.zero
                        ? null
                        : (v) => setState(() => _dragValue = v),
                    onChangeEnd: (v) {
                      widget.player.seek(Duration(milliseconds: v.round()));
                      setState(() => _dragValue = null);
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _fmt(Duration(milliseconds: value.round())),
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        _fmt(duration),
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  String _fmt(Duration d) {
    final String m = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final String s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return d.inHours > 0 ? '${d.inHours}:$m:$s' : '$m:$s';
  }
}

class _Controls extends StatelessWidget {
  const _Controls({required this.player});

  final AudioPlayer player;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Shuffle
        StreamBuilder<bool>(
          stream: player.shuffleModeEnabledStream,
          builder: (context, snap) {
            final bool enabled = snap.data ?? false;
            return IconButton(
              tooltip: 'Shuffle',
              icon: Icon(
                Icons.shuffle_rounded,
                color: enabled ? Colors.greenAccent : Colors.white54,
              ),
              onPressed: () async {
                if (!enabled) await player.shuffle();
                await player.setShuffleModeEnabled(!enabled);
              },
            );
          },
        ),
        IconButton(
          tooltip: 'Previous',
          iconSize: 38,
          color: Colors.white,
          icon: const Icon(Icons.skip_previous_rounded),
          onPressed: player.seekToPrevious,
        ),
        _PlayPauseButton(player: player, size: 56, filled: true),
        IconButton(
          tooltip: 'Next',
          iconSize: 38,
          color: Colors.white,
          icon: const Icon(Icons.skip_next_rounded),
          onPressed: player.seekToNext,
        ),
        // Repeat (off -> all -> one)
        StreamBuilder<LoopMode>(
          stream: player.loopModeStream,
          builder: (context, snap) {
            final LoopMode mode = snap.data ?? LoopMode.off;
            const List<LoopMode> order = [
              LoopMode.off,
              LoopMode.all,
              LoopMode.one,
            ];
            return IconButton(
              tooltip: 'Repeat',
              icon: Icon(
                mode == LoopMode.one
                    ? Icons.repeat_one_rounded
                    : Icons.repeat_rounded,
                color:
                    mode == LoopMode.off ? Colors.white54 : Colors.greenAccent,
              ),
              onPressed: () => player.setLoopMode(
                order[(order.indexOf(mode) + 1) % order.length],
              ),
            );
          },
        ),
      ],
    );
  }
}

/// Play / pause / replay / loading button driven by the player state.
class _PlayPauseButton extends StatelessWidget {
  const _PlayPauseButton({
    required this.player,
    required this.size,
    this.filled = false,
  });

  final AudioPlayer player;
  final double size;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<PlayerState>(
      stream: player.playerStateStream,
      builder: (context, snap) {
        final PlayerState? state = snap.data;
        final ProcessingState? processing = state?.processingState;
        final bool playing = state?.playing ?? false;

        Widget child;
        VoidCallback? onPressed;

        if (processing == ProcessingState.loading ||
            processing == ProcessingState.buffering) {
          child = SizedBox(
            width: size * 0.5,
            height: size * 0.5,
            child: CircularProgressIndicator(
              strokeWidth: 3,
              color: filled ? Colors.black : Colors.white,
            ),
          );
          onPressed = null;
        } else if (!playing) {
          child = Icon(
            Icons.play_arrow_rounded,
            size: size * 0.7,
            color: filled ? Colors.black : Colors.white,
          );
          onPressed = player.play;
        } else if (processing != ProcessingState.completed) {
          child = Icon(
            Icons.pause_rounded,
            size: size * 0.7,
            color: filled ? Colors.black : Colors.white,
          );
          onPressed = player.pause;
        } else {
          child = Icon(
            Icons.replay_rounded,
            size: size * 0.7,
            color: filled ? Colors.black : Colors.white,
          );
          onPressed = () => player.seek(Duration.zero, index: 0);
        }

        return Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: filled ? Colors.greenAccent : Colors.transparent,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: onPressed,
            icon: child,
          ),
        );
      },
    );
  }
}