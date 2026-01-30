import 'package:flutter/material.dart';
import 'widgets/glass_card.dart';
import 'widgets/result_card.dart';
import 'widgets/score_details_card.dart';
import 'utils/analyzer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '2択分析アプリ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.purple,
        scaffoldBackgroundColor: const Color(0xFF0A0E27),
        useMaterial3: true,
      ),
      home: const DecisionAnalyzerPage(),
    );
  }
}

class DecisionAnalyzerPage extends StatefulWidget {
  const DecisionAnalyzerPage({super.key});

  @override
  State<DecisionAnalyzerPage> createState() => _DecisionAnalyzerPageState();
}

class _DecisionAnalyzerPageState extends State<DecisionAnalyzerPage> {
  final _option1Controller = TextEditingController();
  final _option2Controller = TextEditingController();
  final _reason1Controller = TextEditingController();
  final _reason2Controller = TextEditingController();

  AnalysisResult? _result;
  bool _isAnalyzing = false;

  @override
  void dispose() {
    _option1Controller.dispose();
    _option2Controller.dispose();
    _reason1Controller.dispose();
    _reason2Controller.dispose();
    super.dispose();
  }

  bool get _isFormValid {
    return _option1Controller.text.trim().isNotEmpty &&
        _option2Controller.text.trim().isNotEmpty &&
        _reason1Controller.text.trim().isNotEmpty &&
        _reason2Controller.text.trim().isNotEmpty;
  }

  void _analyze() {
    if (!_isFormValid) return;

    setState(() {
      _isAnalyzing = true;
    });

    // アニメーション効果のための遅延
    Future.delayed(const Duration(milliseconds: 500), () {
      final result = DecisionAnalyzer.analyze(
        _option1Controller.text.trim(),
        _reason1Controller.text.trim(),
        _option2Controller.text.trim(),
        _reason2Controller.text.trim(),
      );

      setState(() {
        _result = result;
        _isAnalyzing = false;
      });
    });
  }

  void _reset() {
    setState(() {
      _option1Controller.clear();
      _option2Controller.clear();
      _reason1Controller.clear();
      _reason2Controller.clear();
      _result = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF1A1A2E),
              const Color(0xFF16213E),
              const Color(0xFF0F3460),
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // ヘッダー
                Text(
                  '2択分析アプリ',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  '2つの選択肢を比較して最適解を見つけよう',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withValues(alpha: 0.7),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // 選択肢入力セクション
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '選択肢を入力',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 20),

                      // 選択肢1
                      _buildTextField(
                        controller: _option1Controller,
                        label: '選択肢 1',
                        hint: '例: イヤホンを買う',
                        icon: Icons.looks_one,
                      ),
                      const SizedBox(height: 16),

                      // 選択肢2
                      _buildTextField(
                        controller: _option2Controller,
                        label: '選択肢 2',
                        hint: '例: ヘッドホンを買う',
                        icon: Icons.looks_two,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // 理由入力セクション
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '理由を入力（箇条書き推奨）',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '「・」で始まる箇条書きで良い点・悪い点を入力してください',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withValues(alpha: 0.6),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // 理由1
                      _buildTextField(
                        controller: _reason1Controller,
                        label: '選択肢 1 の理由',
                        hint: '例:\n・比較的安い\n・取り回しがしやすい\n・持ち運びが楽',
                        icon: Icons.notes,
                        maxLines: 6,
                      ),
                      const SizedBox(height: 16),

                      // 理由2
                      _buildTextField(
                        controller: _reason2Controller,
                        label: '選択肢 2 の理由',
                        hint: '例:\n・音を遮断できる\n・音質がいい\n・値段が高い',
                        icon: Icons.notes,
                        maxLines: 6,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),

                // 分析ボタン
                ElevatedButton(
                  onPressed: _isFormValid && !_isAnalyzing ? _analyze : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 8,
                    shadowColor: Colors.purple.withValues(alpha: 0.5),
                  ),
                  child: _isAnalyzing
                      ? const SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.analytics, size: 24),
                            SizedBox(width: 8),
                            Text(
                              '分析する',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                ),

                // 結果表示
                if (_result != null) ...[
                  const SizedBox(height: 24),
                  ResultCard(result: _result!),
                  const SizedBox(height: 16),
                  ScoreDetailsCard(result: _result!),
                  const SizedBox(height: 16),

                  // リセットボタン
                  OutlinedButton(
                    onPressed: _reset,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white, width: 2),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.refresh, size: 24),
                        SizedBox(width: 8),
                        Text(
                          'リセット',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: Colors.white.withValues(alpha: 0.8)),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white.withValues(alpha: 0.9),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          maxLines: maxLines,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: Colors.white.withValues(alpha: 0.3),
              fontSize: 14,
            ),
            filled: true,
            fillColor: Colors.white.withValues(alpha: 0.05),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Colors.white.withValues(alpha: 0.2),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Colors.white.withValues(alpha: 0.2),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Colors.purpleAccent,
                width: 2,
              ),
            ),
            contentPadding: const EdgeInsets.all(16),
          ),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }
}
