class DecisionAnalyzer {
  static AnalysisResult analyze(
    String option1,
    String reason1,
    String option2,
    String reason2,
  ) {
    final result1 = _analyzeText(reason1);
    final result2 = _analyzeText(reason2);

    return AnalysisResult(
      option1: option1,
      option2: option2,
      score1: result1.score,
      score2: result2.score,
      details1: result1.details,
      details2: result2.details,
      recommendation: result1.score > result2.score
          ? option1
          : (result2.score > result1.score ? option2 : null),
    );
  }

  static _AnalysisInternalResult _analyzeText(String text) {
    if (text.trim().isEmpty) return const _AnalysisInternalResult(0, []);

    final lines = text.split('\n');
    int positiveCount = 0;
    int negativeCount = 0;
    final details = <ScoreDetail>[];

    // ポジティブキーワード
    final positiveKeywords = [
      '安い',
      'しやすい',
      '楽',
      'できる',
      'いい',
      '良い',
      '便利',
      '簡単',
      '快適',
      '効率',
      '最適',
      '優れ',
      '高性能',
      '軽い',
      '速い',
      'おすすめ',
      '人気',
      '評判',
      '満足',
      '豊富',
      '広い',
      '綺麗',
      'きれい',
      '安心',
      '納得',
    ];

    // ネガティブキーワード
    final negativeKeywords = [
      '高い',
      'できない',
      'かも',
      '難しい',
      '悪い',
      '不便',
      '複雑',
      '重い',
      '遅い',
      '問題',
      '欠点',
      'デメリット',
      '不満',
      '微妙',
      '心配',
      '懸念',
      '狭い',
      '汚い',
      '不安',
    ];

    for (final line in lines) {
      final trimmedLine = line.trim();

      // 箇条書き（・で始まる行）のみを分析
      if (trimmedLine.startsWith('・') || trimmedLine.startsWith('•')) {
        String? matchedPositive;
        String? matchedNegative;

        // ポジティブキーワードチェック
        for (final keyword in positiveKeywords) {
          if (trimmedLine.contains(keyword)) {
            matchedPositive = keyword;
            break;
          }
        }

        // ネガティブキーワードチェック
        for (final keyword in negativeKeywords) {
          if (trimmedLine.contains(keyword)) {
            matchedNegative = keyword;
            break;
          }
        }

        // スコア計算（ポジティブのみ、ネガティブのみ、または中立）
        if (matchedPositive != null && matchedNegative == null) {
          positiveCount++;
          details.add(
            ScoreDetail(
              reason: matchedPositive,
              point: 1,
              lineContent: trimmedLine.substring(1).trim(),
            ),
          );
        } else if (matchedNegative != null && matchedPositive == null) {
          negativeCount++;
          details.add(
            ScoreDetail(
              reason: matchedNegative,
              point: -1,
              lineContent: trimmedLine.substring(1).trim(),
            ),
          );
        }
        // 両方含む場合や中立の場合はカウントしない
      }
    }

    return _AnalysisInternalResult(positiveCount - negativeCount, details);
  }
}

class _AnalysisInternalResult {
  final int score;
  final List<ScoreDetail> details;

  const _AnalysisInternalResult(this.score, this.details);
}

class ScoreDetail {
  final String reason; // キーワード
  final int point; // +1 or -1
  final String lineContent; // 箇条書きの内容

  ScoreDetail({
    required this.reason,
    required this.point,
    required this.lineContent,
  });
}

class AnalysisResult {
  final String option1;
  final String option2;
  final int score1;
  final int score2;
  final List<ScoreDetail> details1;
  final List<ScoreDetail> details2;
  final String? recommendation;

  AnalysisResult({
    required this.option1,
    required this.option2,
    required this.score1,
    required this.score2,
    required this.details1,
    required this.details2,
    this.recommendation,
  });

  bool get isTie => score1 == score2;

  String get resultMessage {
    if (isTie) {
      return 'どちらも同じスコアです';
    }
    return '「$recommendation」がおすすめです';
  }
}
