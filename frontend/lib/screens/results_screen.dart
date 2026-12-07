
import 'package:flutter/material.dart';
import '../app_state.dart';
import 'job_details_screen.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;

    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        final jobs = [...state.matches]
          ..sort((a, b) => b.score.compareTo(a.score));

        return SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Matching Results',
                    style:
                        TextStyle(fontSize: 27, fontWeight: FontWeight.bold)),
                const SizedBox(height: 7),
                Text('${jobs.length} recommended opportunities',
                    style: const TextStyle(color: Colors.grey)),
                const SizedBox(height: 23),
                if (state.matching)
                  const Center(child: CircularProgressIndicator())
                else if (state.error != null)
                  _message(Icons.error_outline, state.error!)
                else if (jobs.isEmpty)
                  _message(
                    Icons.work_outline,
                    'No results yet. Select your skills and find matching jobs.',
                  )
                else
                  ...jobs.map((job) {
                    final percentage = job.score * 100;

                    return Card(
                      color: Colors.white,
                      elevation: 0,
                      margin: const EdgeInsets.only(bottom: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: const BorderSide(color: Color(0xFFE9EAF2)),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => JobDetailsScreen(job: job),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(19),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(job.title,
                                        style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold)),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 11, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFDCFCE7),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Text(
                                      '${percentage.toStringAsFixed(1)}%',
                                      style: const TextStyle(
                                          color: Color(0xFF15803D),
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 9),
                              Text('${job.company} • ${job.city}',
                                  style: const TextStyle(color: Colors.grey)),
                              const SizedBox(height: 17),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: LinearProgressIndicator(
                                  value: job.score.clamp(0.0, 1.0).toDouble(),
                                  minHeight: 7,
                                  backgroundColor: const Color(0xFFEDEDF5),
                                  color: const Color(0xFF5145CD),
                                ),
                              ),
                              const SizedBox(height: 15),
                              Text(
                                '${job.matchedSkills.length} matched skills  •  ${job.missingSkills.length} missing skills',
                                style: const TextStyle(fontSize: 13),
                              ),
                              const SizedBox(height: 12),
                              const Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text('View Details',
                                      style: TextStyle(
                                          color: Color(0xFF5145CD),
                                          fontWeight: FontWeight.bold)),
                                  SizedBox(width: 5),
                                  Icon(Icons.arrow_forward,
                                      color: Color(0xFF5145CD), size: 17),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _message(IconData icon, String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(icon, size: 42, color: Colors.grey),
          const SizedBox(height: 13),
          Text(message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
