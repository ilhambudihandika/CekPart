import 'package:flutter/material.dart';
import '../theme.dart';
import '../screens/home_screen.dart';
import '../screens/history_screen.dart';

class CustomLayout extends StatelessWidget {
  final Widget body;
  final bool showBackButton;
  final bool isHistoryMode;

  const CustomLayout({
    super.key,
    required this.body,
    this.showBackButton = false,
    this.isHistoryMode = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primaryBlue,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'CekPart',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: AppColors.accentYellow,
              radius: 16,
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: const Icon(Icons.nightlight_round, color: Colors.black, size: 18),
                onPressed: () {
                  // Aksi dark mode (opsional)
                },
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          if (showBackButton)
            Padding(
              padding: const EdgeInsets.only(left: 16, top: 12),
              child: Align(
                alignment: Alignment.centerLeft,
                child: CircleAvatar(
                  backgroundColor: AppColors.accentYellow,
                  radius: 18,
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.black, size: 18),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),
            ),
          Expanded(child: body),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return SizedBox(
      height: 70,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            height: 50,
            color: AppColors.primaryBlue,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  icon: Icon(
                    isHistoryMode ? Icons.menu_book_outlined : Icons.star_border,
                    color: Colors.black,
                    size: 28,
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const HistoryScreen()),
                    );
                  },
                ),
                const SizedBox(width: 48),
                IconButton(
                  icon: const Icon(Icons.help_outline, color: Colors.black, size: 28),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Bantuan'),
                        content: const Text('Pilih komponen PC untuk mengecek kerusakan atau menghitung estimasi harga jual.'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Tutup'))
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 12,
            child: GestureDetector(
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                  (route) => false,
                );
              },
              child: Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.accentYellow,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 3),
                ),
                child: const Icon(Icons.home_outlined, color: Colors.black, size: 28),
              ),
            ),
          ),
        ],
      ),
    );
  }
}