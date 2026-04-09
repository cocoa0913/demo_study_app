import 'package:flutter/material.dart';
import '../models/models.dart';
import 'taehyung_episode1_screen.dart';
import 'foo_episode1_screen.dart';

class EpisodeListScreen extends StatelessWidget {
  final StudyPackage package;
  const EpisodeListScreen({super.key, required this.package});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7FB),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: package.color,
            foregroundColor: Colors.white,
            iconTheme: const IconThemeData(color: Colors.white),
            flexibleSpace: FlexibleSpaceBar(
              centerTitle: false,
              titlePadding:
                  const EdgeInsets.symmetric(horizontal: 56, vertical: 14),
              title: Text(
                package.authorName,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      package.color,
                      package.color.withValues(alpha: 0.7),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 70, 20, 50),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          package.icon,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        package.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        package.description,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            sliver: SliverList.separated(
              itemCount: package.episodes.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final ep = package.episodes[index];
                return _EpisodeTile(
                  episode: ep,
                  color: package.color,
                  onTap: ep.locked ? null : () => _open(context, ep),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _open(BuildContext context, Episode ep) {
    if (ep.number != 1) return;
    Widget target;
    switch (package.type) {
      case PackageType.taehyung:
        target = const TaehyungEpisode1Screen();
        break;
      case PackageType.foo:
        target = const FooEpisode1Screen();
        break;
    }
    Navigator.push(context, MaterialPageRoute(builder: (_) => target));
  }
}

class _EpisodeTile extends StatelessWidget {
  final Episode episode;
  final Color color;
  final VoidCallback? onTap;

  const _EpisodeTile({
    required this.episode,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final locked = episode.locked;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 12,
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: locked
                      ? const Color(0xFFEDEDF2)
                      : color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: Text(
                  episode.number.toString().padLeft(2, '0'),
                  style: TextStyle(
                    color: locked ? Colors.black38 : color,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      episode.title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: locked
                            ? Colors.black38
                            : const Color(0xFF1A1A2E),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      episode.subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: locked ? Colors.black26 : Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                locked ? Icons.lock_rounded : Icons.play_circle_fill_rounded,
                color: locked ? Colors.black26 : color,
                size: 26,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
