import 'package:flutter/material.dart';

Widget accountCard({
  required String label,
  required String amount,
  required String tag,
  required Color dotColor,
  required Color amountColor,
  required Color tagColor,
  required Color bg,
  required Color borderColor,
}) {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: borderColor, width: 1.4),
      boxShadow: [
        BoxShadow(
          color: borderColor.withOpacity(0.12),
          blurRadius: 10,
          offset: const Offset(0, 3),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 9,
              height: 9,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 7),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: Color(0xFF37474F),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          amount,
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w900,
            color: amountColor,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          tag,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: tagColor,
            letterSpacing: 0.8,
          ),
        ),
      ],
    ),
  );
}
