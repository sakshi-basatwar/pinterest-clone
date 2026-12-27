import 'package:flutter/material.dart';
import 'package:pinterest/screens/search_one.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _PinterestExploreScreenState();
}

class _PinterestExploreScreenState extends State<SearchScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bannerImages = [
      'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
      'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
      'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
      'https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946',
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          children: [
            // Search Bar with GestureDetector
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SearchHistoryPage()),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: const [
                      Expanded(
                        child: AbsorbPointer(
                          child: TextField(
                            decoration: InputDecoration(
                              hintText: "Search for ideas",
                              border: InputBorder.none,
                            ),
                          ),
                        ),
                      ),
                      Icon(Icons.camera_alt_outlined),
                    ],
                  ),
                ),
              ),
            ),

            // Banner Carousel
            SizedBox(
              height: 250,
              child: PageView.builder(
                controller: _pageController,
                onPageChanged: (index) => setState(() => _currentIndex = index),
                itemCount: bannerImages.length,
                itemBuilder: (context, index) {
                  return Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        bannerImages[index],
                        fit: BoxFit.cover,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Colors.black.withOpacity(0.3), Colors.transparent],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                      ),
                      const Positioned(
                        bottom: 40,
                        left: 16,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Travel pro", style: TextStyle(color: Colors.white, fontSize: 14)),
                            Text("Packing tips & tricks",
                                style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),

            // Dot Indicator
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Center(
                child: SmoothPageIndicator(
                  controller: _pageController,
                  count: bannerImages.length,
                  effect: const WormEffect(dotHeight: 10, dotWidth: 10),
                ),
              ),
            ),

            // Section Title
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Explore featured boards", style: TextStyle(color: Colors.grey, fontSize: 14)),
                  SizedBox(height: 4),
                  Text("Ideas you might like", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Featured Boards
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 16, right: 8),
              child: Row(
                children: [
                  featuredBoardCard(
                    title: "Cool desi footwear",
                    subtitle: "Pinterest India • 40 Pins • 2mo",
                    imageUrls: [
                      "https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946",
                      "https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946",
                      "https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946",
                    ],
                  ),
                  const SizedBox(width: 12),
                  featuredBoardCard(
                    title: "Matching aesthetic for couples besties",
                    subtitle: "Aesthetics • 19 Pins • 2mo",
                    imageUrls: [
                      "https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946",
                      "https://artastherapyy.com/cdn/shop/files/Customised_Journal.jpg?v=1751708043&width=1946",
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget featuredBoardCard({required String title, required String subtitle, required List<String> imageUrls}) {
    return SizedBox(
      width: 160,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 2,
            runSpacing: 2,
            children: imageUrls
                .map((url) => ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(url, width: 78, height: 78, fit: BoxFit.cover),
                    ))
                .toList(),
          ),
          const SizedBox(height: 6),
          Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ],
      ),
    );
  }
}

// The new page to open on tap
