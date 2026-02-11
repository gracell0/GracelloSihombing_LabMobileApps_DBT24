import 'package:flutter/material.dart';

class FeedWidget extends StatelessWidget {
  const FeedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar posts dengan URL gambar
    final List<Map<String, String>> posts = [
      {
        'username': 'john_doe',
        'location': 'New York, USA',
        'profileUrl':
            'https://png.pngtree.com/png-vector/20240827/ourlarge/pngtree-stir-fry-nasi-goreng-ayam-png-image_13629477.png',
        'imageUrl': 'https://picsum.photos/400/400?random=1',
        'likes': '1,234',
        'caption': 'Beautiful day in the city! 🌆',
        'comments': '45',
        'time': '2 hours ago',
      },
      {
        'username': 'jane_smith',
        'location': 'Paris, France',
        'profileUrl':
            'https://png.pngtree.com/png-vector/20240827/ourlarge/pngtree-stir-fry-nasi-goreng-ayam-png-image_13629477.png',
        'imageUrl': 'https://picsum.photos/400/400?random=2',
        'likes': '2,567',
        'caption': 'Amazing sunset at the Eiffel Tower 🗼✨',
        'comments': '89',
        'time': '5 hours ago',
      },
      {
        'username': 'travel_lover',
        'location': 'Bali, Indonesia',
        'profileUrl':
            'https://png.pngtree.com/png-vector/20240827/ourlarge/pngtree-stir-fry-nasi-goreng-ayam-png-image_13629477.png',
        'imageUrl': 'https://picsum.photos/400/400?random=3',
        'likes': '3,891',
        'caption': 'Paradise found! 🏝️ #bali #travel',
        'comments': '120',
        'time': '1 day ago',
      },
      {
        'username': 'foodie_life',
        'location': 'Tokyo, Japan',
        'profileUrl':
            'https://png.pngtree.com/png-vector/20240827/ourlarge/pngtree-stir-fry-nasi-goreng-ayam-png-image_13629477.png',
        'imageUrl': 'https://picsum.photos/400/400?random=4',
        'likes': '4,123',
        'caption': 'Best ramen in Tokyo! 🍜',
        'comments': '67',
        'time': '2 days ago',
      },
      {
        'username': 'nature_pics',
        'location': 'Swiss Alps',
        'profileUrl':
            'https://png.pngtree.com/png-vector/20240827/ourlarge/pngtree-stir-fry-nasi-goreng-ayam-png-image_13629477.png',
        'imageUrl': 'https://picsum.photos/400/400?random=5',
        'likes': '5,678',
        'caption': 'Mountain views never get old ⛰️',
        'comments': '134',
        'time': '3 days ago',
      },
    ];

    return SingleChildScrollView(
      child: Column(
        children: [
          // Stories Section
          SizedBox(
            height: 110,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              // Kita gunakan jumlah data dari list posts
              itemCount: posts.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Column(
                    children: [
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFFFD1D1D),
                              Color(0xFFE1306C),
                              Color(0xFFC13584),
                              Color(0xFF833AB4),
                            ],
                          ),
                        ),
                        padding: const EdgeInsets.all(3),
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.black, width: 3),
                            image: DecorationImage(
                              // SEKARANG: Mengambil URL dari list posts sesuai index
                              image: NetworkImage(posts[index]['profileUrl']!),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      SizedBox(
                        width: 70,
                        child: Text(
                          // Menampilkan username dari list posts
                          index == 0 ? 'Your story' : posts[index]['username']!,
                          style: const TextStyle(fontSize: 12),
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1, color: Color(0xFF262626)),

          // Posts Feed
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: posts.length,
            itemBuilder: (context, index) {
              return _buildPostItem(context, posts[index]);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPostItem(BuildContext context, Map<String, String> post) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Post Header
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Profile Picture dengan URL
              CircleAvatar(
                radius: 16,
                backgroundImage: NetworkImage(post['profileUrl']!),
                backgroundColor: Colors.grey[800],
                onBackgroundImageError: (error, stackTrace) {},
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post['username']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      post['location']!,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.more_vert),
            ],
          ),
        ),

        // Post Image dengan URL
        Container(
          height: 400,
          width: double.infinity,
          color: Colors.grey[900],
          child: Image.network(
            post['imageUrl']!,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Center(
                child: CircularProgressIndicator(
                  value: loadingProgress.expectedTotalBytes != null
                      ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                      : null,
                  color: Colors.white,
                ),
              );
            },
            errorBuilder: (context, error, stackTrace) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.image, size: 80, color: Colors.grey[700]),
                    const SizedBox(height: 8),
                    Text(
                      'Post Image',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        // Post Actions
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(Icons.favorite_border),
                onPressed: () {},
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(width: 16),
              IconButton(
                icon: const Icon(Icons.chat_bubble_outline),
                onPressed: () {},
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(width: 16),
              IconButton(
                icon: const Icon(Icons.send),
                onPressed: () {},
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.bookmark_border),
                onPressed: () {},
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
        ),

        // Likes and Caption
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${post['likes']} likes',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${post['username']} ',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Expanded(child: Text(post['caption']!)),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'View all ${post['comments']} comments',
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 4),
              Text(
                post['time']!,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
