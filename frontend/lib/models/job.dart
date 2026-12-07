
class Job {
  final int id;
  final String title;
  final String company;
  final String city;
  final double score;
  final List<String> matchedSkills;
  final List<String> missingSkills;

  Job({
    required this.id,
    required this.title,
    required this.company,
    required this.city,
    required this.score,
    required this.matchedSkills,
    required this.missingSkills,
  });

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      id: json['job_id'] as int,
      title: json['title'] ?? '',
      company: json['company'] ?? '',
      city: json['city'] ?? '',
      score: (json['score'] as num).toDouble(),
      matchedSkills:
          List<String>.from(json['matched_skills'] ?? []),
      missingSkills:
          List<String>.from(json['missing_skills'] ?? []),
    );
  }
}
