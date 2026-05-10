import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/story_model.dart';

class ApiService {
  static const String baseUrl =
      'https://hacker-news.firebaseio.com/v0';

  // Fetch Top Story IDs
  Future<List<int>> fetchTopStories() async {
    final response = await http.get(
      Uri.parse('$baseUrl/topstories.json'),
    );

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.cast<int>();
    } else {
      throw Exception('Failed to load top stories');
    }
  }

  // Fetch Story Details
  Future<Story> fetchStory(int id) async {
    final response = await http.get(
      Uri.parse('$baseUrl/item/$id.json'),
    );

    if (response.statusCode == 200) {
      return Story.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load story');
    }
  }
}