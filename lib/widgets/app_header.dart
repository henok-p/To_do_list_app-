import 'package:flutter/material.dart';

class AppHeader extends StatelessWidget {
  const AppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.checklist_rounded,
                  color: Colors.white, size: 22),
            ),
            const SizedBox(width: 12),
            const Text('daylist',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
          ],
        ),
        const Text('DAILY PLANNER',
            style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.w600, letterSpacing: 0.5)),
      ],
    );
  }
}
