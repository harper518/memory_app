import 'package:flutter/material.dart';
import '../main.dart';
import '../data/story_data.dart';
import '../models/story_event.dart';

class StoryScreen extends StatefulWidget {
  final AppShellState shell;
  final StoryEvent event;
  const StoryScreen({super.key, required this.shell, required this.event});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> with SingleTickerProviderStateMixin {
  String _stage = 'intro'; // intro -> question -> result
  String? _choice;
  late AnimationController _ac;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _ac = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _fade = CurvedAnimation(parent: _ac, curve: Curves.easeIn);
    _ac.forward();
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  void _choose(String choice) {
    setState(() {
      _choice = choice;
      _stage = 'result';
    });
    final effects = choice == 'yes' ? widget.event.yesGrowthEffects : widget.event.noGrowthEffects;
    widget.shell.applyGrowth(effects);
    widget.shell.markEventCompleted(widget.event.id);
  }

  String _formatEffects(Map<String, int> effects) {
    return effects.entries.map((e) {
      final dim = widget.shell.growthDimensions.firstWhere((d) => d.id == e.key,
          orElse: () => widget.shell.growthDimensions.first);
      return '【${dim.name}+${e.value}】';
    }).join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final sceneData = scenes[widget.event.sceneId]!;
    final outcome = _choice == 'yes' ? widget.event.yesOutcome : widget.event.noOutcome;

    return Scaffold(
      backgroundColor: Color(sceneData['bgColor']),
      appBar: AppBar(
        title: Text(widget.event.title),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: FadeTransition(
        opacity: _fade,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 场景图标
                Text(
                  sceneData['icon'],
                  style: const TextStyle(fontSize: 80),
                ),
                const SizedBox(height: 16),
                Text(
                  sceneData['name'],
                  style: const TextStyle(fontSize: 20, color: Colors.black54),
                ),
                const SizedBox(height: 24),

                // 描述
                if (_stage == 'intro') ...[
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Text(
                            '${widget.event.date.month}月${widget.event.date.day}日',
                            style: const TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            widget.event.description,
                            style: const TextStyle(fontSize: 20, height: 1.6),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 24),
                          FilledButton(
                            onPressed: () => setState(() => _stage = 'question'),
                            child: const Text('继续'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],

                // 问题
                if (_stage == 'question') ...[
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const Text('💬', style: TextStyle(fontSize: 48)),
                          const SizedBox(height: 12),
                          Text(
                            widget.event.question,
                            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () => _choose('yes'),
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                                  child: const Text('是', style: TextStyle(fontSize: 20)),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: OutlinedButton(
                                  onPressed: () => _choose('no'),
                                  style: OutlinedButton.styleFrom(
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                                  child: const Text('否', style: TextStyle(fontSize: 20)),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],

                // 结果
                if (_stage == 'result') ...[
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Text(
                            _choice == 'yes' ? '✅' : '💭',
                            style: const TextStyle(fontSize: 48),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            outcome,
                            style: const TextStyle(fontSize: 17, height: 1.7),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _formatEffects(_choice == 'yes'
                                ? widget.event.yesGrowthEffects
                                : widget.event.noGrowthEffects),
                            style: TextStyle(
                              fontSize: 14,
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          FilledButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('回到场景'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
