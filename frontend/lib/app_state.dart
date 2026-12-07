
import 'package:flutter/foundation.dart';
import 'models/job.dart';
import 'services/api_service.dart';

class AppState extends ChangeNotifier {
  static final AppState instance = AppState._();

  AppState._();

  List<String> availableSkills = [];
  final Set<String> selectedSkills = {};

  int yearsExperience = 0;

  List<Job> matches = [];

  bool loadingSkills = false;
  bool matching = false;

  String? error;

  Future<void> loadSkills() async {
    if (availableSkills.isNotEmpty || loadingSkills) return;

    loadingSkills = true;
    error = null;
    notifyListeners();

    try {
      availableSkills = await ApiService.getSkills();
    } catch (e) {
      error = 'Could not load skills. Check the API connection.';
    } finally {
      loadingSkills = false;
      notifyListeners();
    }
  }

  void toggleSkill(String skill) {
    if (selectedSkills.contains(skill)) {
      selectedSkills.remove(skill);
    } else {
      selectedSkills.add(skill);
    }

    matches = [];
    error = null;
    notifyListeners();
  }

  void updateExperience(int value) {
    yearsExperience = value;
    matches = [];
    error = null;
    notifyListeners();
  }

  void resetProfile() {
    selectedSkills.clear();
    yearsExperience = 0;
    matches = [];
    error = null;

    notifyListeners();
  }

  Future<void> findMatches() async {
    if (selectedSkills.isEmpty) {
      error = 'Please select at least one skill.';
      notifyListeners();
      return;
    }

    matching = true;
    error = null;
    matches = [];
    notifyListeners();

    try {
      matches = await ApiService.matchJobs(
        skills: selectedSkills.toList(),
        yearsExperience: yearsExperience,
        topK: 10,
      );
    } catch (e) {
      error = 'Matching failed. Please check your connection.';
    } finally {
      matching = false;
      notifyListeners();
    }
  }
}
