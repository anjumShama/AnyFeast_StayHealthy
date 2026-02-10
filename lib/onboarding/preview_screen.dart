import 'package:flutter/material.dart';
import 'login_screen.dart';
import '../widgets/gradient_background.dart';
import '../widgets/primary_button.dart';

class PreviewScreen extends StatelessWidget {
  const PreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final meals = [
      {
        "title": "Breakfast",
        "desc": "Oats, fruits & nuts",
        "image":
            "https://images.unsplash.com/photo-1490645935967-10de6ba17061?auto=format&fit=crop&w=800&q=60",
      },
      {
        "title": "Lunch",
        "desc": "Rice, dal & vegetables",
        "image":
            "https://images.unsplash.com/photo-1628294895950-9805252327bc?auto=format&fit=crop&w=800&q=60",
      },
      {
        "title": "Dinner",
        "desc": "Roti & mixed vegetables",
        "image":
            "https://images.unsplash.com/photo-1600891964599-f61ba0e24092?auto=format&fit=crop&w=800&q=60",
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Your AI Meal Plan")),
      body: GradientBackground(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ...meals.map((meal) {
                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.horizontal(
                          left: Radius.circular(16),
                        ),
                        child: Image.network(
                          meal["image"]!,
                          width: 110,
                          height: 90,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 110,
                              height: 90,
                              color: Colors.grey.shade200,
                              child: const Icon(Icons.fastfood),
                            );
                          },
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                meal["title"]!,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(meal["desc"]!),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const Spacer(),
              PrimaryButton(
                text: "Save My Plan",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const LoginScreen(),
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
