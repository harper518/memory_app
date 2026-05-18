import 'package:flutter/material.dart';
import '../main.dart';
import 'story_screen.dart';

class CalendarScreen extends StatefulWidget {
  final AppShellState shell;
  const CalendarScreen({super.key, required this.shell});

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late DateTime _currentMonth;
  late Set<String> _eventDates;

  @override
  void initState() {
    super.initState();
    _currentMonth = DateTime(2023, 9);
    _eventDates = widget.shell.storyEvents
        .map((e) => '${e.date.year}-${e.date.month}-${e.date.day}')
        .toSet();
  }

  @override
  Widget build(BuildContext context) {
    final daysInMonth = DateTime(_currentMonth.year, _currentMonth.month + 1, 0).day;
    final firstWeekday = DateTime(_currentMonth.year, _currentMonth.month, 1).weekday % 7;

    return Scaffold(
      appBar: AppBar(
        title: const Text('回忆日历'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // 月份切换
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left),
                  onPressed: () => setState(() {
                    _currentMonth = DateTime(_currentMonth.year, _currentMonth.month - 1);
                  }),
                ),
                Text(
                  '${_currentMonth.year}年 ${_currentMonth.month}月',
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.chevron_right),
                  onPressed: () => setState(() {
                    _currentMonth = DateTime(_currentMonth.year, _currentMonth.month + 1);
                  }),
                ),
              ],
            ),
          ),

          // 星期标题
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _WeekLabel('日'), _WeekLabel('一'), _WeekLabel('二'),
                _WeekLabel('三'), _WeekLabel('四'), _WeekLabel('五'), _WeekLabel('六'),
              ],
            ),
          ),

          // 日期格子
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                crossAxisSpacing: 4,
                mainAxisSpacing: 4,
              ),
              itemCount: firstWeekday + daysInMonth,
              itemBuilder: (context, index) {
                if (index < firstWeekday) return const SizedBox();

                final day = index - firstWeekday + 1;
                final date = DateTime(_currentMonth.year, _currentMonth.month, day);
                final isEvent = _eventDates.contains('${date.year}-${date.month}-${date.day}');
                final events = widget.shell.storyEvents
                    .where((e) =>
                        e.date.year == date.year &&
                        e.date.month == date.month &&
                        e.date.day == date.day)
                    .toList();

                final isCompleted = events.isNotEmpty &&
                    widget.shell.completedEvents.contains(events.first.id);

                return GestureDetector(
                  onTap: isEvent
                      ? () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => StoryScreen(shell: widget.shell, event: events.first),
                            ),
                          );
                        }
                      : null,
                  child: Container(
                    decoration: BoxDecoration(
                      color: isEvent
                          ? (isCompleted ? const Color(0xFFE8F5E9) : const Color(0xFFFFE0E8))
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(12),
                      border: isEvent
                          ? Border.all(
                              color: isCompleted ? const Color(0xFF4CAF50) : const Color(0xFFE7547A),
                              width: 1.5)
                          : null,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          '$day',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: isEvent ? FontWeight.bold : FontWeight.normal,
                            color: isEvent
                                ? (isCompleted ? const Color(0xFF4CAF50) : const Color(0xFFE7547A))
                                : Colors.black87,
                          ),
                        ),
                        if (isEvent)
                          Text(
                            isCompleted ? '✅' : '📌',
                            style: const TextStyle(fontSize: 10),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _WeekLabel extends StatelessWidget {
  final String text;
  const _WeekLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 40,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey[500]),
      ),
    );
  }
}
