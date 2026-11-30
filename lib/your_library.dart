import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class YourLibrary extends StatefulWidget {
  const YourLibrary({super.key});

  @override
  State<YourLibrary> createState() => _YourLibraryState();
}

class _YourLibraryState extends State<YourLibrary> {
  bool isGridView = false;

  final List<Map<String, dynamic>> items = [
    {
      'name': 'Anirudh Ravichander',
      'subtitle': 'Artist',
      'icon': Icons.person,
      'circle': true,
    },
    {
      'name': 'Sid Sriram',
      'subtitle': 'Artist',
      'icon': Icons.person,
      'circle': true,
    },
    {
      'name': 'Lady Gaga',
      'subtitle': 'Artist',
      'icon': Icons.person,
      'circle': true,
    },
    {
      'name': 'Bruno Mars',
      'subtitle': 'Artist',
      'icon': Icons.person,
      'circle': true,
    },
    {'name': 'Add artists', 'subtitle': '', 'icon': Icons.add, 'circle': true},
    {
      'name': 'Add podcasts',
      'subtitle': '',
      'icon': Icons.add,
      'circle': false,
    },
    {
      'name': 'Add events and venues',
      'subtitle': '',
      'icon': Icons.add,
      'circle': false,
    },
    {
      'name': 'Import your music',
      'subtitle': '',
      'icon': Icons.download_for_offline_outlined,
      'circle': false,
    },
    {
      'name': 'Recently played',
      'subtitle': 'Music',
      'icon': Icons.music_note,
      'circle': true,
    },
    {
      'name': 'Liked Songs',
      'subtitle': 'Playlist',
      'icon': Icons.favorite,
      'circle': false,
    },
    {
      'name': 'My Playlist',
      'subtitle': 'Playlist',
      'icon': Icons.queue_music,
      'circle': false,
    },
    {
      'name': 'Discover Weekly',
      'subtitle': 'Playlist',
      'icon': Icons.album,
      'circle': false,
    },
    {
      'name': 'Top Podcasts',
      'subtitle': 'Podcast',
      'icon': Icons.podcasts,
      'circle': false,
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        toolbarHeight: 110,
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.only(bottom: 50, left: 8, right: 8, top: 8),
          child: CircleAvatar(backgroundColor: Colors.deepOrange),
        ),
        title: Padding(
          padding: const EdgeInsets.only(bottom: 50, right: 8, top: 8),
          child: Text(
            "Your Library",
            style: GoogleFonts.montserrat(
              fontSize: 22,
              fontWeight: .bold,
              color: Colors.white,
            ),
          ),
        ),
        titleSpacing: 12,
        actions: [
          Padding(
            padding: const EdgeInsets.only(
              bottom: 50,
              left: 8,
              right: 8,
              top: 8,
            ),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.search, size: 34, color: Colors.white60),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              bottom: 50,
              left: 8,
              right: 8,
              top: 8,
            ),
            child: IconButton(
              onPressed: () {},
              icon: Icon(Icons.add, size: 34, color: Colors.white70),
            ),
          ),
          
        ],
        flexibleSpace: Padding(
          padding: const EdgeInsets.only(
            left: 8,
            right: 16,
            top: 65,
            bottom: 8,
          ),
          child: Row(
            children: [
              ElevatedButton(
                onPressed: () {},
                child: Text(
                  "Playlist",
                  style: GoogleFonts.montserrat(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: .w500,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff292929),
                ),
              ),
              SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {},
                child: Text(
                  "Artists",
                  style: GoogleFonts.montserrat(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: .w500,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff292929),
                ),
              ),
            ],
          ),
          
        ),
      ),
     
body: Column(
  children: [
    
    Padding(
      padding: const EdgeInsets.only(
        right: 16,
        top: 8,
        bottom: 8,
      ),
      child: Align(
        alignment: Alignment.centerRight,
        child: IconButton(
          onPressed: () {
            setState(() {
              isGridView = !isGridView;
            });
          },
          icon: Icon(
            isGridView ? Icons.view_list : Icons.grid_view_rounded,
            size: 27,
            color: Colors.white,
          ),
          tooltip: isGridView ? 'List view' : 'Grid view',
        ),
      ),
    ),

    // List/Grid content
    Expanded(
      child: isGridView ? buildGridView() : buildListView(),
    ),
  ],
),

    );
  }

  Widget buildListView() {
    return ListView.builder(
      
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];

        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Row(
            children: [
              Container(
                height: 76,
                width: 76,
                decoration: BoxDecoration(
                  color: const Color(0xFF292929),
                  shape: item['circle'] ? BoxShape.circle : BoxShape.rectangle,
                  borderRadius: item['circle']
                      ? null
                      : BorderRadius.circular(8),
                ),
                child: Icon(item['icon'], size: 38, color: Colors.white70),
              ),

              const SizedBox(width: 20),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['name'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    if (item['subtitle'].isNotEmpty) ...[
                      const SizedBox(height: 5),
                      Text(
                        item['subtitle'],
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // GRID VIEW
  Widget buildGridView() {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.85,
      ),
      itemBuilder: (context, index) {
        final item = items[index];

        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF202020),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Center(
                  child: Container(
                    width: 95,
                    height: 95,
                    decoration: BoxDecoration(
                      color: const Color(0xFF292929),
                      shape: item['circle']
                          ? BoxShape.circle
                          : BoxShape.rectangle,
                      borderRadius: item['circle']
                          ? null
                          : BorderRadius.circular(10),
                    ),
                    child: Icon(item['icon'], size: 45, color: Colors.white70),
                  ),
                ),
              ),

              const SizedBox(height: 8),

              Text(
                item['name'],
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),

              if (item['subtitle'].isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    item['subtitle'],
                    style: const TextStyle(color: Colors.white60, fontSize: 14),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
