import 'package:flutter/material.dart';
import '../utils/analyzer.dart';
import 'glass_card.dart';

class ResultCard extends StatefulWidget {
  final AnalysisResult result;

  const ResultCard({super.key, required this.result});

  @override
  State<ResultCard> createState() => _ResultCardState();
}

class _ResultCardState extends State<ResultCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: GlassCard(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              // タイトル
              Text(
                '分析結果',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 24),

              // 選択肢1のスコア
              _buildScoreRow(
                context,
                widget.result.option1,
                widget.result.score1,
                widget.result.recommendation == widget.result.option1,
              ),
              const SizedBox(height: 16),

              // 選択肢2のスコア
              _buildScoreRow(
                context,
                widget.result.option2,
                widget.result.score2,
                widget.result.recommendation == widget.result.option2,
              ),
              const SizedBox(height: 24),

              // 推奨結果
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: widget.result.isTie
                        ? [
                            Colors.orange.withValues(alpha: 0.3),
                            Colors.deepOrange.withValues(alpha: 0.3),
                          ]
                        : [
                            Colors.green.withValues(alpha: 0.3),
                            Colors.teal.withValues(alpha: 0.3),
                          ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.3),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      widget.result.isTie ? Icons.balance : Icons.check_circle,
                      color: Colors.white,
                      size: 28,
                    ),
                    const SizedBox(width: 12),
                    Flexible(
                      child: Text(
                        widget.result.resultMessage,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildScoreRow(
    BuildContext context,
    String option,
    int score,
    bool isRecommended,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isRecommended
            ? Colors.green.withValues(alpha: 0.2)
            : Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isRecommended
              ? Colors.greenAccent.withValues(alpha: 0.5)
              : Colors.white.withValues(alpha: 0.1),
          width: isRecommended ? 2 : 1,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              option,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isRecommended ? FontWeight.bold : FontWeight.normal,
                color: Colors.white,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: _getScoreColor(score),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'スコア: ${score > 0 ? '+' : ''}$score',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getScoreColor(int score) {
    if (score > 0) {
      return Colors.green.withValues(alpha: 0.6);
    } else if (score < 0) {
      return Colors.red.withValues(alpha: 0.6);
    } else {
      return Colors.grey.withValues(alpha: 0.6);
    }
  }
}
