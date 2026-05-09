import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/auth_header.dart';

class RegistrationPhase3 extends StatelessWidget {
  const RegistrationPhase3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SecurityTopBar(
              waveTitle: "Welcome, Tuan!",
              showLogo: false,
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(30, 20, 30, 0),
              child: Text(
                "Please finish your profile so that\nTravelers can find you easily!",
                style: TextStyle(
                  fontSize: 16,
                  color: ThemePalette.textPrimary,
                  height: 1.5,
                ),
              ),
            ),
            const SizedBox(height: 30),
            _drawStepsBar(2), // Step 2 out of 2
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Icon aligned to left as requested for consistency
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: ThemePalette.primary,
                        width: 1.5,
                      ),
                      color: Colors.white,
                    ),
                    child: const Icon(
                      Icons.person_outline,
                      size: 40,
                      color: ThemePalette.primary,
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    "Set Fee",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: ThemePalette.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "The price unit is US \$/hour",
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  const SizedBox(height: 20),
                  _buildFeeTable(),
                  const SizedBox(height: 35),
                  const Text(
                    "Set Available Time",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: ThemePalette.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 5),
                  const Text(
                    "The time you can work on Fellow4U as a Guide",
                    style: TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                  const SizedBox(height: 20),
                  _selectDateComponent(),
                  const SizedBox(height: 25),
                  Row(
                    children: [
                      Expanded(child: _pickTimeComponent("From", "09:00 AM")),
                      const SizedBox(width: 20),
                      Expanded(child: _pickTimeComponent("To", "05:00 PM")),
                    ],
                  ),
                  const SizedBox(height: 15),
                  TextButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add, color: ThemePalette.primary, size: 20),
                    label: const Text(
                      "Add Another Time",
                      style: TextStyle(
                        color: ThemePalette.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      alignment: Alignment.centerLeft,
                    ),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).popUntil((route) => route.isFirst);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ThemePalette.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        "FINISH",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawStepsBar(int step) {
    bool isStep1Done = step >= 1;
    bool isStep2Done = step >= 2;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 50),
      child: Row(
        children: [
          _createPhaseIndicator("Background Info", isStep1Done),
          Expanded(
            child: Container(
              height: 1,
              color: isStep2Done ? ThemePalette.primary : Colors.grey[300],
            ),
          ),
          _createPhaseIndicator("Fee & Time", isStep2Done),
        ],
      ),
    );
  }

  Widget _createPhaseIndicator(String label, bool isDone) {
    return Column(
      children: [
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(
              color: isDone ? ThemePalette.primary : Colors.grey[300]!,
              width: 1.5,
            ),
          ),
          child: Center(
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isDone ? ThemePalette.primary : Colors.grey[300]!,
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isDone ? ThemePalette.primary : Colors.grey,
            fontWeight: isDone ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildFeeTable() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[200]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _buildFeeRow("1 - 3 Travelers", isFirst: true),
          _buildFeeRow("4 - 6 Travelers"),
          _buildFeeRow("7 - 9 Travelers"),
          _buildFeeRow("10 - 14 Travelers", isLast: true),
        ],
      ),
    );
  }

  Widget _buildFeeRow(String label, {bool isFirst = false, bool isLast = false}) {
    return Container(
      decoration: BoxDecoration(
        border: Border(bottom: isLast ? BorderSide.none : BorderSide(color: Colors.grey[200]!)),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(border: Border(right: BorderSide(color: Colors.grey[200]!))),
              child: Text(label, style: const TextStyle(fontSize: 13, color: Colors.black87)),
            ),
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: "Input the fee",
                  hintStyle: TextStyle(color: Colors.grey, fontSize: 12),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _selectDateComponent() {
    List<String> days = ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday"];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: days.map((day) {
          bool isSelected = day == "Monday";
          return Container(
            margin: const EdgeInsets.only(right: 10),
            child: ChoiceChip(
              label: Text(day),
              selected: isSelected,
              onSelected: (val) {},
              selectedColor: ThemePalette.primary,
              labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.grey, fontSize: 12),
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
                side: BorderSide(color: isSelected ? ThemePalette.primary : Colors.grey[200]!),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _pickTimeComponent(String label, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
           children: [
             const Icon(Icons.access_time, size: 16, color: Colors.grey),
             const SizedBox(width: 8),
             Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
           ],
        ),
        const TextField(
          decoration: InputDecoration(
            hintText: "09:00 AM",
            hintStyle: TextStyle(color: Colors.grey, fontSize: 13),
            enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.grey)),
            focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: ThemePalette.primary)),
          ),
        ),
      ],
    );
  }
}
