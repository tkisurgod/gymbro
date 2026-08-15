import 'package:flutter/material.dart';
import 'package:gymbro_classrun/configs/colors.dart';
import 'package:gymbro_classrun/data/gym_class.dart';

/// A reusable card that displays a single [GymClass].
///
/// [trailing] lets each screen drop in its own action (Book / Cancel / a
/// completed check) so the layout stays consistent across tabs.
class ClassCard extends StatelessWidget {
  final GymClass gymClass;
  final Widget? trailing;
  final bool darkMode;

  const ClassCard({super.key, required this.gymClass, this.trailing, this.darkMode = false});

  @override
  Widget build(BuildContext context) {
    final isDark = darkMode || Theme.of(context).brightness == Brightness.dark;
    final titleColor = isDark ? Colors.white : secondaryColor;
    final subtitleColor = isDark ? Colors.white70 : Colors.grey[600];

    return Card(
      elevation: 2,
      color: isDark ? const Color(0xFF2A2A2A) : null,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: isDark
                  ? Colors.white.withAlpha(20)
                  : primaryColor.withValues(alpha: 0.15),
              child: Icon(gymClass.icon, color: primaryColor, size: 28),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    gymClass.name,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: titleColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    gymClass.trainer,
                    style: TextStyle(color: subtitleColor, fontSize: 13),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 12,
                    runSpacing: 4,
                    children: [
                      _MetaChip(
                        icon: Icons.schedule,
                        label: gymClass.time,
                      ),
                      _MetaChip(
                        icon: Icons.timelapse,
                        label: "${gymClass.durationMins} min",
                      ),
                      _MetaChip(
                        icon: Icons.local_fire_department,
                        label: "${gymClass.calories} cal",
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (trailing != null) ...[const SizedBox(width: 8), trailing!],
          ],
        ),
      ),
    );
  }
}

class _MetaChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MetaChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: isDark ? Colors.white70 : Colors.grey[600]),
        const SizedBox(width: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isDark ? Colors.white70 : Colors.grey[700],
          ),
        ),
      ],
    );
  }
}
