import 'package:flutter/material.dart';
import 'mode_screen.dart';
import 'story_intro_screen.dart';

class StoryResultScreen extends StatelessWidget {
  final bool win;
  const StoryResultScreen({super.key, required this.win});

  @override
  Widget build(BuildContext context) {
    final text = win
        ? 'اکبر تو کوچیک‌تر از این حرف‌هایی'
        : 'گفتم که تو قیافت به این کارها نمی‌خوره ههههههه';
    final color = win ? const Color(0xFF2ecc71) : const Color(0xFFe74c3c);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/area_prison.png', fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.6)),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  win ? 'بردی!' : 'باختی!',
                  style: TextStyle(
                    color: color,
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    shadows: const [
                      Shadow(
                        color: Colors.black,
                        offset: Offset(3, 3),
                        blurRadius: 6,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'ممد: $text',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 40),
                if (win)
                  _ResultButton(
                    label: 'ادامه‌ی داستان',
                    color: const Color(0xFF2ecc71),
                    onTap: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => const ModeScreen(),
                        ),
                      );
                    },
                  )
                else
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _ResultButton(
                        label: 'تلاش دوباره',
                        color: const Color(0xFFe74c3c),
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (_) => const StoryIntroScreen(),
                            ),
                          );
                        },
                      ),
                      const SizedBox(width: 20),
                      _ResultButton(
                        label: 'منو',
                        color: Colors.grey,
                        onTap: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (_) => const ModeScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultButton extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _ResultButton({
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