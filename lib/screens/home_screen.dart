import 'package:flutter/material.dart';
import '../main.dart';
import '../data/story_data.dart';
import 'story_screen.dart';

class HomeScreen extends StatelessWidget {
  final AppShellState shell;
  const HomeScreen({super.key, required this.shell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('我们的回忆'),
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.person), onPressed: () {}),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.2,
          ),
          itemCount: scenes.length,
          itemBuilder: (context, index) {
            final entry = scenes.entries.elementAt(index);
            final id = entry.key;
            final data = entry.value;
            // 找该场景对应的剧情
            final relatedEvents = shell.storyEvents.where((e) => e.sceneId == id).toList();
            final completed = relatedEvents.where((e) => shell.completedEvents.contains(e.id)).length;
            final total = relatedEvents.length;

            // 找一个未完成的剧情优先展示
            final nextEvent = relatedEvents.where((e) => !shell.completedEvents.contains(e.id)).isEmpty
                ? relatedEvents.first
                : relatedEvents.firstWhere((e) => !shell.completedEvents.contains(e.id));

            return GestureDetector(
              onTap: () {
                if (relatedEvents.isNotEmpty) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StoryScreen(shell: shell, event: nextEvent),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${data['name']}暂时还没有回忆～')),
                  );
                }
              },
              child: Card(
                color: Color(data['bgColor']),
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(data['icon'], style: const TextStyle(fontSize: 40)),
                          const SizedBox(height: 8),
                          Text(
                            data['name'],
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            total > 0 ? '$completed/$total 已完成' : '敬请期待',
                            style: TextStyle(
                              fontSize: 12,
                              color: total > 0 && completed == total
                                  ? const Color(0xFF4CAF50)
                                  : Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    // 全部完成打勾
                    if (total > 0 && completed == total)
                      const Positioned(
                        top: 8,
                        right: 8,
                        child: Icon(Icons.check_circle, color: Color(0xFF4CAF50), size: 22),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
