
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/job.dart';

class ApiService {
  static const String baseUrl =
      'https://solid-capybara-wrx7vj56xj47396r6-8000.app.github.dev';

  static Future<List<String>> getSkills() async {
    final response = await http.get(
      Uri.parse('$baseUrl/skills'),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load skills');
    }

    final data = jsonDecode(response.body);
    return List<String>.from(data['skills']);
  }

  static Future<List<Job>> matchJobs({
    required List<String> skills,
    required int yearsExperience,
    int topK = 10,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/match'),
      headers: {
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'skills': skills,
        'years_experience': yearsExperience,
        'top_k': topK,
      }),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode != 200) {
      throw Exception(data['detail'] ?? 'Matching failed');
    }

    final List<dynamic> results = data['matches'];

    return results.map((item) => Job.fromJson(item)).toList();
  }
}
