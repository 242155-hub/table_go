import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class RatingScreen extends StatefulWidget {
  const RatingScreen({super.key});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen>
    with SingleTickerProviderStateMixin {
  int rating = 0;
  final commentController = TextEditingController();

  late AnimationController controller;
  late Animation<double> scale;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );

    scale = CurvedAnimation(parent: controller, curve: Curves.elasticOut);
    controller.forward();
  }

  @override
  void dispose() {
    controller.dispose();
    commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Rating')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ScaleTransition(
            scale: scale,
            child: Container(
              height: 110,
              width: 110,
              margin: const EdgeInsets.symmetric(horizontal: 105),
              decoration: BoxDecoration(
                gradient: AppColors.gradient,
                borderRadius: BorderRadius.circular(38),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.25),
                    blurRadius: 24,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              child: const Icon(
                Icons.star_rounded,
                color: Colors.white,
                size: 64,
              ),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            'How was your experience?',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w900,
              color: AppColors.text,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Your feedback helps restaurants improve their service.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.muted, height: 1.5),
          ),

          const SizedBox(height: 28),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              final starNumber = index + 1;

              return GestureDetector(
                onTap: () {
                  setState(() => rating = starNumber);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  child: Icon(
                    starNumber <= rating
                        ? Icons.star_rounded
                        : Icons.star_border_rounded,
                    size: 42,
                    color: starNumber <= rating
                        ? AppColors.warning
                        : AppColors.muted,
                  ),
                ),
              );
            }),
          ),

          const SizedBox(height: 28),

          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: AppColors.border),
            ),
            child: TextField(
              controller: commentController,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Write your feedback',
                prefixIcon: Icon(Icons.edit_note_rounded),
              ),
            ),
          ),

          const SizedBox(height: 30),

          ElevatedButton(
            onPressed: rating == 0
                ? null
                : () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Thank you for your rating!'),
                  behavior: SnackBarBehavior.floating,
                ),
              );

              Navigator.pop(context);
            },
            child: const Text('Submit Rating'),
          ),
        ],
      ),
    );
  }
}