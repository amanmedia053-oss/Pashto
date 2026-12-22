import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const AzkarApp());
}

class AzkarApp extends StatelessWidget {
  const AzkarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'د اذکارو ایپ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0E7A5F),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: const HomePage(),
    );
  }
}

/// یو ذکر: عربي متن، پښتو مانا او شمېر.
class Dhikr {
  const Dhikr({
    required this.arabic,
    required this.pashto,
    required this.count,
  });

  final String arabic;
  final String pashto;
  final int count;
}

/// د اذکارو یوه ډله، لکه سهار یا ماښام.
class DhikrCategory {
  const DhikrCategory({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.adhkar,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final List<Dhikr> adhkar;
}

const List<DhikrCategory> categories = [
  DhikrCategory(
    title: 'سهار اذکار',
    subtitle: 'د سهار له لمانځه وروسته یې ووایه',
    icon: Icons.wb_sunny,
    adhkar: [
      Dhikr(
        arabic:
            'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ',
        pashto:
            'موږ سهار کړ او ټول واک د الله دی، ټولې ستاینې د الله دي، له الله پرته بل معبود نشته، یو دی، شریک نه لري.',
        count: 1,
      ),
      Dhikr(
        arabic:
            'اللَّهُمَّ بِكَ أَصْبَحْنَا، وَبِكَ أَمْسَيْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ، وَإِلَيْكَ النُّشُورُ',
        pashto:
            'اې الله! ستا په مرسته مو سهار کړ، ستا په مرسته ماښام کوو، ستا په مرسته ژوندي یو، ستا په مرسته مرو، او بېرته راژوندي کېدل ستا لور ته دي.',
        count: 1,
      ),
      Dhikr(
        arabic: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
        pashto: 'الله پاک دی او ستاینه یې کوم.',
        count: 100,
      ),
      Dhikr(
        arabic:
            'لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ، وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ',
        pashto:
            'له الله پرته بل معبود نشته، یو دی، شریک نه لري، واک او ستاینه د هغه ده، او هغه پر هر څه قادر دی.',
        count: 10,
      ),
      Dhikr(
        arabic:
            'رَضِيتُ بِاللَّهِ رَبًّا، وَبِالْإِسْلَامِ دِينًا، وَبِمُحَمَّدٍ ﷺ نَبِيًّا',
        pashto:
            'زه په الله د رب په توګه، په اسلام د دین په توګه او په محمد ﷺ د پیغمبر په توګه راضي یم.',
        count: 3,
      ),
      Dhikr(
        arabic:
            'بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ، وَهُوَ السَّمِيعُ الْعَلِيمُ',
        pashto:
            'د هغه الله په نوم چې له نوم سره یې په ځمکه او اسمان کې هېڅ شی زیان نه رسوي، او هغه اورېدونکی، پوه دی.',
        count: 3,
      ),
      Dhikr(
        arabic:
            'حَسْبِيَ اللَّهُ لَا إِلَهَ إِلَّا هُوَ، عَلَيْهِ تَوَكَّلْتُ، وَهُوَ رَبُّ الْعَرْشِ الْعَظِيمِ',
        pashto:
            'الله ماته بس دی، له هغه پرته بل معبود نشته، پر هغه مې توکل کړی، او هغه د لوی عرش رب دی.',
        count: 7,
      ),
    ],
  ),
  DhikrCategory(
    title: 'ماښام اذکار',
    subtitle: 'د ماښام له لمانځه وروسته یې ووایه',
    icon: Icons.dark_mode,
    adhkar: [
      Dhikr(
        arabic:
            'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ',
        pashto:
            'موږ ماښام کړ او ټول واک د الله دی، ټولې ستاینې د الله دي، له الله پرته بل معبود نشته، یو دی، شریک نه لري.',
        count: 1,
      ),
      Dhikr(
        arabic:
            'اللَّهُمَّ بِكَ أَمْسَيْنَا، وَبِكَ أَصْبَحْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ، وَإِلَيْكَ الْمَصِيرُ',
        pashto:
            'اې الله! ستا په مرسته مو ماښام کړ، ستا په مرسته سهار کوو، ستا په مرسته ژوندي یو، ستا په مرسته مرو، او بېرته تګ ستا لور ته دی.',
        count: 1,
      ),
      Dhikr(
        arabic: 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
        pashto: 'الله پاک دی او ستاینه یې کوم.',
        count: 100,
      ),
      Dhikr(
        arabic:
            'لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ، وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ',
        pashto:
            'له الله پرته بل معبود نشته، یو دی، شریک نه لري، واک او ستاینه د هغه ده، او هغه پر هر څه قادر دی.',
        count: 10,
      ),
      Dhikr(
        arabic:
            'رَضِيتُ بِاللَّهِ رَبًّا، وَبِالْإِسْلَامِ دِينًا، وَبِمُحَمَّدٍ ﷺ نَبِيًّا',
        pashto:
            'زه په الله د رب په توګه، په اسلام د دین په توګه او په محمد ﷺ د پیغمبر په توګه راضي یم.',
        count: 3,
      ),
      Dhikr(
        arabic:
            'بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ، وَهُوَ السَّمِيعُ الْعَلِيمُ',
        pashto:
            'د هغه الله په نوم چې له نوم سره یې په ځمکه او اسمان کې هېڅ شی زیان نه رسوي، او هغه اورېدونکی، پوه دی.',
        count: 3,
      ),
      Dhikr(
        arabic:
            'حَسْبِيَ اللَّهُ لَا إِلَهَ إِلَّا هُوَ، عَلَيْهِ تَوَكَّلْتُ، وَهُوَ رَبُّ الْعَرْشِ الْعَظِيمِ',
        pashto:
            'الله ماته بس دی، له هغه پرته بل معبود نشته، پر هغه مې توکل کړی، او هغه د لوی عرش رب دی.',
        count: 7,
      ),
      Dhikr(
        arabic: 'أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ',
        pashto:
            'زه د الله په پوره کلمو پناه غواړم، د هغه څه له شره چې پیدا کړي یې دي.',
        count: 3,
      ),
    ],
  ),
  DhikrCategory(
    title: 'له لمانځه وروسته',
    subtitle: 'له هر فرض لمانځه وروسته یې ووایه',
    icon: Icons.access_time,
    adhkar: [
      Dhikr(
        arabic: 'أَسْتَغْفِرُ اللَّهَ',
        pashto: 'له الله بښنه غواړم.',
        count: 3,
      ),
      Dhikr(
        arabic:
            'اللَّهُمَّ أَنْتَ السَّلَامُ، وَمِنْكَ السَّلَامُ، تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ',
        pashto:
            'اې الله! ته سلام یې او سلام له تا څخه دی، برکتناک یې اې د لویۍ او عزت خاونده.',
        count: 1,
      ),
      Dhikr(
        arabic: 'سُبْحَانَ اللَّهِ',
        pashto: 'الله پاک دی.',
        count: 33,
      ),
      Dhikr(
        arabic: 'الْحَمْدُ لِلَّهِ',
        pashto: 'ټولې ستاینې د الله دي.',
        count: 33,
      ),
      Dhikr(
        arabic: 'اللَّهُ أَكْبَرُ',
        pashto: 'الله تر ټولو لوی دی.',
        count: 33,
      ),
      Dhikr(
        arabic:
            'لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ، وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ',
        pashto:
            'له الله پرته بل معبود نشته، یو دی، شریک نه لري، واک او ستاینه د هغه ده، او هغه پر هر څه قادر دی.',
        count: 1,
      ),
    ],
  ),
  DhikrCategory(
    title: 'د خوب اذکار',
    subtitle: 'له خوب مخکې یې ووایه',
    icon: Icons.bedtime,
    adhkar: [
      Dhikr(
        arabic: 'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا',
        pashto: 'اې الله! ستا په نوم مړ کېږم او ژوندی کېږم.',
        count: 1,
      ),
      Dhikr(
        arabic: 'اللَّهُمَّ قِنِي عَذَابَكَ يَوْمَ تَبْعَثُ عِبَادَكَ',
        pashto:
            'اې الله! په هغه ورځ مې له خپل عذابه وساته چې خپل بندګان راژوندي کوې.',
        count: 3,
      ),
      Dhikr(
        arabic: 'سُبْحَانَ اللَّهِ',
        pashto: 'الله پاک دی.',
        count: 33,
      ),
      Dhikr(
        arabic: 'الْحَمْدُ لِلَّهِ',
        pashto: 'ټولې ستاینې د الله دي.',
        count: 33,
      ),
      Dhikr(
        arabic: 'اللَّهُ أَكْبَرُ',
        pashto: 'الله تر ټولو لوی دی.',
        count: 34,
      ),
    ],
  ),
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('د اذکارو ایپ')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final category in categories)
            Card(
              child: ListTile(
                leading: CircleAvatar(child: Icon(category.icon)),
                title: Text(
                  category.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(category.subtitle),
                trailing: const Icon(Icons.chevron_left),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => CategoryPage(category: category),
                    ),
                  );
                },
              ),
            ),
          Card(
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.touch_app)),
              title: const Text(
                'تسبیح شمېرونکی',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              subtitle: const Text('په ټک کولو سره ذکر وشمېره'),
              trailing: const Icon(Icons.chevron_left),
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => const TasbihPage(),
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

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key, required this.category});

  final DhikrCategory category;

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  late List<int> remaining;

  @override
  void initState() {
    super.initState();
    remaining = [for (final dhikr in widget.category.adhkar) dhikr.count];
  }

  void reset() {
    setState(() {
      remaining = [for (final dhikr in widget.category.adhkar) dhikr.count];
    });
  }

  void tapDhikr(int index) {
    if (remaining[index] <= 0) {
      return;
    }
    HapticFeedback.lightImpact();
    setState(() {
      remaining[index] -= 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.category.adhkar.length;
    final done = remaining.where((value) => value <= 0).length;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'له سره پیل کړه',
            onPressed: reset,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'پوره شوي: $done له $total څخه',
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: total == 0 ? 0 : done / total,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(8),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: widget.category.adhkar.length,
              itemBuilder: (context, index) {
                final dhikr = widget.category.adhkar[index];
                final left = remaining[index];
                final isDone = left <= 0;

                return Card(
                  color: isDone
                      ? Theme.of(context).colorScheme.primaryContainer
                      : null,
                  child: InkWell(
                    onTap: () => tapDhikr(index),
                    borderRadius: BorderRadius.circular(12),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            dhikr.arabic,
                            style: const TextStyle(
                              fontSize: 24,
                              height: 1.8,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            dhikr.pashto,
                            style: const TextStyle(fontSize: 16, height: 1.6),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                isDone ? 'پوره شو' : 'پاتې: $left',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Icon(
                                isDone
                                    ? Icons.check_circle
                                    : Icons.touch_app_outlined,
                              ),
                            ],
                          ),
                        ],
                      ),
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

class TasbihPage extends StatefulWidget {
  const TasbihPage({super.key});

  @override
  State<TasbihPage> createState() => _TasbihPageState();
}

class _TasbihPageState extends State<TasbihPage> {
  static const List<String> words = [
    'سُبْحَانَ اللَّهِ',
    'الْحَمْدُ لِلَّهِ',
    'اللَّهُ أَكْبَرُ',
    'لَا إِلَهَ إِلَّا اللَّهُ',
    'أَسْتَغْفِرُ اللَّهَ',
  ];

  int selected = 0;
  int count = 0;

  void increment() {
    HapticFeedback.lightImpact();
    setState(() {
      count += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تسبیح شمېرونکی'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'شمېر صفر کړه',
            onPressed: () {
              setState(() {
                count = 0;
              });
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                for (int i = 0; i < words.length; i++)
                  ChoiceChip(
                    label: Text(words[i], style: const TextStyle(fontSize: 18)),
                    selected: selected == i,
                    onSelected: (value) {
                      setState(() {
                        selected = i;
                        count = 0;
                      });
                    },
                  ),
              ],
            ),
            const Spacer(),
            Text(
              words[selected],
              style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            InkWell(
              onTap: increment,
              customBorder: const CircleBorder(),
              child: Container(
                width: 220,
                height: 220,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).colorScheme.primaryContainer,
                ),
                alignment: Alignment.center,
                child: Text(
                  '$count',
                  style: const TextStyle(
                    fontSize: 64,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text('د شمېرلو لپاره په دایره ټک وکړه'),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
