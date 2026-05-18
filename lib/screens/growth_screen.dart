import 'package:flutter/material.dart';
import '../main.dart';

class GrowthScreen extends StatelessWidget {
  final AppShellState shell;
  const GrowthScreen({super.key, required this.shell});

  @override
  Widget build(BuildContext context) {
    final dims = shell.growthDimensions;

    return Scaffold(
      appBar: AppBar(
        title: const Text('成长值'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // 总成长值卡片
          Card(
            color: const Color(0xFFFFF0F5),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Text('🌱', style: TextStyle(fontSize: 48)),
                  const SizedBox(height: 8),
                  Text(
                    '总成长值: ${dims.fold<int>(0, (sum, d) => sum + d.value)}',
                    style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '共 ${dims.length} 个维度',
                    style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // 各维度
          ...dims.map((dim) => _GrowthBar(dim: dim)),
        ],
      ),
    );
  }
}

class _GrowthBar extends StatelessWidget {
  final dynamic dim;
  const _GrowthBar({required this.dim});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(dim.icon, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 8),
                Text(
                  dim.name,
                  style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  '${dim.value}/${dim.maxValue}',
                  style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: dim.percentage,
                minHeight: 10,
                backgroundColor: Colors.grey[200],
                valueColor: AlwaysStoppedAnimation(
                  Color.lerp(const Color(0xFFFFB3C6), const Color(0xFFE7547A), dim.percentage)!,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(dim.description, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
          ],
        ),
      ),
    );
  }
}
