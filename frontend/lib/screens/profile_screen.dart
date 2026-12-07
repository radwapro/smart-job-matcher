
import 'package:flutter/material.dart';
import '../app_state.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final state = AppState.instance;
  late final TextEditingController experienceController;

  @override
  void initState() {
    super.initState();

    experienceController = TextEditingController(
      text: state.yearsExperience.toString(),
    );

    state.loadSkills();
  }

  @override
  void dispose() {
    experienceController.dispose();
    super.dispose();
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
                const Text(
                  'My Profile',
                  style: TextStyle(
                    fontSize: 27,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  'Manage your professional information.',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 25),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.person,
                            color: Color(0xFF5145CD),
                          ),
                          SizedBox(width: 9),
                          Text(
                            'Professional Profile',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 23),
                      const Text(
                        'Years of Experience',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      TextField(
                        controller: experienceController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: 'Enter years of experience',
                          suffixText: 'Years',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onChanged: (value) {
                          final years = int.tryParse(value);

                          if (years != null &&
                              years >= 0 &&
                              years <= 50) {
                            state.updateExperience(years);
                          }
                        },
                      ),
                      const SizedBox(height: 25),
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Your Skills',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                          Text(
                            '${state.selectedSkills.length} selected',
                            style: const TextStyle(
                              color: Color(0xFF5145CD),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (state.loadingSkills)
                        const Center(
                          child: CircularProgressIndicator(),
                        )
                      else if (state.availableSkills.isEmpty)
                        Text(state.error ?? 'No skills available.')
                      else
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: state.availableSkills.map((skill) {
                            final selected =
                                state.selectedSkills.contains(skill);

                            return FilterChip(
                              label: Text(skill),
                              selected: selected,
                              onSelected: (_) {
                                state.toggleSkill(skill);
                              },
                              selectedColor:
                                  const Color(0xFFE7E5FF),
                              checkmarkColor:
                                  const Color(0xFF5145CD),
                            );
                          }).toList(),
                        ),
                      const SizedBox(height: 22),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () {
                            state.resetProfile();
                            experienceController.text = '0';
                          },
                          icon: const Icon(Icons.refresh),
                          label: const Text('Reset Profile'),
                        ),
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
