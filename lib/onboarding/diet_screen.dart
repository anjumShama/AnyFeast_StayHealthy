import 'package:flutter/material.dart';
import 'preview_screen.dart';
import '../widgets/gradient_background.dart';
import '../widgets/primary_button.dart';

class DietScreen extends StatefulWidget {
  const DietScreen({super.key});

  @override
  State<DietScreen> createState() => _DietScreenState();
}

class _DietScreenState extends State<DietScreen> {
  final diets = [
    {"name": "Vegetarian", "icon": Icons.eco},
    {"name": "Vegan", "icon": Icons.spa},
    {"name": "Non-Veg", "icon": Icons.restaurant},
    {"name": "No Preference", "icon": Icons.check_circle},
  ];

  String selected = "Vegetarian";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Diet Preference")),
      body: GradientBackground(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ...diets.map((diet) {
                final isSelected = selected == diet["name"];
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF2ECC71).withOpacity(0.15)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF2ECC71)
                          : Colors.grey.shade300,
                    ),
                  ),
                  child: ListTile(
                    leading: Icon(
                      diet["icon"] as IconData,
                      color: const Color(0xFF2ECC71),
                    ),
                    title: Text(diet["name"] as String),
                    onTap: () {
                      setState(() => selected = diet["name"] as String);
                    },
                  ),
                );
              }),
              const Spacer(),
              PrimaryButton(
                text: "Continue",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PreviewScreen(),
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
