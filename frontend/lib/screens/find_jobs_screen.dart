
import 'package:flutter/material.dart';
import '../app_state.dart';

class FindJobsScreen extends StatefulWidget {
  const FindJobsScreen({super.key});

  @override
  State<FindJobsScreen> createState() => _FindJobsScreenState();
}

class _FindJobsScreenState extends State<FindJobsScreen> {
  final state = AppState.instance;

  @override
  void initState() {
    super.initState();
    state.loadSkills();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Find Jobs',
                    style:
                        TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
                const SizedBox(height: 7),
                const Text('Let AI find the right opportunities for you.',
                    style: TextStyle(color: Colors.grey)),
                const SizedBox(height: 25),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Your Matching Criteria',
                          style: TextStyle(
                              fontSize: 19, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 20),
                      const Text('Selected Skills',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      if (state.selectedSkills.isEmpty)
                        const Text('No skills selected yet.',
                            style: TextStyle(color: Colors.grey))
                      else
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: state.selectedSkills
                              .map((skill) => Chip(
                                    label: Text(skill),
                                    backgroundColor: const Color(0xFFE7E5FF),
                                  ))
                              .toList(),
                        ),
                      const SizedBox(height: 22),
                      const Text('Experience',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 7),
                      Text('${state.yearsExperience} years'),
                      const SizedBox(height: 25),
                      if (state.error != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: Text(state.error!,
                              style: const TextStyle(color: Colors.red)),
                        ),
                      SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: FilledButton.icon(
                          onPressed: state.matching
                              ? null
                              : () async {
                                  await state.findMatches();
                                  if (!context.mounted) return;
                                  if (state.matches.isNotEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          '${state.matches.length} jobs found!',
                                        ),
                                      ),
                                    );
                                  }
                                },
                          icon: state.matching
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.auto_awesome),
                          label: Text(state.matching
                              ? 'Finding Jobs...'
                              : 'Find Matching Jobs'),
                        ),
                      ),
                      const SizedBox(height: 13),
                      const Text(
                        'Tip: Select more relevant skills to improve your matching results.',
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
