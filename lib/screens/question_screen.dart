import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/custom_layout.dart';
import 'output_screen.dart';

class QuestionScreen extends StatefulWidget {
  final bool isWithPrice; // true = ke Output 2 (ada harga), false = ke Output 1 (hanya kerusakan)

  const QuestionScreen({super.key, required this.isWithPrice});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  String selectedKategori = 'RAM';
  final List<String> _options = ['Tidak Yakin', 'Kurang Yakin', 'Yakin', 'Sangat Yakin'];
  final Map<int, String> _answers = {};

  final List<String> _questions = [
    '1. Lorem ipsum, abc?',
    '2. Lorem ipsum, abc?',
    '3. Lorem ipsum, abc?',
    '4. Lorem ipsum, abc?',
  ];

  @override
  Widget build(BuildContext context) {
    return CustomLayout(
      showBackButton: true,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Kategori', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(color: AppColors.greyField, borderRadius: BorderRadius.circular(4)),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedKategori,
                  isExpanded: true,
                  items: ['RAM', 'SSD', 'HDD', 'VGA', 'PSU', 'Prosesor', 'Motherboard', 'Casing PC']
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (val) => setState(() => selectedKategori = val!),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Kotak daftar pertanyaan
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: List.generate(_questions.length, (qIndex) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(_questions[qIndex], style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                        const SizedBox(height: 4),
                        Wrap(
                          spacing: 8,
                          children: _options.map((opt) {
                            return SizedBox(
                              width: 135,
                              height: 30,
                              child: Row(
                                children: [
                                  Radio<String>(
                                    value: opt,
                                    groupValue: _answers[qIndex],
                                    visualDensity: VisualDensity.compact,
                                    onChanged: (val) => setState(() => _answers[qIndex] = val!),
                                  ),
                                  Expanded(child: Text(opt, style: const TextStyle(fontSize: 11))),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ),

            const SizedBox(height: 24),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.accentYellow,
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OutputScreen(showPrice: widget.isWithPrice),
                    ),
                  );
                },
                label: const Text('Next', style: TextStyle(fontWeight: FontWeight.bold)),
                icon: const Icon(Icons.arrow_forward, size: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}