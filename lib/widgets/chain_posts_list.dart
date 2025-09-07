import 'package:flutter/material.dart';
import '../models/chain_post.dart';
import '../widgets/chain_post_card.dart';
import '../widgets/chain_connector.dart';

class ChainPostsList extends StatefulWidget {
  const ChainPostsList({super.key});

  @override
  State<ChainPostsList> createState() => _ChainPostsListState();
}

class _ChainPostsListState extends State<ChainPostsList> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // Sample data for demonstration
  List<ChainPost> get samplePosts => [
    ChainPost(
      id: '1',
      title: 'The Future of AI',
      content:
          'Exploring the possibilities and challenges of artificial intelligence in our daily lives...',
      author: 'Sarah Chen',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      likes: 245,
      tags: ['AI', 'Technology', 'Future'],
      imageUrl: null,
    ),
    ChainPost(
      id: '2',
      title: 'Sustainable Living Tips',
      content:
          'Simple ways to reduce your carbon footprint and live more sustainably...',
      author: 'Mike Johnson',
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      likes: 189,
      tags: ['Environment', 'Lifestyle', 'Tips'],
      imageUrl: null,
    ),
    ChainPost(
      id: '3',
      title: 'Flutter Development',
      content:
          'Advanced techniques for building beautiful mobile applications with Flutter...',
      author: 'Alex Rivera',
      createdAt: DateTime.now().subtract(const Duration(hours: 8)),
      likes: 342,
      tags: ['Flutter', 'Mobile', 'Development'],
      imageUrl: null,
    ),
    ChainPost(
      id: '4',
      title: 'Digital Art Revolution',
      content:
          'How digital tools are transforming the art world and creating new opportunities...',
      author: 'Emma Wilson',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      likes: 156,
      tags: ['Art', 'Digital', 'Creative'],
      imageUrl: null,
    ),
    ChainPost(
      id: '5',
      title: 'Space Exploration',
      content:
          'Recent discoveries and future missions that will shape our understanding of the universe...',
      author: 'Dr. James Park',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      likes: 298,
      tags: ['Space', 'Science', 'Discovery'],
      imageUrl: null,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (ScrollNotification scrollInfo) {
        // No need to do anything here, just need the listener
        return true;
      },
      child: SizedBox(
        height: 320,
        child: ListView.builder(
          controller: _scrollController,
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          itemCount: samplePosts.length,
          itemBuilder: (context, index) {
            return Row(
              children: [
                ChainPostCard(
                  post: samplePosts[index],
                  isFirst: index == 0,
                  isLast: index == samplePosts.length - 1,
                ),
                if (index < samplePosts.length - 1)
                  ChainConnector(scrollController: _scrollController),
              ],
            );
          },
        ),
      ),
    );
  }
}
