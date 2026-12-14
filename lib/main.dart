import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const StarOasisApp());
}

class StarOasisApp extends StatelessWidget {
  const StarOasisApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'واحة النجوم • Star Oasis - Akram Hindi (أبو مياس)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        textTheme: GoogleFonts.cairoTextTheme(),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0288D1)),
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _controller.forward();

    Timer(const Duration(seconds: 3), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 600),
            pageBuilder: (_, __, ___) => const HomeScreen(),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Color(0xFF0288D1),
              Color(0xFF26C6DA),
              Color(0xFFFFFDE7),
            ],
          ),
        ),
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.94),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.14),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Text('🌟', style: TextStyle(fontSize: 70)),
              ),
              const SizedBox(height: 22),
              Text(
                'واحة النجوم • Star Oasis',
                textAlign: TextAlign.center,
                style: GoogleFonts.cairo(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF01579B),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'نطق • صورة • أغاني • رسائل جميلة',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF37474F),
                ),
              ),
              const SizedBox(height: 34),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.88),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: const Color(0xFFFFA000), width: 1.5),
                ),
                child: const Column(
                  children: [
                    Text(
                      'تصميم وتطوير',
                      style: TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Akram Hindi (أبو مياس)',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFD84315),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BilingualMessage {
  final String english;
  final String arabic;
  final String emoji;

  const BilingualMessage({
    required this.english,
    required this.arabic,
    required this.emoji,
  });
}

class LearningCardItem {
  final String english;
  final String arabic;
  final String emoji;
  final Color cardColor;
  final String? soundFile;

  const LearningCardItem({
    required this.english,
    required this.arabic,
    required this.emoji,
    required this.cardColor,
    this.soundFile,
  });
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final FlutterTts _tts = FlutterTts();
  final AudioPlayer _bgPlayer = AudioPlayer();
  final AudioPlayer _fxPlayer = AudioPlayer();
  final Random _random = Random();

  bool _isMelodyPlaying = false;
  int? _activeCardIndex;
  int _dailyIndex = 0;
  BilingualMessage _currentPraise = const BilingualMessage(
    english: 'Great job! You are a superstar!',
    arabic: 'أحسنت يا بطل! أنت نجم لامع!',
    emoji: '🌟',
  );

  final List<BilingualMessage> _dailyMessages = const [
    BilingualMessage(
      english: 'Good morning! Smile and learn something new today.',
      arabic: 'صباح الخير! ابتسم وتعلم شيئاً جديداً اليوم.',
      emoji: '☀️',
    ),
    BilingualMessage(
      english: 'Kind words make everyone happy.',
      arabic: 'الكلمات اللطيفة تجعل الجميع سعداء.',
      emoji: '💛',
    ),
    BilingualMessage(
      english: 'Drink water, eat healthy fruits, and stay strong!',
      arabic: 'اشرب الماء، وكل الفواكه المفيدة، وابقَ قوياً!',
      emoji: '🍎',
    ),
    BilingualMessage(
      english: 'Listen carefully and repeat after me.',
      arabic: 'استمع بانتباه وكرر معي.',
      emoji: '🎧',
    ),
  ];

  final List<BilingualMessage> _praiseMessages = const [
    BilingualMessage(
      english: 'Awesome! Keep going!',
      arabic: 'رائع جداً! استمر يا بطل!',
      emoji: '🎉',
    ),
    BilingualMessage(
      english: 'You are so smart!',
      arabic: 'أنت ذكي ومبدع للغاية!',
      emoji: '🧠',
    ),
    BilingualMessage(
      english: 'Wonderful pronunciation!',
      arabic: 'نطق جميل ومميز!',
      emoji: '👏',
    ),
    BilingualMessage(
      english: 'Hooray! Another star for you!',
      arabic: 'هيا بنا! نجمة جديدة لك!',
      emoji: '⭐',
    ),
  ];

  final List<LearningCardItem> _songsList = const [
    LearningCardItem(
      english: 'ABC Melody Song',
      arabic: 'أنشودة الحروف الجميلة',
      emoji: '🎵',
      cardColor: Color(0xFFFFF59D),
      soundFile: 'abc_song.mp3',
    ),
    LearningCardItem(
      english: 'Happy Kids Music',
      arabic: 'موسيقى الأطفال المرحة',
      emoji: '🎶',
      cardColor: Color(0xFFB3E5FC),
      soundFile: 'kids_melody.mp3',
    ),
    LearningCardItem(
      english: 'Animal Friends Tune',
      arabic: 'لحن أصدقاء الحيوانات',
      emoji: '🦁',
      cardColor: Color(0xFFC8E6C9),
      soundFile: 'lion.mp3',
    ),
    LearningCardItem(
      english: 'Little Train Song',
      arabic: 'أغنية القطار السعيد',
      emoji: '🚂',
      cardColor: Color(0xFFF8BBD0),
      soundFile: 'train.mp3',
    ),
  ];

  final List<LearningCardItem> _alphabetList = const [
    LearningCardItem(english: 'A - Apple', arabic: 'تفاحة', emoji: '🍎', cardColor: Color(0xFFFFCDD2)),
    LearningCardItem(english: 'B - Ball', arabic: 'كرة', emoji: '⚽', cardColor: Color(0xFFBBDEFB)),
    LearningCardItem(english: 'C - Cat', arabic: 'قطة', emoji: '🐱', cardColor: Color(0xFFFFE0B2), soundFile: 'cat.mp3'),
    LearningCardItem(english: 'D - Dog', arabic: 'كلب', emoji: '🐶', cardColor: Color(0xFFD7CCC8), soundFile: 'dog.mp3'),
    LearningCardItem(english: 'E - Elephant', arabic: 'فيل', emoji: '🐘', cardColor: Color(0xFFE1BEE7), soundFile: 'elephant.mp3'),
    LearningCardItem(english: 'F - Fish', arabic: 'سمكة', emoji: '🐟', cardColor: Color(0xFFB2EBF2)),
    LearningCardItem(english: 'G - Giraffe', arabic: 'زرافة', emoji: '🦒', cardColor: Color(0xFFFFF59D)),
    LearningCardItem(english: 'H - Horse', arabic: 'حصان', emoji: '🐴', cardColor: Color(0xFFFFCCBC), soundFile: 'horse.mp3'),
    LearningCardItem(english: 'I - Ice Cream', arabic: 'آيس كريم', emoji: '🍨', cardColor: Color(0xFFF8BBD0)),
    LearningCardItem(english: 'J - Juice', arabic: 'عصير', emoji: '🧃', cardColor: Color(0xFFC8E6C9)),
    LearningCardItem(english: 'K - Kite', arabic: 'طائرة ورقية', emoji: '🪁', cardColor: Color(0xFFB3E5FC)),
    LearningCardItem(english: 'L - Lion', arabic: 'أسد', emoji: '🦁', cardColor: Color(0xFFFFE082), soundFile: 'lion.mp3'),
    LearningCardItem(english: 'M - Monkey', arabic: 'قرد', emoji: '🐒', cardColor: Color(0xFFD7CCC8), soundFile: 'monkey.mp3'),
    LearningCardItem(english: 'N - Nest', arabic: 'عش', emoji: '🪺', cardColor: Color(0xFFDCEDC8)),
    LearningCardItem(english: 'O - Orange', arabic: 'برتقالة', emoji: '🍊', cardColor: Color(0xFFFFE0B2)),
    LearningCardItem(english: 'P - Penguin', arabic: 'بطريق', emoji: '🐧', cardColor: Color(0xFFCFD8DC)),
    LearningCardItem(english: 'Q - Queen', arabic: 'ملكة', emoji: '👑', cardColor: Color(0xFFFFF9C4)),
    LearningCardItem(english: 'R - Rabbit', arabic: 'أرنب', emoji: '🐰', cardColor: Color(0xFFF8BBD0)),
    LearningCardItem(english: 'S - Sun', arabic: 'شمس', emoji: '☀️', cardColor: Color(0xFFFFF59D)),
    LearningCardItem(english: 'T - Train', arabic: 'قطار', emoji: '🚂', cardColor: Color(0xFFC8E6C9), soundFile: 'train.mp3'),
    LearningCardItem(english: 'U - Umbrella', arabic: 'مظلة', emoji: '☂️', cardColor: Color(0xFFD1C4E9)),
    LearningCardItem(english: 'V - Violin', arabic: 'كمان', emoji: '🎻', cardColor: Color(0xFFFFCCBC)),
    LearningCardItem(english: 'W - Whale', arabic: 'حوت', emoji: '🐳', cardColor: Color(0xFFB2EBF2)),
    LearningCardItem(english: 'X - Xylophone', arabic: 'إكسيليفون', emoji: '🎼', cardColor: Color(0xFFFFCDD2)),
    LearningCardItem(english: 'Y - Yacht', arabic: 'يخت', emoji: '🛥️', cardColor: Color(0xFFBBDEFB)),
    LearningCardItem(english: 'Z - Zebra', arabic: 'حمار وحشي', emoji: '🦓', cardColor: Color(0xFFECEFF1)),
  ];

  final List<LearningCardItem> _animalsList = const [
    LearningCardItem(english: 'Lion', arabic: 'أسد', emoji: '🦁', cardColor: Color(0xFFFFE082), soundFile: 'lion.mp3'),
    LearningCardItem(english: 'Elephant', arabic: 'فيل', emoji: '🐘', cardColor: Color(0xFFCFD8DC), soundFile: 'elephant.mp3'),
    LearningCardItem(english: 'Cat', arabic: 'قطة', emoji: '🐱', cardColor: Color(0xFFFFE0B2), soundFile: 'cat.mp3'),
    LearningCardItem(english: 'Dog', arabic: 'كلب', emoji: '🐶', cardColor: Color(0xFFD7CCC8), soundFile: 'dog.mp3'),
    LearningCardItem(english: 'Giraffe', arabic: 'زرافة', emoji: '🦒', cardColor: Color(0xFFFFF59D)),
    LearningCardItem(english: 'Horse', arabic: 'حصان', emoji: '🐴', cardColor: Color(0xFFFFCCBC), soundFile: 'horse.mp3'),
    LearningCardItem(english: 'Monkey', arabic: 'قرد', emoji: '🐒', cardColor: Color(0xFFD7CCC8), soundFile: 'monkey.mp3'),
    LearningCardItem(english: 'Rabbit', arabic: 'أرنب', emoji: '🐰', cardColor: Color(0xFFF8BBD0)),
    LearningCardItem(english: 'Bird', arabic: 'عصفور', emoji: '🐦', cardColor: Color(0xFFB3E5FC)),
    LearningCardItem(english: 'Fish', arabic: 'سمكة', emoji: '🐟', cardColor: Color(0xFFB2EBF2)),
    LearningCardItem(english: 'Cow', arabic: 'بقرة', emoji: '🐄', cardColor: Color(0xFFECEFF1)),
    LearningCardItem(english: 'Sheep', arabic: 'خروف', emoji: '🐑', cardColor: Color(0xFFE8F5E9)),
  ];

  final List<LearningCardItem> _fruitsList = const [
    LearningCardItem(english: 'Apple', arabic: 'تفاحة', emoji: '🍎', cardColor: Color(0xFFFFCDD2)),
    LearningCardItem(english: 'Banana', arabic: 'موزة', emoji: '🍌', cardColor: Color(0xFFFFF9C4)),
    LearningCardItem(english: 'Orange', arabic: 'برتقالة', emoji: '🍊', cardColor: Color(0xFFFFE0B2)),
    LearningCardItem(english: 'Strawberry', arabic: 'فراولة', emoji: '🍓', cardColor: Color(0xFFF8BBD0)),
    LearningCardItem(english: 'Grapes', arabic: 'عنب', emoji: '🍇', cardColor: Color(0xFFE1BEE7)),
    LearningCardItem(english: 'Watermelon', arabic: 'بطيخ', emoji: '🍉', cardColor: Color(0xFFC8E6C9)),
    LearningCardItem(english: 'Mango', arabic: 'مانجو', emoji: '🥭', cardColor: Color(0xFFFFE082)),
    LearningCardItem(english: 'Pineapple', arabic: 'أناناس', emoji: '🍍', cardColor: Color(0xFFFFF59D)),
    LearningCardItem(english: 'Peach', arabic: 'خوخ', emoji: '🍑', cardColor: Color(0xFFFFCCBC)),
    LearningCardItem(english: 'Cherry', arabic: 'كرز', emoji: '🍒', cardColor: Color(0xFFFFCDD2)),
  ];

  final List<LearningCardItem> _vehiclesList = const [
    LearningCardItem(english: 'Car', arabic: 'سيارة', emoji: '🚗', cardColor: Color(0xFFFFCDD2)),
    LearningCardItem(english: 'Airplane', arabic: 'طائرة', emoji: '✈️', cardColor: Color(0xFFBBDEFB)),
    LearningCardItem(english: 'Train', arabic: 'قطار', emoji: '🚂', cardColor: Color(0xFFC8E6C9), soundFile: 'train.mp3'),
    LearningCardItem(english: 'Ship', arabic: 'سفينة', emoji: '🚢', cardColor: Color(0xFFB2EBF2)),
    LearningCardItem(english: 'Bus', arabic: 'حافلة', emoji: '🚌', cardColor: Color(0xFFFFF59D)),
    LearningCardItem(english: 'Bicycle', arabic: 'دراجة', emoji: '🚲', cardColor: Color(0xFFE1BEE7)),
    LearningCardItem(english: 'Truck', arabic: 'شاحنة', emoji: '🚚', cardColor: Color(0xFFFFE0B2)),
    LearningCardItem(english: 'Rocket', arabic: 'صاروخ', emoji: '🚀', cardColor: Color(0xFFD1C4E9)),
  ];

  final List<LearningCardItem> _dailyList = const [
    LearningCardItem(english: 'Hello', arabic: 'مرحباً', emoji: '👋', cardColor: Color(0xFFFFE0B2)),
    LearningCardItem(english: 'Thank You', arabic: 'شكراً لك', emoji: '🙏', cardColor: Color(0xFFC8E6C9)),
    LearningCardItem(english: 'Please', arabic: 'من فضلك', emoji: '✨', cardColor: Color(0xFFFFF9C4)),
    LearningCardItem(english: 'Water', arabic: 'ماء', emoji: '💧', cardColor: Color(0xFFB3E5FC)),
    LearningCardItem(english: 'Food', arabic: 'طعام', emoji: '🍲', cardColor: Color(0xFFFFCCBC)),
    LearningCardItem(english: 'Mother', arabic: 'أمي', emoji: '👩', cardColor: Color(0xFFF8BBD0)),
    LearningCardItem(english: 'Father', arabic: 'أبي', emoji: '👨', cardColor: Color(0xFFBBDEFB)),
    LearningCardItem(english: 'School', arabic: 'مدرسة', emoji: '🏫', cardColor: Color(0xFFD1C4E9)),
    LearningCardItem(english: 'Book', arabic: 'كتاب', emoji: '📚', cardColor: Color(0xFFFFE082)),
    LearningCardItem(english: 'Sleep', arabic: 'نوم', emoji: '😴', cardColor: Color(0xFFE1BEE7)),
  ];

  Map<String, List<LearningCardItem>> get _allCategories => {
        'الحروف A-Z': _alphabetList,
        'الحيوانات': _animalsList,
        'الفواكه': _fruitsList,
        'المركبات': _vehiclesList,
        'الحياة اليومية': _dailyList,
        'الأغاني والموسيقى': _songsList,
      };

  Future<void> _speakBilingual(String englishText, String arabicText) async {
    await _tts.stop();
    await _tts.setLanguage('en-US');
    await _tts.setSpeechRate(0.40);
    await _tts.setPitch(1.12);
    await _tts.speak(englishText);

    await Future.delayed(const Duration(milliseconds: 1500));
    await _tts.setLanguage('ar-SA');
    await _tts.setSpeechRate(0.46);
    await _tts.speak(arabicText);
  }

  Future<void> _onCardTapped(LearningCardItem item, int index) async {
    setState(() {
      _activeCardIndex = index;
      _currentPraise = _praiseMessages[_random.nextInt(_praiseMessages.length)];
    });

    await _fxPlayer.stop();
    final spokenEnglish = item.english.replaceAll(' - ', ', ');
    await _speakBilingual(spokenEnglish, item.arabic);

    if (item.soundFile != null) {
      await Future.delayed(const Duration(milliseconds: 1100));
      try {
        await _fxPlayer.play(AssetSource('audio/${item.soundFile}'), volume: 0.75);
      } catch (_) {}
    }

    await Future.delayed(const Duration(milliseconds: 600));
    if (mounted) {
      setState(() {
        _activeCardIndex = null;
      });
    }
  }

  Future<void> _nextDailyMessage() async {
    setState(() {
      _dailyIndex = (_dailyIndex + 1) % _dailyMessages.length;
    });
    final msg = _dailyMessages[_dailyIndex];
    await _speakBilingual(msg.english, msg.arabic);
  }

  Future<void> _toggleMelody() async {
    if (_isMelodyPlaying) {
      await _bgPlayer.pause();
    } else {
      try {
        await _bgPlayer.setReleaseMode(ReleaseMode.loop);
        await _bgPlayer.play(AssetSource('audio/kids_melody.mp3'), volume: 0.22);
      } catch (_) {}
    }
    setState(() {
      _isMelodyPlaying = !_isMelodyPlaying;
    });
  }

  void _openCreditsModal() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        backgroundColor: const Color(0xFFFFFDE7),
        title: const Column(
          children: [
            Icon(Icons.auto_awesome, color: Color(0xFFFFA000), size: 48),
            SizedBox(height: 8),
            Text('بطاقة المصمم والمطور', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19)),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Akram Hindi',
              style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold, color: Color(0xFF01579B)),
            ),
            Text(
              'الملقب بـ ( أبو مياس )',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFD84315)),
            ),
            SizedBox(height: 12),
            Text(
              'تطبيق واحة النجوم • Star Oasis لتعليم الأطفال الإنجليزية والعربية بالصوت والصورة والأغاني والرسائل اليومية والتشجيعية.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, height: 1.5),
            ),
          ],
        ),
        actions: [
          Center(
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0288D1),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.check_circle_outline),
              label: const Text('حسناً'),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _tts.stop();
    _bgPlayer.dispose();
    _fxPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categoryKeys = _allCategories.keys.toList();
    final dailyMsg = _dailyMessages[_dailyIndex];

    return DefaultTabController(
      length: categoryKeys.length,
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0288D1), Color(0xFF26C6DA)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          foregroundColor: Colors.white,
          title: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('واحة النجوم • Star Oasis', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
              Text('تصميم: Akram Hindi (أبو مياس)', style: TextStyle(fontSize: 12, color: Colors.white70)),
            ],
          ),
          actions: [
            IconButton(
              icon: Icon(_isMelodyPlaying ? Icons.music_note : Icons.music_off),
              tooltip: 'اللحن الخلفي',
              onPressed: _toggleMelody,
            ),
            IconButton(
              icon: const Icon(Icons.workspace_premium),
              tooltip: 'عن المصمم',
              onPressed: _openCreditsModal,
            ),
          ],
          bottom: TabBar(
            isScrollable: true,
            indicatorColor: Colors.amberAccent,
            indicatorWeight: 4,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            tabs: categoryKeys.map((name) => Tab(text: name)).toList(),
          ),
        ),
        body: Stack(
          children: [
            Positioned.fill(
              child: Opacity(
                opacity: 0.26,
                child: Image.asset(
                  'assets/images/app_bg.png',
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFFE0F7FA), Color(0xFFFFFDE7)],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Column(
              children: [
                Container(
                  margin: const EdgeInsets.fromLTRB(12, 10, 12, 6),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.92),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFF29B6F6), width: 1.5),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.06),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Text(dailyMsg.emoji, style: const TextStyle(fontSize: 22)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  dailyMsg.english,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF01579B),
                                  ),
                                ),
                                Text(
                                  dailyMsg.arabic,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF37474F),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.refresh_rounded, color: Color(0xFF0288D1)),
                            tooltip: 'رسالة جديدة ونطقها',
                            onPressed: _nextDailyMessage,
                          ),
                        ],
                      ),
                      const Divider(height: 10),
                      Row(
                        children: [
                          Text(_currentPraise.emoji, style: const TextStyle(fontSize: 18)),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              '${_currentPraise.arabic}  •  ${_currentPraise.english}',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFD84315),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    children: categoryKeys.map((key) {
                      final items = _allCategories[key]!;
                      return GridView.builder(
                        padding: const EdgeInsets.all(14),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          childAspectRatio: 0.84,
                        ),
                        itemCount: items.length,
                        itemBuilder: (context, index) {
                          final item = items[index];
                          final isSelected = _activeCardIndex == index;

                          return AnimatedScale(
                            scale: isSelected ? 1.05 : 1.0,
                            duration: const Duration(milliseconds: 180),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(24),
                              onTap: () => _onCardTapped(item, index),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: item.cardColor.withOpacity(0.95),
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    color: isSelected ? const Color(0xFFFFA000) : Colors.white,
                                    width: isSelected ? 4 : 3,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.08),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(item.emoji, style: const TextStyle(fontSize: 58)),
                                    const SizedBox(height: 8),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 6),
                                      child: Text(
                                        item.english,
                                        textAlign: TextAlign.center,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: GoogleFonts.fredoka(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: const Color(0xFF1A237E),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      item.arabic,
                                      style: const TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF37474F),
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.88),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Icon(Icons.volume_up_rounded, size: 17, color: Color(0xFF0288D1)),
                                          const SizedBox(width: 4),
                                          Text(
                                            item.soundFile != null ? 'نطق + أغنية/صوت' : 'استمع للنطق',
                                            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
