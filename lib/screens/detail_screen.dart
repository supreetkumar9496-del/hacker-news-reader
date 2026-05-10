import 'package:flutter/material.dart';

import '../models/story_model.dart';
import '../services/apiservice.dart';

class DetailScreen extends StatelessWidget {
  final int storyId;

  DetailScreen({super.key, required this.storyId});

  final ApiService apiService = ApiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Story Details'),
      ),
      body: FutureBuilder<Story>(
        future: apiService.fetchStory(storyId),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            final story = snapshot.data!;

            return Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    story.title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text('Author: ${story.by}'),

                  const SizedBox(height: 10),

                  Text('Score: ${story.score}'),

                  const SizedBox(height: 20),

                  const Text(
                    'Comments',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Expanded(
                    child: ListView.builder(
                      itemCount:
                      story.kids?.length ?? 0,
                      itemBuilder: (context, index) {
                        final commentId =
                        story.kids![index];

                        return FutureBuilder<Story>(
                          future: apiService
                              .fetchStory(commentId),
                          builder:
                              (context, commentSnapshot) {
                            if (commentSnapshot.hasData) {
                              final comment =
                              commentSnapshot.data!;

                              return Card(
                                child: Padding(
                                  padding:
                                  const EdgeInsets.all(
                                      10),
                                  child: Text(
                                    comment.text ??
                                        'No comment',
                                  ),
                                ),
                              );
                            }

                            return const SizedBox();
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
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