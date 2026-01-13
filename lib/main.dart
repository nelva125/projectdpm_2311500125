import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PinterestPage(),
    );
  }
}

class PinterestPage extends StatefulWidget {
  const PinterestPage({super.key});

  @override
  State<PinterestPage> createState() => _PinterestPageState();
}

class _PinterestPageState extends State<PinterestPage> {
  final ScrollController _scrollController = ScrollController();
  double _opacity = 0.0;

  // ================= DATA GAMBAR + LABEL =================
  final List<Map<String, String>> pins = [
    {'image': 'assets/images/art.jpeg', 'label': 'Art'},
    {'image': 'assets/images/design.jpeg', 'label': 'Design'},
    {'image': 'assets/images/food.jpeg', 'label': 'Food'},
    {'image': 'assets/images/travel.jpeg', 'label': 'Travel'},
    {'image': 'assets/images/travel_2.jpeg', 'label': 'Travel'},
    {'image': 'assets/images/fashion.jpeg', 'label': 'Fashion'},
    {'image': 'assets/images/art_3.jpeg', 'label': 'Art'},
    {'image': 'assets/images/food_3.jpeg', 'label': 'Food'},
    {'image': 'assets/images/food_2.jpeg', 'label': 'Food'},
    {'image': 'assets/images/design_2.jpeg', 'label': 'Design'},
    {'image': 'assets/images/art_2.jpeg', 'label': 'Art'},
    {'image': 'assets/images/fashion_2.jpeg', 'label': 'Fashion'},
  ];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      setState(() {
        _opacity = (_scrollController.offset / 150).clamp(0, 1);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCE4EC),
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          _buildAppBar(),
          _buildCategoryHeader(),
          _buildPinterestList(),
        ],
      ),
    );
  }

  // ================= APP BAR =================
  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      pinned: true,
      stretch: true,
      expandedHeight: 180,
      backgroundColor: const Color(0xFFD81B60).withOpacity(_opacity),
      elevation: 0,
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        stretchModes: const [
          StretchMode.zoomBackground,
          StretchMode.fadeTitle,
        ],
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFD81B60),
                Color(0xFFF8BBD0),
              ],
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                const Text(
                  "Inspiria Feed",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 14),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                  child: Container(
                    height: 44,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.search, color: Colors.pinkAccent),
                        SizedBox(width: 8),
                        Text(
                          "Search inspiration",
                          style: TextStyle(color: Colors.pinkAccent),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ================= CATEGORY HEADER =================
  SliverPersistentHeader _buildCategoryHeader() {
    return SliverPersistentHeader(
      pinned: true,
      delegate: _CategoryDelegate(),
    );
  }

  // ================= PINTEREST LIST =================
  SliverList _buildPinterestList() {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
            (context, index) {
          final left = index * 2;
          final right = left + 1;

          if (left >= pins.length) return null;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Expanded(child: _pinCard(left)),
                const SizedBox(width: 12),
                Expanded(
                  child: right < pins.length
                      ? _pinCard(right)
                      : const SizedBox(),
                ),
              ],
            ),
          );
        },
        childCount: (pins.length / 2).ceil(),
      ),
    );
  }

  // ================= PIN CARD =================
  Widget _pinCard(int index) {
    final item = pins[index];
    final height = index.isEven ? 220.0 : 280.0;

    return Container(
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: DecorationImage(
          image: AssetImage(item['image']!),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              Colors.black.withOpacity(0.5),
              Colors.transparent,
            ],
          ),
        ),
        alignment: Alignment.bottomLeft,
        child: Text(
          item['label']!,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// ================= CATEGORY DELEGATE =================
class _CategoryDelegate extends SliverPersistentHeaderDelegate {
  @override
  double get minExtent => 50;

  @override
  double get maxExtent => 50;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: const Color(0xFFFCE4EC),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: const [
          _Chip("All"),
          _Chip("Design"),
          _Chip("Art"),
          _Chip("Fashion"),
          _Chip("Travel"),
          _Chip("Food"),
        ],
      ),
    );
  }

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}

// ================= CHIP =================
class _Chip extends StatelessWidget {
  final String label;
  const _Chip(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.pink.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(fontWeight: FontWeight.w500),
      ),
    );
  }
}