import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/custom_layout.dart';
import 'input_part_screen.dart';
import 'question_screen.dart';

class PartItem {
  final String name;
  final IconData icon;

  const PartItem({required this.name, required this.icon});
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<List<PartItem>> _pages = const [
    [
      PartItem(name: 'RAM', icon: Icons.memory),
      PartItem(name: 'SSD', icon: Icons.storage),
      PartItem(name: 'HDD', icon: Icons.save),
      PartItem(name: 'VGA', icon: Icons.developer_board),
    ],
    [
      PartItem(name: 'PSU', icon: Icons.power),
      PartItem(name: 'Prosesor', icon: Icons.select_all),
      PartItem(name: 'Motherboard', icon: Icons.developer_mode),
      PartItem(name: 'Casing PC', icon: Icons.computer),
    ],
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomLayout(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selamat datang di\nCekPart',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Pilih komponen PC di bawah ini untuk memulai diagnosa atau estimasi harga jual.',
              style: TextStyle(fontSize: 12, color: Colors.black87),
            ),
            const SizedBox(height: 20),

            // Carousel 8 Komponen dengan Panah Kuning
            SizedBox(
              height: 240,
              child: Row(
                children: [
                  _arrowButton(Icons.chevron_left, () {
                    if (_currentPage > 0) {
                      _pageController.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  }),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      itemCount: _pages.length,
                      onPageChanged: (index) {
                        setState(() {
                          _currentPage = index;
                        });
                      },
                      itemBuilder: (context, pageIndex) {
                        final items = _pages[pageIndex];
                        return GridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: 1.05,
                          ),
                          itemCount: items.length,
                          itemBuilder: (context, i) {
                            final item = items[i];
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 68,
                                  height: 68,
                                  decoration: BoxDecoration(
                                    color: Colors.grey[200],
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    item.icon,
                                    size: 36,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  item.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
                  ),
                  _arrowButton(Icons.chevron_right, () {
                    if (_currentPage < _pages.length - 1) {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  }),
                ],
              ),
            ),

            const SizedBox(height: 24),
            _yellowActionButton('Mengecek Kerusakan', () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const QuestionScreen(isWithPrice: false),
                ),
              );
            }),
            const SizedBox(height: 12),
            _yellowActionButton('Menghitung Harga Jual', () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const InputPartScreen()),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _arrowButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 14,
        backgroundColor: AppColors.accentYellow,
        child: Icon(icon, size: 18, color: Colors.black),
      ),
    );
  }

  Widget _yellowActionButton(String text, VoidCallback onTap) {
    return SizedBox(
      width: double.infinity,
      height: 44,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.accentYellow,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
        onPressed: onTap,
        child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}