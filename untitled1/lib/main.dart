import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:just_audio/just_audio.dart';
import 'package:rxdart/rxdart.dart';

// --- Model ---
class Poet {
  final String id;
  final String name;
  final String years;
  final String bio;
  final String imagePath;
  final List<String> works; // short list of poem titles or excerpts

  const Poet({
    required this.id,
    required this.name,
    required this.years,
    required this.bio,
    required this.imagePath,
    this.works = const [],
  });
}

// --- Sample data ---
const List<Poet> kPoets = [
  Poet(
    id: 'navoiy',
    name: 'Alisher Navoiy',
    years: '1441–1501',
    bio:
    'Alisher Navoiy — o‘zbek adabiyotining ajdodlaridan biri, «Xamsa» muallifi. Uning ijodi falsafiy va lirik elementlarni uygʻunlashtiradi.',
    imagePath: 'assets/images/navoiy.png',
    works: ['Xamsa — bir qism', 'Lirik she\'rlar'],
  ),
  Poet(
    id: 'bobur',
    name: 'Zahiriddin Muhammad Bobur',
    years: '1483–1530',
    bio:
    'Bobur — shoir, tarixchi va davlat arbobi. Eng mashhuri — "Boburnoma". U juda boy til va tasvir uslubiga ega.',
    imagePath: 'assets/images/bobur.png',
    works: ['Boburnoma — lavhalar', 'Lirik asarlar'],
  ),
  Poet(
    id: 'vohidov',
    name: 'Erkin Vohidov',
    years: '1936–2016',
    bio:
    'Erkin Vohidov — zamonaviy o‘zbek adabiyotining yorqin vakili. Uning she\'r va tarjimalari keng o‘qiladi.',
    imagePath: 'assets/images/vohidov.png',
    works: ['Ruhlar isyoni', 'Tanlangan she\'rlar'],
  ),
  Poet(
    id: 'oripov',
    name: 'Abdulla Oripov',
    years: '1941–2016',
    bio:
    'Abdulla Oripov — xalq shoiri, davlat madhiyasi muallifi. Uning she\'rlari kuchli milliy ruhni aks ettiradi.',
    imagePath: 'assets/images/oripov.png',
    works: ['Milliy ruh', 'She\'riy to\'plamlar'],
  ),
  Poet(
    id: 'muhammadyusuf',
    name: 'Muhammad Yusuf',
    years: '1954–2001',
    bio:
    'Muhammad Yusuf — xalqning sodda, samimiy tilida yozuvchi shoiri. Uning she\'rlari bugungi kungacha o‘qiladi.',
    imagePath: 'assets/images/muhammadyusuf.png',
    works: ['Vatanim'], // faqat bitta she’r qo‘shdik
  ),
];

// --- Main ---
void main() {
  runApp(const UzbekPoetsApp());
}

class UzbekPoetsApp extends StatelessWidget {
  const UzbekPoetsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Uzbek Poets',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        textTheme: GoogleFonts.montserratTextTheme(),
      ),
      home: const HomePage(),
    );
  }
}

// --- HomePage ---
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade800, Colors.lightBlue.shade200],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          Positioned(
            top: -size.width * 0.25,
            right: -size.width * 0.15,
            child: Container(
              width: size.width * 0.6,
              height: size.width * 0.6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.06),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: Column(
                children: [
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'O‘zbek Shoirlari',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.settings, color: Colors.white70),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const PoetsPage()),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.white.withOpacity(0.12),
                        border: Border.all(color: Colors.white.withOpacity(0.08)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Stack(
                            children: [
                              Transform.translate(
                                  offset: const Offset(28, 12),
                                  child: _heroCircle('assets/images/navoiy.png', 56)),
                              Transform.translate(
                                  offset: const Offset(8, 0),
                                  child: _heroCircle('assets/images/bobur.png', 56)),
                              Transform.translate(
                                  offset: const Offset(-12, -12),
                                  child: _heroCircle('assets/images/vohidov.png', 56)),
                            ],
                          ),
                          const SizedBox(width: 18),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'O‘zbek adabiyotining durdunalari',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  'Shoirlarni kashf qiling — hayotlari, asarlari va sevimli she\'rlar.',
                                  style: TextStyle(color: Colors.white70, fontSize: 14),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(
                                color: Colors.white, borderRadius: BorderRadius.circular(14)),
                            child: const Text(
                              'Explore',
                              style: TextStyle(
                                  color: Colors.blueAccent, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Spacer(),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.blueAccent,
                      elevation: 10,
                    ),
                    child: const Text(
                      'Poets List',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const PoetsPage()),
                      );
                    },
                  ),
                  const SizedBox(height: 26),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _heroCircle(String image, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.16), width: 2),
        image: DecorationImage(
          image: AssetImage(image),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

// --- PoetsPage ---
class PoetsPage extends StatefulWidget {
  const PoetsPage({super.key});

  @override
  State<PoetsPage> createState() => _PoetsPageState();
}

class _PoetsPageState extends State<PoetsPage> {
  List<Poet> poets = List.from(kPoets);
  List<Poet> filtered = List.from(kPoets);
  final TextEditingController _searchController = TextEditingController();
  Set<String> favorites = {};
  bool loadingPrefs = true;

  @override
  void initState() {
    super.initState();
    _loadPrefs();
    _searchController.addListener(_onSearch);
  }

  Future<void> _loadPrefs() async {
    final sp = await SharedPreferences.getInstance();
    final favs = sp.getStringList('favorites') ?? [];
    setState(() {
      favorites = favs.toSet();
      loadingPrefs = false;
    });
  }

  Future<void> _toggleFavorite(String id) async {
    final sp = await SharedPreferences.getInstance();
    setState(() {
      if (favorites.contains(id)) favorites.remove(id);
      else favorites.add(id);
    });
    await sp.setStringList('favorites', favorites.toList());
  }

  void _onSearch() {
    final q = _searchController.text.trim().toLowerCase();
    setState(() {
      if (q.isEmpty)
        filtered = List.from(poets);
      else {
        filtered = poets
            .where((p) =>
        p.name.toLowerCase().contains(q) ||
            p.years.toLowerCase().contains(q) ||
            p.bio.toLowerCase().contains(q))
            .toList();
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget _buildGlassCard(Poet poet) {
    final isFav = favorites.contains(poet.id);
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => PoetDetailsPage(
                poet: poet,
                isFavorite: isFav,
                onToggleFavorite: () => _toggleFavorite(poet.id),
              )),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: Colors.white.withOpacity(0.08),
          border: Border.all(color: Colors.white.withOpacity(0.06)),
        ),
        child: Row(
          children: [
            Hero(
              tag: '${poet.id}_img',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  poet.imagePath,
                  width: 72,
                  height: 72,
                  fit: BoxFit.cover,
                  errorBuilder: (context, e, s) => Image.asset(
                    'assets/images/placeholder.png',
                    width: 72,
                    height: 72,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(poet.name,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(poet.years, style: const TextStyle(color: Colors.white70)),
                  const SizedBox(height: 8),
                  Text(poet.bio,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style:
                      const TextStyle(color: Colors.white70, fontSize: 13)),
                ],
              ),
            ),
            IconButton(
              onPressed: () => _toggleFavorite(poet.id),
              icon: Icon(isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.redAccent : Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
              child: Material(
                color: Colors.white.withOpacity(0.06),
                borderRadius: BorderRadius.circular(14),
                child: TextField(
                  controller: _searchController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Shoir qidirish...',
                    hintStyle: const TextStyle(color: Colors.white54),
                    prefixIcon: const Icon(Icons.search, color: Colors.white70),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                      icon: const Icon(Icons.clear, color: Colors.white70),
                      onPressed: () => _searchController.clear(),
                    )
                        : null,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ),
            Expanded(
              child: loadingPrefs
                  ? const Center(child: CircularProgressIndicator())
                  : filtered.isEmpty
                  ? const Center(
                child: Text('Hech narsa topilmadi',
                    style: TextStyle(fontSize: 16)),
              )
                  : ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: filtered.length,
                itemBuilder: (context, index) {
                  final poet = filtered[index];
                  return _buildGlassCard(poet);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- PoetDetailsPage with audio ---
class PoetDetailsPage extends StatefulWidget {
  final Poet poet;
  final bool isFavorite;
  final VoidCallback? onToggleFavorite;

  const PoetDetailsPage({
    super.key,
    required this.poet,
    this.isFavorite = false,
    this.onToggleFavorite,
  });

  @override
  State<PoetDetailsPage> createState() => _PoetDetailsPageState();
}

class _PoetDetailsPageState extends State<PoetDetailsPage> {
  late bool _fav;
  final AudioPlayer _player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    _fav = widget.isFavorite;
    _initAudio();
  }

  Future<void> _initAudio() async {
    if (widget.poet.id == 'muhammadyusuf') {
      await _player.setAsset('assets/audio/vatanim.mp3');
    }
  }

  void _toggle() {
    widget.onToggleFavorite?.call();
    setState(() {
      _fav = !_fav;
    });
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  Stream<PositionData> get _positionDataStream =>
      Rx.combineLatest2<Duration, Duration?, PositionData>(
        _player.positionStream,
        _player.durationStream,
            (position, duration) => PositionData(position, duration ?? Duration.zero),
      );

  @override
  Widget build(BuildContext context) {
    final poet = widget.poet;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            backgroundColor: Colors.blueAccent,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.of(context).pop(),
            ),
            actions: [
              IconButton(
                icon: Icon(
                    _fav ? Icons.favorite : Icons.favorite_border,
                    color: _fav ? Colors.redAccent : Colors.white),
                onPressed: _toggle,
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(poet.name),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: '${poet.id}_img',
                    child: Image.asset(
                      poet.imagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (context, e, s) =>
                          Image.asset('assets/images/placeholder.png',
                              fit: BoxFit.cover),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.black.withOpacity(0.25),
                          Colors.transparent
                        ],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 18.0, vertical: 18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${poet.name} • ${poet.years}',
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 12),
                  Text(poet.bio,
                      style: const TextStyle(fontSize: 16, height: 1.6)),
                  const SizedBox(height: 18),
                  const Divider(),
                  const SizedBox(height: 12),
                  const Text('Asarlari',
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ...poet.works.map((w) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.book_outlined),
                    title: Text(w),
                    onTap: () {
                      String poemText = '';
                      if (poet.id == 'muhammadyusuf' && w == 'Vatanim') {
                        poemText = '''
Men dunyoni nima qildim,
O‘zing yorug‘ jahonim. 
O‘zim xoqon, 
O‘zim sulton 
Sen taxti Sulaymonim. 
Yolg‘izim, Yagonam deymi, 
Topingan koshonam deymi, 
O‘zing mening ulug‘lardan 
Ulug‘imsan, Vatanim...   

Shodon kunim gul otgan sen, 
Chechak otgan izimga, 
Nolon kunim yupatgan sen, 
Yuzing bosib yuzimga. 
Singlim deymi, 
Onam deymi, 
Hamdard-u hamxonam deymi, 
Oftobdan ham o‘zing mehri 
Ilig‘imsan, Vatanim.   

Sen Mashrabsan, 
Xalqda tumor, 
Balxda dorga osilgan. 
Navoiysan, shoh yonida 
Faqirni duo qilgan. 
Yassaviysan, meniki deb, 
Ko‘ringan da’vo qilgan, 
Ming bir yog‘i ochilmagan 
Qo‘rig‘imsan, Vatanim.   

Sen Xo‘jandsan, 
Chingizlarga Darbozasin ochmagan, 
Temur Malik orqasidan 
Sirdaryoga sakragan.
Muqannasan qorachig‘i 
Olovlarga sachragan, 
Shiroqlarni ko‘rgan cho‘pon: 
Cho‘lig‘imsan, Vatanim.   
 
Kim Qashqarni qildi makon, 
Kim Enasoy tomonda, 
Jaloliddin — Kurdistonda, 
Boburing — Hindistonda, 
Bu qanday yuz qarolik deb, 
Yotarlar zimistonda. 
Tarqab ketgan to‘qson olti 
Urug‘imsan, Vatanim...   
 
O‘g‘lim, desang osmonlarga 
G‘irot bo‘lib uchgayman, 
Chambil yurtda Alpomishga 
Navkar bo‘lib tushgayman, 
Padarkushdan pana qilib 
Ulug‘beking quchgayman, 
G‘ichir-g‘ichir tishimdagi 
So‘lig‘imsan, Vatanim...   
 
O‘tgan kuning — o‘tgan kundir, 
O‘z boshingga yetgan kun, 
Qodiriyni bergan zamin, 
Qodiriyni sotgan kun. 
Qo‘lin bog‘lab, 
Dilin dog‘lab, 
Yetaklashib ketgan kun, 
Voh bolam! deb aytolmagan 
Dudug‘imsan, Vatanim...   

Sen — shoxlari osmonlarga 
Tegib turgan chinorim, 
Ota desam, O‘g‘lim deb, 
Bosh egib turgan chinorim, 
Qo‘ynimdagi iftixorim, 
Bo‘ynimdagi tumorim, 
O‘zing mening ulug‘lardan 
Ulug‘imsan, Vatanim!

Manba https://tafakkur.net/vatanim/muhammad-yusuf.uz
''';
                      }

                      showModalBottomSheet(
                        context: context,
                        backgroundColor: Colors.white,
                        isScrollControlled: true,
                        shape: const RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.vertical(top: Radius.circular(18)),
                        ),
                        builder: (context) => Padding(
                          padding: const EdgeInsets.all(18.0),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(w,
                                    style: const TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold)),
                                const SizedBox(height: 12),
                                Text(poemText,
                                    style: const TextStyle(
                                        fontSize: 16, height: 1.5)),
                                const SizedBox(height: 20),
                                const Divider(),
                                const SizedBox(height: 12),
                                // --- Audio Player Controls ---
                                if (poet.id == 'muhammadyusuf')
                                  StreamBuilder<PositionData>(
                                    stream: _positionDataStream,
                                    builder: (context, snapshot) {
                                      final positionData = snapshot.data ??
                                          PositionData(
                                              Duration.zero, Duration.zero);
                                      return Column(
                                        children: [
                                          Slider(
                                            min: 0,
                                            max: positionData.duration.inMilliseconds
                                                .toDouble(),
                                            value: positionData.position.inMilliseconds
                                                .clamp(
                                                0,
                                                positionData.duration
                                                    .inMilliseconds)
                                                .toDouble(),
                                            onChanged: (value) {
                                              _player.seek(Duration(
                                                  milliseconds: value.toInt()));
                                            },
                                          ),
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(_formatDuration(
                                                  positionData.position)),
                                              Text(_formatDuration(
                                                  positionData.duration)),
                                            ],
                                          ),
                                          const SizedBox(height: 10),
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.center,
                                            children: [
                                              StreamBuilder<bool>(
                                                stream: _player.playingStream,
                                                builder: (context, snapshot) {
                                                  final playing =
                                                      snapshot.data ?? false;
                                                  return IconButton(
                                                    iconSize: 48,
                                                    icon: Icon(
                                                      playing
                                                          ? Icons.pause_circle
                                                          : Icons.play_circle,
                                                      color: Colors.blueAccent,
                                                    ),
                                                    onPressed: () {
                                                      if (playing) {
                                                        _player.pause();
                                                      } else {
                                                        _player.play();
                                                      }
                                                    },
                                                  );
                                                },
                                              ),
                                            ],
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                const SizedBox(height: 20),
                                Center(
                                  child: ElevatedButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text('Yopish'),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  )),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDuration(Duration d) {
    final minutes = d.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }
}

class PositionData {
  final Duration position;
  final Duration duration;

  PositionData(this.position, this.duration);
}
