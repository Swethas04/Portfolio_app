import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../gen/assets.gen.dart';
import '../widgets/project_card.dart';
import '../widgets/skill_chip.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _open(String url) async {
    await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// HERO SECTION
            Container(
              padding: const EdgeInsets.symmetric(vertical: 60),
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepPurple, Colors.pinkAccent],
                ),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 55,
                    backgroundImage: Assets.images.profile.provider(),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Julia Ellison',
                    style: TextStyle(
                      fontSize: 26,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Flutter • AI • Creative Developer',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// ABOUT
            _sectionTitle(context, 'About Me'),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                'I build emotionally intelligent, beautifully designed Flutter apps '
                'that combine AI, creativity, and clean UX. Passionate about learning, '
                'design systems, and meaningful tech.',
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 30),

            /// SKILLS
            _sectionTitle(context, 'Skills'),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 10,
              runSpacing: 10,
              children: const [
                SkillChip(label: 'Flutter'),
                SkillChip(label: 'Dart'),
                SkillChip(label: 'AI Integration'),
                SkillChip(label: 'UI/UX'),
                SkillChip(label: 'Firebase'),
              ],
            ),

            const SizedBox(height: 30),

            /// PROJECTS
            _sectionTitle(context, 'Projects'),
            ProjectCard(
              title: 'Currency Converter App',
              description: 'The main challenge is to power the entire application with an auto-generated API client.',
              image: Assets.images.project1,
            ),
            ProjectCard(
              title: 'Movie Explorer ',
              description: 'The primary focus of this project is to correctly model the complex API response using freezed',
              image: Assets.images.project2,
            ),
            ProjectCard(
              title: 'Chat App',
              description: 'Supabase authentication & user profiles, real-time messaging with Postgres changes',
              image: Assets.images.project3,
            ),

            const SizedBox(height: 30),

            /// CONNECT
            _sectionTitle(context, 'Connect'),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  icon: Assets.icons.github.svg(width: 30),
                  onPressed: () => _open('https://github.com/Swethas04'),
                ),
                const SizedBox(width: 20),
                IconButton(
                  icon: Assets.icons.linkedin.svg(width: 30),
                  onPressed:
                      () => _open('https://www.linkedin.com/in/'),
                ),
              ],
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(title, style: Theme.of(context).textTheme.headlineMedium),
    );
  }
}
