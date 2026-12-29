import 'package:flutter/material.dart';
import 'story_fight_screen.dart';

class StoryTutorialScreen extends StatefulWidget {
  const StoryTutorialScreen({super.key});

  @override
  State<StoryTutorialScreen> createState() => _StoryTutorialScreenState();
}

class _StoryTutorialScreenState extends State<StoryTutorialScreen> {
  int _step = 0;

  final List<Map<String, String>> _steps = [
    {
      'icon': '🕹️',
      'title': 'جوی‌استیک',
      'text': 'برای حرکت دادن ممد، جوی‌استیک سمت چپ رو بکش و بچرخون.',
    },
    {
      'icon': '👊',
      'title': 'مشت',
      'text': 'دکمه‌ی مشت رو بزن تا یه مشت سریع به دشمن جلوییت بزنی.',
    },
    {
      'icon': '🦵',
      'title': 'لگد',
      'text': 'دکمه‌ی لگد رو بزن تا ضربه‌ی محکم‌تر و قوی‌تر بزنی.',
    },
    {
      'icon': '🦘',
      'title': 'پرش',
      'text': 'دکمه‌ی پرش رو بزن تا از زمین بلند بشی و از ضربه‌ها جا خالی بدی.',
    },
    {
      'icon': '💥',
      'title': 'حرکت ویژه (VIP)',
      'text': 'دکمه‌های VIP برای ضربه‌های سنگین‌تر هستن، ولی هر بار استفاده ازشون یک بلیت آبی کم می‌کنه.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final s = _steps[_step];
    final isLast = _step == _steps.length - 1;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/area_prison.png', fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.55)),

          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Text(
                        'آموزش (${_step + 1}/${_steps.length})',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.all(30),
                      margin: const EdgeInsets.symmetric(horizontal: 80),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.75),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color: Colors.white,
                          width: 3,
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            s['icon']!,
                            style: const TextStyle(fontSize: 80),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            s['title']!,
                            style: const TextStyle(
                              color: Colors.yellow,
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            s['text']!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (_step > 0)
                        _NavButton(
                          label: 'قبلی',
                          color: Colors.grey,
                          onTap: () => setState(() => _step--),
                        ),
                      const SizedBox(width: 20),
                      _NavButton(
                        label: isLast ? 'شروع نبرد' : 'بعدی',
                        color: const Color(0xFF2ecc71),
                        onTap: () {
                          if (isLast) {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (_) => const StoryFightScreen(),
                              ),
                            );
                          } else {
                            setState(() => _step++);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _NavButton({
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white, width: 3),
        ),
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}