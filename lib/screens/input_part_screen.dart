import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/custom_layout.dart';
import 'question_screen.dart';

class InputPartScreen extends StatefulWidget {
  const InputPartScreen({super.key});

  @override
  State<InputPartScreen> createState() => _InputPartScreenState();
}

class _InputPartScreenState extends State<InputPartScreen> {
  String? selectedKategori = 'RAM';
  String? selectedMerek = 'Corsair';
  String? selectedSeri = 'Vengeance LPX';
  String? selectedTahun = '2022';
  String? selectedBulan = 'Januari';

  @override
  Widget build(BuildContext context) {
    return CustomLayout(
      showBackButton: true,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel('Kategori'),
            _buildDropdown(['RAM', 'SSD', 'HDD', 'VGA', 'PSU', 'Prosesor', 'Motherboard', 'Casing PC'],
                selectedKategori, (val) => setState(() => selectedKategori = val)),

            _buildLabel('Merek'),
            _buildDropdown(['Corsair', 'Kingston', 'ASUS', 'Gigabyte', 'Lainnya'],
                selectedMerek, (val) => setState(() => selectedMerek = val)),

            _buildLabel('Merek Lainnya'),
            _buildTextField(),

            _buildLabel('Seri Komponen'),
            _buildDropdown(['Vengeance LPX', 'ROG Strix', 'EVO 970', 'Lainnya'],
                selectedSeri, (val) => setState(() => selectedSeri = val)),

            _buildLabel('Seri Lainnya'),
            _buildTextField(),

            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Tahun'),
                      _buildDropdown(['2020', '2021', '2022', '2023', '2024', '2025'],
                          selectedTahun, (val) => setState(() => selectedTahun = val)),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('Bulan'),
                      _buildDropdown(['Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni'],
                          selectedBulan, (val) => setState(() => selectedBulan = val)),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),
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
                    MaterialPageRoute(builder: (_) => const QuestionScreen(isWithPrice: true)),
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

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 6),
      child: Text(text, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
    );
  }

  Widget _buildDropdown(List<String> items, String? value, ValueChanged<String?> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: AppColors.greyField,
        borderRadius: BorderRadius.circular(4),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildTextField() {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.greyField,
        borderRadius: BorderRadius.circular(4),
      ),
      child: const TextField(
        decoration: InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 12),
        ),
      ),
    );
  }
}