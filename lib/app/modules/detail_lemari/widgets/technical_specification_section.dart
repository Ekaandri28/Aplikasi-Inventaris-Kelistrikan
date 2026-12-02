import 'package:flutter/material.dart';

import '../styles/detail_lemari_style.dart';

class TechnicalSpecificationSection extends StatelessWidget {
  final List specifications;

  const TechnicalSpecificationSection({
    super.key,
    required this.specifications,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0x66F0FAF8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0x99AAE0D8)),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
          childrenPadding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
          backgroundColor: Colors.white,
          collapsedBackgroundColor: const Color(0x66E6F6F4),
          shape: const RoundedRectangleBorder(),
          collapsedShape: const RoundedRectangleBorder(),
          leading: const Icon(
            Icons.tune_rounded,
            color: DetailLemariStyle.primary,
            size: 17,
          ),
          title: const Text(
            'Parameter Teknis & Spesifikasi',
            style: TextStyle(
              color: Color(0xFF334155),
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              fontFamily: 'Plus Jakarta Sans',
            ),
          ),
          iconColor: DetailLemariStyle.primary,
          collapsedIconColor: DetailLemariStyle.primary,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(10),
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(top: BorderSide(color: Color(0x66AAE0D8))),
              ),
              child: specifications.isEmpty
                  ? const Text(
                      'Spesifikasi belum tersedia.',
                      style: TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 11,
                        fontFamily: 'Plus Jakarta Sans',
                      ),
                    )
                  : Column(
                      children: specifications.map((raw) {
                        final data = Map<String, dynamic>.from(raw as Map);

                        switch (data['type']) {
                          case 'security':
                          case 'accuracy':
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: _buildValueCard(data),
                            );

                          case 'features':
                            return _buildFeaturesCard(data);

                          default:
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: _buildValueCard(data),
                            );
                        }
                      }).toList(),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildValueCard(Map<String, dynamic> data) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5F1F9)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 2),
            child: Icon(
              Icons.verified_outlined,
              color: DetailLemariStyle.primary,
              size: 16,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  data['label']?.toString().toUpperCase() ?? '-',
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.47,
                    fontFamily: 'Plus Jakarta Sans',
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  data['value']?.toString() ?? '-',
                  style: const TextStyle(
                    color: Color(0xFF1E293B),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    height: 1.5,
                    fontFamily: 'Plus Jakarta Sans',
                  ),
                ),
                if (data['secondary'] != null) ...[
                  Text(
                    data['secondary'].toString(),
                    style: const TextStyle(
                      color: Color(0xFF94A3B8),
                      fontSize: 10,
                      height: 1.5,
                      fontFamily: 'Plus Jakarta Sans',
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturesCard(Map<String, dynamic> data) {
    final features = (data['features'] as List?) ?? [];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE5F1F9)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            data['label']?.toString().toUpperCase() ?? '-',
            style: const TextStyle(
              color: Color(0xFF94A3B8),
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.47,
              fontFamily: 'Plus Jakarta Sans',
            ),
          ),
          const SizedBox(height: 8),
          ...features.map(
            (feature) => Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 5,
                    height: 5,
                    margin: const EdgeInsets.only(top: 6, right: 7),
                    decoration: const BoxDecoration(
                      color: Color(0xFF0D8A7A),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Expanded(
                    child: Text(
                      feature.toString(),
                      style: const TextStyle(
                        color: Color(0xFF334155),
                        fontSize: 11,
                        height: 1.63,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Plus Jakarta Sans',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
