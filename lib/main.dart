import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        textTheme: GoogleFonts.interTextTheme(Theme.of(context).textTheme),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();

  // Scroll to a section by key (simple approach)
  final GlobalKey aboutKey = GlobalKey();
  final GlobalKey projectsKey = GlobalKey();
  final GlobalKey skillsKey = GlobalKey();
  final GlobalKey contactKey = GlobalKey();
  String selectedFilter = 'الكل';

  final List<Map<String, String>> projects = [
    {
      'title': 'ZaatariCamp App',
      'category': 'Java',
      'description':
          'Free Services App with Firebase backend; Users can find any announcements they are looking for.',
      'imgUrl':
          'https://i.ibb.co/MDVT9yvj/331511187-847492109681459-3937277576538818084-n.jpg',
      'url': 'https://github.com/Rauof/ZaatariNow',
    },
    {
      'title': 'Portfolio Website',
      'category': 'Flutter',
      'description':
          'Responsive portfolio built with Flutter Web and hosted on Firebase Hosting.',
      'imgUrl': 'https://picsum.photos/seed/p3/600/400',
      'url': 'https://github.com/Rauof/portfolio',
    },
  ];

  final List<String> filters = ['الكل', 'Flutter', 'Java'];

  List<Map<String, String>> get filteredProjects => selectedFilter == 'الكل'
      ? projects
      : projects.where((p) => p['category'] == selectedFilter).toList();

  Future<void> _scrollTo(GlobalKey key) async {
    // Delay for layout
    await Future.delayed(const Duration(milliseconds: 50));
    final context = key.currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Widget _buildTopBar(BuildContext ctx) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          onPressed: () => _scrollTo(aboutKey),
          child: const Text('About'),
        ),
        TextButton(
          onPressed: () => _scrollTo(projectsKey),
          child: const Text('Projects'),
        ),
        TextButton(
          onPressed: () => _scrollTo(skillsKey),
          child: const Text('Skills'),
        ),
        TextButton(
          onPressed: () => _scrollTo(contactKey),
          child: const Text('Contact'),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // قائمة المشاريع

    // الفلاتر المتاحة

    final isWide = MediaQuery.of(context).size.width > 800;
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Portfolio'),
        actions: isWide ? [_buildTopBar(context)] : null,
      ),
      drawer: isWide
          ? null
          : Drawer(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  DrawerHeader(
                    decoration: BoxDecoration(
                      color: Theme.of(context).primaryColor,
                    ),
                    child: const Center(
                      child: Text(
                        'Navigation',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                  ListTile(
                    title: const Text('About'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollTo(aboutKey);
                    },
                  ),
                  ListTile(
                    title: const Text('Projects'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollTo(projectsKey);
                    },
                  ),
                  ListTile(
                    title: const Text('Skills'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollTo(skillsKey);
                    },
                  ),
                  ListTile(
                    title: const Text('Contact'),
                    onTap: () {
                      Navigator.pop(context);
                      _scrollTo(contactKey);
                    },
                  ),
                ],
              ),
            ),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Hero / Intro
                  _IntroSection(onContactTap: () => _scrollTo(contactKey)),

                  const SizedBox(height: 40),

                  // About
                  _SectionContainer(
                    key: aboutKey,
                    title: 'About Me',
                    child: const AboutSection(),
                  ),

                  const SizedBox(height: 30),

                  // Projects
                  /*_SectionContainer(
                    key: projectsKey,
                    title: 'Projects',
                    child: const ProjectsSection(),
                  ),*/

                  // Projects
                  _SectionContainer(
                    key: projectsKey,
                    title: 'Projects',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // ✅ شريط الفلاتر
                        SizedBox(
                          height: 60,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: filters.length,
                            itemBuilder: (context, index) {
                              final filter = filters[index];
                              final isSelected = filter == selectedFilter;

                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8.0,
                                  vertical: 10,
                                ),
                                child: ChoiceChip(
                                  label: Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                      2,
                                      0,
                                      2,
                                      0,
                                    ),
                                    child: Text(filter),
                                  ),
                                  selected: isSelected,
                                  onSelected: (_) {
                                    setState(() {
                                      selectedFilter = filter;
                                    });
                                  },
                                  selectedColor: Colors.indigo,
                                  labelStyle: TextStyle(
                                    color: isSelected
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        const SizedBox(height: 20),

                        // ✅ شبكة المشاريع
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: const EdgeInsets.all(8),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount:
                                    MediaQuery.of(context).size.width > 800
                                    ? 3
                                    : 2,
                                crossAxisSpacing: 10,
                                mainAxisSpacing: 10,
                                childAspectRatio: 1.2,
                              ),
                          itemCount: filteredProjects.length,
                          itemBuilder: (context, index) {
                            final project = filteredProjects[index];
                            return Card(
                              elevation: 6,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: InkWell(
                                onTap: () => _openUrl(project['url']!),
                                borderRadius: BorderRadius.circular(12),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    // Image
                                    Expanded(
                                      child: ClipRRect(
                                        borderRadius:
                                            const BorderRadius.vertical(
                                              top: Radius.circular(12),
                                            ),
                                        child: Image.network(
                                          project['imgUrl']!,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(12.0),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            project['title']!,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium
                                                ?.copyWith(
                                                  fontWeight: FontWeight.bold,
                                                ),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            project['description']!,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                            /*return Card(
                              elevation: 4,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      project['title']!,
                                      textAlign: TextAlign.center,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      project['category']!,
                                      style: const TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );*/
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Skills
                  _SectionContainer(
                    key: skillsKey,
                    title: 'Skills',
                    child: const SkillsSection(),
                  ),

                  const SizedBox(height: 30),

                  // Contact
                  _SectionContainer(
                    key: contactKey,
                    title: 'Contact',
                    child: ContactSection(),
                  ),

                  const SizedBox(height: 40),

                  // Footer
                  Center(
                    child: Text(
                      '© ${DateTime.now().year} AbdulRauof. All rights reserved.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/* ---------- Reusable section container ---------- */
class _SectionContainer extends StatelessWidget {
  final String title;
  final Widget child;

  const _SectionContainer({
    super.key,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        child,
      ],
    );
  }
}

/* ---------- Intro / Hero ---------- */
class _IntroSection extends StatelessWidget {
  final VoidCallback onContactTap;
  const _IntroSection({required this.onContactTap});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 900;
    return Flex(
      direction: isWide ? Axis.horizontal : Axis.vertical,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          flex: isWide ? 6 : 0,
          child: Column(
            crossAxisAlignment: isWide
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.center,
            children: [
              Text(
                'Hello, I\'m',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 6),
              Text(
                'AbdulRauof Alkilani',
                style: Theme.of(
                  context,
                ).textTheme.displaySmall?.copyWith(color: Colors.indigo),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: isWide ? 520 : 320,
                child: Text(
                  'Renewable And Sustainable Energy Engineer'
                  '\n Technology lover. '
                  '\nI am able to design Sketchup projects. '
                  '\nI create Flutter & Android apps.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(width: 24, height: 24),

        // Image / Avatar
        Expanded(
          flex: isWide ? 4 : 1,
          child: Center(
            child: CircleAvatar(
              radius: 72,
              backgroundImage: NetworkImage(
                'https://i.ibb.co/pvftWw4B/Whats-App-Image-2025-01-08-at-15-33-09-dcb8cd62.jpg', // ضع رابط صورتك أو استخدم Asset
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/* ---------- About ---------- */
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Ambitious and persevering young man, I love exploring and learning new skills. I have the ability to manage time effectively and efficiently. I enjoy leading teams and am capable of guiding them to accomplish tasks with precision',
    );
  }
}

/* ---------- Skills ---------- */
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final skills = [
      'English language',
      'Microsoft Office',
      'Unity',
      'Time management',
      'Team management',
      'Flutter && Dart',
      'Firebase (Auth, Firestore, Storage, Database)',
      'REST APIs & JSON',
      'State Management (Provider / Riverpod)',
      'UI/UX & Responsive Design',
      'Git',
    ];

    return Wrap(
      spacing: 10,
      runSpacing: 8,
      children: skills.map((s) => Chip(label: Text(s))).toList(),
    );
  }
}

/* ---------- Contact ---------- */
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  final String email = 'abdulrauofalkilani@hotmail.com';
  final String phone = '+962799359826';
  Future<void> _callNumber() async {
    final Uri phoneUri = Uri(scheme: 'tel:', path: phone);
    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextButton(
          onPressed: () => _sendEmail(email),
          child: Text('Email: $email'),
        ),
        const SizedBox(height: 6),
        TextButton(onPressed: _callNumber, child: Text('Phone: $phone')),
        const SizedBox(height: 12),
        Row(
          children: [
            IconButton(
              onPressed: () => _openUrl('https://github.com/Rauof/'),
              icon: const FaIcon(FontAwesomeIcons.github),
              tooltip: 'GitHub',
            ),
            IconButton(
              onPressed: () =>
                  _openUrl('https://www.linkedin.com/in/rauof-kilani/'),
              icon: const FaIcon(FontAwesomeIcons.linkedin),
              tooltip: 'LinkedIn',
            ),
            IconButton(
              onPressed: () =>
                  _openUrl('https://www.youtube.com/@development.skills'),
              icon: const FaIcon(FontAwesomeIcons.youtube),
              tooltip: 'Youtube channel',
            ),
          ],
        ),
      ],
    );
  }
}

/* ---------- Helper functions ---------- */
Future<void> _openUrl(String url) async {
  final uri = Uri.parse(url);
  if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
    // Could not open URL
  }
}

Future<void> _sendEmail(String to, {String? subject, String? body}) async {
  final uri = Uri(
    scheme: 'mailto',
    path: to,
    query: _encodeQueryParameters({
      'subject': subject ?? '',
      'body': body ?? '',
    }),
  );
  if (!await launchUrl(uri)) {
    // cannot open email client
  }
}

String? _encodeQueryParameters(Map<String, String> params) {
  return params.entries
      .map(
        (e) => '${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value)}',
      )
      .join('&');
}
