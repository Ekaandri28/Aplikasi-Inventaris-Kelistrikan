import 'package:flutter/material.dart';

class InventorySummaryBadgesBar extends StatelessWidget {
  const InventorySummaryBadgesBar({
    super.key,
    required this.total,
    required this.ready,
    required this.borrowed,
    this.maintenance = 0,
  });

  final int total;
  final int ready;
  final int borrowed;
  final int maintenance;

  static const Color _titleColor = Color(0xFF1E293B);
  static const Color _subtitleColor = Color(0xFF64748B);

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text.rich(
          TextSpan(
            children: [
              const TextSpan(text: 'Total: '),
              TextSpan(
                text: '$total Unit',
                style: const TextStyle(
                  color: _titleColor,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          style: const TextStyle(
            color: _subtitleColor,
            fontFamily: 'Plus Jakarta Sans',
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        _buildBadge(
          count: ready,
          label: 'Ready',
          background: const Color(0xFFE7F7F3),
          border: const Color(0xFFA1DED5),
          foreground: const Color(0xFF0D8A7A),
        ),
        _buildBadge(
          count: borrowed,
          label: 'Dipinjam',
          background: const Color(0xFFFFF8EB),
          border: const Color(0xFFFDE1B0),
          foreground: const Color(0xFFD97706),
        ),
        if (maintenance > 0)
          _buildBadge(
            count: maintenance,
            label: 'Maintenance',
            background: const Color(0xFFFFF1F2),
            border: const Color(0xFFFECdd3),
            foreground: const Color(0xFFE11D48),
          ),
      ],
    );
  }

  Widget _buildBadge({
    required int count,
    required String label,
    required Color background,
    required Color border,
    required Color foreground,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: foreground,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            '$count $label',
            style: TextStyle(
              color: foreground,
              fontFamily: 'Plus Jakarta Sans',
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
