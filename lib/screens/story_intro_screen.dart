import 'package:flutter/material.dart';
import 'story_tutorial_screen.dart';

class StoryIntroScreen extends StatefulWidget {
  const StoryIntroScreen({super.key});

  @override
  State<StoryIntroScreen> createState() => _StoryIntroScreenState();
}

class _StoryIntroScreenState extends State<StoryIntroScreen> {
  int _index = 0;

  final List<Map<String, String>> _dialogues = [
    {
      'speaker': 'ممد',
      'text': 'های اکبر وایسا',
    },
    {
      'speaker': 'اکبر',
      'text': 'چته سریع بنال',
    },
    {
      'speaker': 'ممد',
      'text': 'می‌دونستی خیلی نامردی',
    },
    {
      'speaker': 'اکبر',
      'text': 'خب که چی مشکلی داری',
    },
    {
      'speaker': 'ممد',
      'text': 'مشکلی که نیست ولی الان یه جوری می‌زنمت که تا عمر داری اسم ممد از یادت نره',
    },
    {
      'speaker': 'ممد',
      'text': 'جوری بشی که اسم منو شنیدی خودتو خیس کنی',
    },
    {
      'speaker': 'اکبر',
      'text': 'تو اصن قیافت به این چیزا نمی‌خوره برو برو ممد کلم',
    },
    {
      'speaker': 'ممد',
      'text': 'مردشی بیا وسط حیاط تا یه حالی ازت بگیرم',
    },
    {
      'speaker': 'اکبر',
      'text': 'ههههههه بیا وسط ببینم چیکاره‌ای',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final d = _dialogues[_index];
    final isMamad = d['speaker'] == 'ممد';

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/area_prison.png', fit: BoxFit.cover),
          Container(color: Colors.black.withOpacity(0.35)),

          // کادر دیالوگ پایین صفحه
          Positioned(
            left: 20,
            right: 20,
            bottom: 20,
            child: GestureDetector(
              onTap: () {
                if (_index < _dialogues.length - 1) {
                  setState(() => _index++);
                } else {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const StoryTutorialScreen(),
                    ),
                  );
                }
              },
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.85),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isMamad
                        ? const Color(0xFF2ecc71)
                        : const Color(0xFFe74c3c),
                    width: 3,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      d['speaker']!,
                      style: TextStyle(
                        color: isMamad
                            ? const Color(0xFF2ecc71)
                            : const Color(0xFFe74c3c),
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      d['text']!,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        _index < _dialogues.length - 1
                            ? 'ادامه ▶'
                            : 'برو به آموزش ▶',
                        style: const TextStyle(
                          color: Colors.white54,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}