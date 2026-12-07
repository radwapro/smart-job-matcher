
import 'package:flutter/material.dart';
import '../app_state.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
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
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 25,
                      backgroundColor: Color(0xFFE7E5FF),
                      child: Icon(Icons.person, color: Color(0xFF5145CD)),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Welcome back!',
                              style: TextStyle(color: Colors.grey)),
                          Text('Job Seeker',
                              style: TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                    const Icon(Icons.notifications_none, size: 27),
                  ],
                ),
                const SizedBox(height: 28),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF3730A3), Color(0xFF818CF8)],
                    ),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your next opportunity starts here.',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 23,
                              fontWeight: FontWeight.bold)),
                      SizedBox(height: 10),
                      Text('Discover jobs that match your skills and experience.',
                          style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                const Text('Your Overview',
                    style:
                        TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: _statCard(
                        Icons.psychology_outlined,
                        '${state.selectedSkills.length}',
                        'Selected Skills',
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _statCard(
                        Icons.work_outline,
                        '${state.matches.length}',
                        'Job Matches',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                const Text('Quick Actions',
                    style:
                        TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
                const SizedBox(height: 14),
                _actionCard(
                  context,
                  Icons.person_outline,
                  'Complete Your Profile',
                  'Add your skills and experience',
                  1,
                ),
                _actionCard(
                  context,
                  Icons.search,
                  'Find Matching Jobs',
                  'Discover opportunities for you',
                  2,
                ),
                _actionCard(
                  context,
                  Icons.work_outline,
                  'View Results',
                  'Check your recommended jobs',
                  3,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _statCard(IconData icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF5145CD), size: 28),
          const SizedBox(height: 12),
          Text(value,
              style:
                  const TextStyle(fontSize: 25, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _actionCard(BuildContext context, IconData icon, String title,
      String subtitle, int tab) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 11),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE7E5FF),
          child: Icon(icon, color: const Color(0xFF5145CD)),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.of(context).maybePop();
          // Main navigation is controlled by the bottom bar.
          // Use the bottom navigation to open this section.
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Open $title from the bottom navigation.')),
          );
        },
      ),
    );
  }
}
