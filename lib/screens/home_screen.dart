import 'package:flutter/material.dart';

import '../models/story_model.dart';
import '../services/apiservice.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hacker News'),
      ),
      body: FutureBuilder<List<int>>(
        future: apiService.fetchTopStories(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final ids = snapshot.data!.take(20).toList();

            return ListView.builder(
              itemCount: ids.length,
              itemBuilder: (context, index) {
                return FutureBuilder<Story>(
                  future: apiService.fetchStory(ids[index]),
                  builder: (context, storySnapshot) {
                    if (storySnapshot.hasData) {
                      final story = storySnapshot.data!;

                      return ListTile(
                        title: Text(story.title),
                        subtitle: Text(
                          'By ${story.by} • ${story.score} points',
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  DetailScreen(storyId: story.id),
                            ),
                          );
                        },
                      );
                    }

                    return const ListTile(
                      title: Text('Loading...'),
                    );
                  },
                );
              },
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(snapshot.error.toString()),
            );
          }

          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}