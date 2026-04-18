import 'package:flutter/material.dart';

void main() {
  runApp(const EnglishLessonsApp());
}

class Lesson {
  final String id;
  final String title;
  final String description;
  final String content;
  final String imageUrl;
  final String level;
  final String duration;

  Lesson({
    required this.id,
    required this.title,
    required this.description,
    required this.content,
    required this.imageUrl,
    required this.level,
    required this.duration,
  });
}

final List<Lesson> dummyLessons = [
  Lesson(
    id: '1',
    title: 'Greetings and Introductions',
    description: 'Learn how to greet people and introduce yourself professionally.',
    content: '### 1. Common Greetings\n- Hello / Hi\n- Good morning/afternoon/evening\n\n### 2. Introductions\n- My name is...\n- I am from...\n- Nice to meet you!',
    imageUrl: 'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=500&q=80',
    level: 'Beginner',
    duration: '15 mins',
  ),
  Lesson(
    id: '2',
    title: 'Daily Routine Verbs',
    description: 'Master the verbs used to describe your everyday activities.',
    content: '### Key Verbs\n- Wake up\n- Brush teeth\n- Have breakfast\n- Go to work/school\n\n### Example Sentences\n- I wake up at 6 AM every day.',
    imageUrl: 'https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?w=500&q=80',
    level: 'Elementary',
    duration: '20 mins',
  ),
  Lesson(
    id: '3',
    title: 'Mastering Present Simple',
    description: 'Understand the most fundamental tense in English grammar.',
    content: '### Usage\n- Habits and routines\n- General truths\n\n### Formula\n- S + V(s/es) + O\n\n### Examples\n- She drinks water.\n- The sun rises in the east.',
    imageUrl: 'https://images.unsplash.com/photo-1456513080510-7bf3a84b82f8?w=500&q=80',
    level: 'Intermediate',
    duration: '30 mins',
  ),
  Lesson(
    id: '4',
    title: 'At the Restaurant',
    description: 'Useful phrases for ordering food and dining out.',
    content: '### Ordering\n- I would like to order...\n- Can I have the menu, please?\n\n### Asking for the bill\n- Check, please!\n- Can we have the bill?',
    imageUrl: 'https://images.unsplash.com/photo-1517248135467-4c7edcad34c4?w=500&q=80',
    level: 'Beginner',
    duration: '10 mins',
  ),
  Lesson(
    id: '5',
    title: 'Travel and Directions',
    description: 'How to ask for and give directions while traveling.',
    content: '### Asking for Help\n- Excuse me, where is the station?\n- How do I get to the airport?\n\n### Giving Directions\n- Go straight ahead.\n- Turn left at the corner.\n- It\'s next to the bank.',
    imageUrl: 'https://images.unsplash.com/photo-1503220317375-aaad61436b1b?w=500&q=80',
    level: 'Intermediate',
    duration: '25 mins',
  ),
  Lesson(
    id: '6',
    title: 'Business Email Writing',
    description: 'Write professional emails for work and formal contexts.',
    content: '### Formal Openings\n- Dear Mr./Ms. [Name],\n- To whom it may concern,\n\n### Making a Request\n- I am writing to inquire about...\n- Could you please provide more details?\n\n### Closings\n- Sincerely,\n- Best regards,',
    imageUrl: 'https://images.unsplash.com/photo-1553877522-43269d4ea984?w=500&q=80',
    level: 'Advanced',
    duration: '40 mins',
  ),
];

class EnglishLessonsApp extends StatelessWidget {
  const EnglishLessonsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'English Master',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        textTheme: const TextTheme(
          headlineMedium: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo),
          titleLarge: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      home: const LessonListScreen(),
    );
  }
}

class LessonListScreen extends StatefulWidget {
  const LessonListScreen({super.key});

  @override
  State<LessonListScreen> createState() => _LessonListScreenState();
}

class _LessonListScreenState extends State<LessonListScreen> {
  List<Lesson> displayedLessons = List.from(dummyLessons);

  void _filterLessons(String query) {
    setState(() {
      displayedLessons = dummyLessons
          .where((l) => l.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar.large(
            title: const Text('English Lessons'),
            floating: true,
            pinned: true,
            actions: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.account_circle)),
            ],
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                onChanged: _filterLessons,
                decoration: InputDecoration(
                  hintText: 'Tìm kiếm bài học...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  filled: true,
                  fillColor: Colors.grey[100],
                ),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final lesson = displayedLessons[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Hero(
                    tag: 'lesson-${lesson.id}',
                    child: Material(
                      elevation: 2,
                      borderRadius: BorderRadius.circular(16),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(16),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => LessonDetailScreen(lesson: lesson),
                            ),
                          );
                        },
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                              child: Image.network(
                                lesson.imageUrl,
                                height: 150,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Container(
                                  height: 150,
                                  color: Colors.grey[300],
                                  child: const Icon(Icons.image, size: 50),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: Colors.indigo[50],
                                          borderRadius: BorderRadius.circular(8),
                                        ),
                                        child: Text(
                                          lesson.level,
                                          style: TextStyle(color: Colors.indigo[700], fontSize: 12, fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          const Icon(Icons.access_time, size: 16, color: Colors.grey),
                                          const SizedBox(width: 4),
                                          Text(lesson.duration, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    lesson.title,
                                    style: Theme.of(context).textTheme.titleLarge,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    lesson.description,
                                    style: TextStyle(color: Colors.grey[600]),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
              childCount: displayedLessons.length,
            ),
          ),
        ],
      ),
    );
  }
}

class LessonDetailScreen extends StatelessWidget {
  final Lesson lesson;

  const LessonDetailScreen({super.key, required this.lesson});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'lesson-${lesson.id}',
                child: Image.network(
                  lesson.imageUrl,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(color: Colors.indigo),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Chip(label: Text(lesson.level)),
                      const SizedBox(width: 10),
                      Chip(
                        avatar: const Icon(Icons.timer, size: 18),
                        label: Text(lesson.duration),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    lesson.title,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    lesson.description,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontStyle: FontStyle.italic),
                  ),
                  const SizedBox(height: 24),
                  const Divider(),
                  const SizedBox(height: 16),
                  const Text(
                    'Nội dung bài học',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    lesson.content,
                    style: const TextStyle(fontSize: 16, height: 1.6),
                  ),
                  const SizedBox(height: 100), // Space for FAB
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Bắt đầu bài học...')),
          );
        },
        label: const Text('Bắt đầu học ngay'),
        icon: const Icon(Icons.play_arrow),
      ),
    );
  }
}
