import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/calendar_screen.dart';
import 'screens/growth_screen.dart';
import 'models/growth_value.dart';
import 'data/story_data.dart';
import 'models/story_event.dart';
import 'services/storage_service.dart';

void main() {
  runApp(const MemoryApp());
}

class MemoryApp extends StatelessWidget {
  const MemoryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '我们的回忆',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFFE7547A),
        useMaterial3: true,
        fontFamily: 'PingFang SC',
      ),
      home: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => AppShellState();
}

class AppShellState extends State<AppShell> {
  int _currentTab = 0;
  List<GrowthDimension> growthDimensions = List.from(initialGrowthDimensions);
  List<StoryEvent> storyEvents = List.from(sampleStoryEvents);
  Set<String> completedEvents = {};
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    // 加载成长值
    final saved = await StorageService.loadGrowth(initialGrowthDimensions);
    // 加载已完成的剧情
    final completed = await StorageService.loadCompletedEvents();

    setState(() {
      if (saved != null) growthDimensions = saved;
      completedEvents = completed;
      _loaded = true;
    });
  }

  void applyGrowth(Map<String, int> effects) {
    setState(() {
      for (final entry in effects.entries) {
        final idx = growthDimensions.indexWhere((d) => d.id == entry.key);
        if (idx >= 0) {
          growthDimensions[idx] = growthDimensions[idx].copyWith(
            value: (growthDimensions[idx].value + entry.value).clamp(0, 100),
          );
        }
      }
    });
    // 自动保存
    StorageService.saveGrowth(growthDimensions);
  }

  void markEventCompleted(String eventId) {
    setState(() {
      completedEvents.add(eventId);
    });
    StorageService.markEventCompleted(eventId);
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      body: IndexedStack(
        index: _currentTab,
        children: [
          HomeScreen(shell: this),
          CalendarScreen(shell: this),
          GrowthScreen(shell: this),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentTab,
        onDestinationSelected: (i) => setState(() => _currentTab = i),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: '场景'),
          NavigationDestination(icon: Icon(Icons.calendar_month_rounded), label: '日历'),
          NavigationDestination(icon: Icon(Icons.auto_graph_rounded), label: '成长'),
        ],
      ),
    );
  }
}
