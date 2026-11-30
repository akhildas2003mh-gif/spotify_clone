import 'package:flutter/material.dart';

class MussicPage extends StatelessWidget {
  const MussicPage({super.key});

  static const Color backgroundColor = Color(0xFF121212);
  static const Color greenColor = Color(0xFF1ED760);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Stack(
        children: [
          // Background gradient
          Container(
            height: 300,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF9C005D),
                  Color(0xFF50102F),
                  Color(0xFF121212),
                ],
              ),
            ),
          ),

          // Main content
          SafeArea(
            bottom: false,
            child: CustomScrollView(
              slivers: [
                // AppBar
                SliverAppBar(
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  pinned: false,
                  leading: const BackButton(color: Colors.white),
                  title: const Text(
                    'Music',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  centerTitle: true,
                ),

                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Discover new music
                      const Center(
                        child: Text(
                          'Discover new music',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      _horizontalAlbums([
                        _Album(
                          'New Music Friday India',
                          'New releases',
                          'https://picsum.photos/300?random=11',
                        ),
                        _Album(
                          'Discover Weekly',
                          'Playlist',
                          'https://picsum.photos/300?random=12',
                        ),
                        _Album(
                          'Release Radar',
                          'New music',
                          'https://picsum.photos/300?random=13',
                        ),
                      ]),

                      const SizedBox(height: 24),

                      // Playlists from editors
                      _sectionTitle('Playlists from our Editors'),

                      const SizedBox(height: 12),

                      _horizontalAlbums([
                        _Album(
                          'Hot Hits Hindi',
                          'Popular hits',
                          'https://picsum.photos/300?random=21',
                        ),
                        _Album(
                          'Hot Hits Telugu',
                          'Trending songs',
                          'https://picsum.photos/300?random=22',
                        ),
                        _Album(
                          'Latest Dance Tamil',
                          'Dance playlist',
                          'https://picsum.photos/300?random=23',
                        ),
                      ]),

                      const SizedBox(height: 26),

                      // Browse all
                      _sectionTitle('Browse all'),

                      const SizedBox(height: 12),

                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                        ),
                        child: GridView.count(
                          crossAxisCount: 2,
                          shrinkWrap: true,
                          physics:
                              const NeverScrollableScrollPhysics(),
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 2.1,
                          children: const [
                            _CategoryCard(
                              'Made For You',
                              Color(0xFF8061A6),
                            ),
                            _CategoryCard(
                              'New Releases',
                              Color(0xFF608500),
                            ),
                            _CategoryCard(
                              'Cricket Fever',
                              Color(0xFF168B20),
                            ),
                            _CategoryCard(
                              'Summer',
                              Color(0xFF148C7A),
                            ),
                            _CategoryCard(
                              'Hindi',
                              Color(0xFFE6007E),
                            ),
                            _CategoryCard(
                              'Tamil',
                              Color(0xFFB75A00),
                            ),
                            _CategoryCard(
                              'Charts',
                              Color(0xFF8150A6),
                            ),
                            _CategoryCard(
                              'Punjabi',
                              Color(0xFF263B9D),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      Center(
                        child: OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(
                              color: Colors.white24,
                            ),
                            shape: const StadiumBorder(),
                          ),
                          child: const Text(
                            'Explore all categories',
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Uniquely yours
                      _sectionTitle('Uniquely yours'),

                      const SizedBox(height: 12),

                      _horizontalAlbums([
                        _Album(
                          'daylist',
                          'Your daily mix',
                          'https://picsum.photos/300?random=31',
                        ),
                        _Album(
                          'On Repeat',
                          'Songs you repeat',
                          'https://picsum.photos/300?random=32',
                        ),
                        _Album(
                          'Repeat Rewind',
                          'Your favourites',
                          'https://picsum.photos/300?random=33',
                        ),
                      ]),

                      const SizedBox(height: 28),

                      // New releases
                      _sectionTitle(
                        'Hand-picked new releases',
                      ),

                      const SizedBox(height: 12),

                      _horizontalAlbums([
                        _Album(
                          'From Tokyo with Love',
                          'New album',
                          'https://picsum.photos/300?random=41',
                        ),
                        _Album(
                          'Illusion',
                          'Latest release',
                          'https://picsum.photos/300?random=42',
                        ),
                        _Album(
                          'New Sounds',
                          'Fresh music',
                          'https://picsum.photos/300?random=43',
                        ),
                      ]),

                      const SizedBox(height: 28),

                      // Featured charts
                      _sectionTitle('Featured Charts'),

                      const SizedBox(height: 12),

                      _horizontalAlbums([
                        _Album(
                          'Top Songs Global',
                          'Popular worldwide',
                          'https://picsum.photos/300?random=51',
                        ),
                        _Album(
                          'Top Songs India',
                          'Trending in India',
                          'https://picsum.photos/300?random=52',
                        ),
                        _Album(
                          'Top 50',
                          'Most popular',
                          'https://picsum.photos/300?random=53',
                        ),
                      ]),

                      const SizedBox(height: 28),

                      // Daily mixes
                      _sectionTitle('Your Daily Mixes'),

                      const SizedBox(height: 12),

                      _horizontalAlbums([
                        _Album(
                          'Daily Mix 1',
                          'Your daily mix',
                          'https://picsum.photos/300?random=61',
                        ),
                        _Album(
                          'Daily Mix 2',
                          'Made for you',
                          'https://picsum.photos/300?random=62',
                        ),
                        _Album(
                          'Daily Mix 3',
                          'Your favourites',
                          'https://picsum.photos/300?random=63',
                        ),
                      ]),

                      const SizedBox(height: 28),

                      // Popular playlists
                      _sectionTitle(
                        'Popular EQUAL playlists',
                      ),

                      const SizedBox(height: 12),

                      _horizontalAlbums([
                        _Album(
                          'EQUAL India',
                          'Featured artists',
                          'https://picsum.photos/300?random=71',
                        ),
                        _Album(
                          'Women of Punjabi Pop',
                          'Popular playlist',
                          'https://picsum.photos/300?random=72',
                        ),
                        _Album(
                          'Created by Women',
                          'Discover music',
                          'https://picsum.photos/300?random=73',
                        ),
                      ]),

                      const SizedBox(height: 28),

                      // Artist mixes
                      _sectionTitle('Your Artist Mixes'),

                      const SizedBox(height: 12),

                      _horizontalAlbums([
                        _Album(
                          'Deepak Dev Mix',
                          'Artist mix',
                          'https://picsum.photos/300?random=81',
                        ),
                        _Album(
                          'Sha an Rahman Mix',
                          'Artist mix',
                          'https://picsum.photos/300?random=82',
                        ),
                        _Album(
                          'Vidyasagar Mix',
                          'Artist mix',
                          'https://picsum.photos/300?random=83',
                        ),
                      ]),

                      const SizedBox(height: 160),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Bottom mini player and navigation
          const Positioned(
            left: 6,
            right: 6,
            bottom: 0,
            child: _BottomPlayer(),
          ),
        ],
      ),
    );
  }

  static Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  static Widget _horizontalAlbums(List<_Album> albums) {
    return SizedBox(
      height: 174,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: albums.length,
        itemBuilder: (context, index) {
          final album = albums[index];

          return SizedBox(
            width: 145,
            child: Padding(
              padding: const EdgeInsets.only(right: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Image.network(
                      album.image,
                      height: 120,
                      width: 135,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 120,
                          width: 135,
                          color: Colors.grey.shade800,
                          child: const Icon(
                            Icons.music_note,
                            color: Colors.white,
                            size: 40,
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    album.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    album.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// Album model
class _Album {
  final String title;
  final String subtitle;
  final String image;

  const _Album(this.title, this.subtitle, this.image);
}

// Browse category card
class _CategoryCard extends StatelessWidget {
  final String title;
  final Color color;

  const _CategoryCard(this.title, this.color);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.all(10),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// Mini player and bottom navigation
class _BottomPlayer extends StatelessWidget {
  const _BottomPlayer();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        
        Container(
          color: const Color(0xFF121212),
          padding: const EdgeInsets.only(
            top: 9,
            bottom: 20,
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(Icons.home_filled, 'Home'),
              _NavItem(Icons.search, 'Search'),
              _NavItem(Icons.library_music, 'Your Library'),
              _NavItem(Icons.workspace_premium, 'Premium'),
              _NavItem(Icons.add_circle_outline, 'Create'),
            ],
          ),
        ),
      ],
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _NavItem(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: Colors.white70,
          size: 23,
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 9,
          ),
        ),
      ],
    );
  }
}

 
