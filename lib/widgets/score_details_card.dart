import 'package:flutter/material.dart';
import '../utils/analyzer.dart';
import 'glass_card.dart';

class ScoreDetailsCard extends StatelessWidget {
  final AnalysisResult result;

  const ScoreDetailsCard({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.list_alt, color: Colors.purpleAccent, size: 24),
              const SizedBox(width: 12),
              Text(
                'スコアの詳細',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildOptionDetails(
            context,
            result.option1,
            result.details1,
            Colors.purpleAccent.withValues(alpha: 0.2),
          ),
          const SizedBox(height: 20),
          const Divider(color: Colors.white24, height: 1),
          const SizedBox(height: 20),
          _buildOptionDetails(
            context,
            result.option2,
            result.details2,
            Colors.blueAccent.withValues(alpha: 0.2),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionDetails(
    BuildContext context,
    String optionName,
    List<ScoreDetail> details,
    Color headerColor,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: headerColor,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            optionName,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (details.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              'スコア対象のキーワードは見つかりませんでした',
              style: TextStyle(color: Colors.white54, fontSize: 13),
            ),
          )
        else
          ...details.map((detail) => _buildDetailItem(detail)),
      ],
    );
  }

  Widget _buildDetailItem(ScoreDetail detail) {
    final isPositive = detail.point > 0;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: isPositive
                  ? Colors.green.withValues(alpha: 0.2)
                  : Colors.red.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                color: isPositive
                    ? Colors.greenAccent.withValues(alpha: 0.3)
                    : Colors.redAccent.withValues(alpha: 0.3),
              ),
            ),
            child: Text(
              '${isPositive ? '+' : ''}${detail.point}',
              style: TextStyle(
                color: isPositive ? Colors.greenAccent : Colors.redAccent,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: const TextStyle(color: Colors.white, fontSize: 14),
                children: [
                  TextSpan(
                    text: '「${detail.reason}」',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const TextSpan(text: 'が含まれています: '),
                  TextSpan(
                    text: detail.lineContent,
                    style: const TextStyle(color: Colors.white70),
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
