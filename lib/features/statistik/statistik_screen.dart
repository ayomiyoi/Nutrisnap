import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class StatistikScreen extends StatefulWidget {
  const StatistikScreen({super.key});

  @override
  State<StatistikScreen> createState() => _StatistikScreenState();
}

class _StatistikScreenState extends State<StatistikScreen> {
  int _selectedPeriod = 0; // 0=Minggu, 1=Bulan, 2=Tahun
  static const _periods = ['Minggu', 'Bulan', 'Tahun'];

  // Mock Data
  static const _weeklyData = [
    (day: 'Sen', cal: 1820),
    (day: 'Sel', cal: 1650),
    (day: 'Rab', cal: 1920),
    (day: 'Kam', cal: 1740),
    (day: 'Jum', cal: 1580),
    (day: 'Sab', cal: 2130),
    (day: 'Min', cal: 1350),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              _buildSummarySection(),
              const SizedBox(height: 24),
              _buildChartSection(),
              const SizedBox(height: 24),
              _buildMacroSection(),
              const SizedBox(height: 24),
              _buildInsightSection(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  // ── Section Builders ───────────────────────────────────────────────────────

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'LAPORAN',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: AppColors.textMuted,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Analisis Nutrisi',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 20),
          _buildPeriodSelector(),
        ],
      ),
    );
  }

  Widget _buildPeriodSelector() {
    return Container(
      height: 42,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceGrey,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: List.generate(_periods.length, (index) {
          final isSelected = _selectedPeriod == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedPeriod = index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: isSelected
                      ? [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          )
                        ]
                      : [],
                ),
                alignment: Alignment.center,
                child: Text(
                  _periods[index],
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : AppColors.textMuted,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildSummarySection() {
    return SizedBox(
      height: 120,
      child: ListView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 18),
        children: const [
          _SummaryCard(
            label: 'Rata-rata Kalori',
            value: '1.745',
            unit: 'kkal',
            icon: Icons.local_fire_department_rounded,
            iconColor: AppColors.accent,
            bgColor: AppColors.accentLight,
            trend: '+2.3%',
          ),
          SizedBox(width: 12),
          _SummaryCard(
            label: 'Capaian Target',
            value: '85',
            unit: '%',
            icon: Icons.track_changes_rounded,
            iconColor: AppColors.primary,
            bgColor: AppColors.primarySplash,
            trend: '+5%',
          ),
          SizedBox(width: 12),
          _SummaryCard(
            label: 'Hari Aktif',
            value: '6',
            unit: '/ 7',
            icon: Icons.calendar_today_rounded,
            iconColor: Color(0xFF7B61FF),
            bgColor: Color(0xFFF0EEFF),
            trend: 'Stabil',
          ),
        ],
      ),
    );
  }

  Widget _buildChartSection() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Kalori Harian',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              _buildBadge('Minggu Ini'),
            ],
          ),
          const SizedBox(height: 20),
          _buildBarChart(),
          const SizedBox(height: 20),
          const _ChartLegend(),
        ],
      ),
    );
  }

  Widget _buildBarChart() {
    const double maxChartHeight = 100.0;
    const int targetCal = 1800;
    final today = _weeklyData.last.day;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: _weeklyData.map((data) {
        final barHeight = (data.cal / 2200 * maxChartHeight).clamp(10.0, maxChartHeight);
        final isToday = data.day == today;
        final isOverTarget = data.cal > targetCal;

        return Column(
          children: [
            if (isToday) _buildTooltip(data.cal.toString()),
            Container(
              width: 28,
              height: barHeight,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                gradient: _getBarGradient(isToday, isOverTarget),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              data.day,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isToday ? FontWeight.bold : FontWeight.normal,
                color: isToday ? AppColors.primary : AppColors.textMuted,
              ),
            ),
          ],
        );
      }).toList(),
    );
  }

  Widget _buildMacroSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          child: Text(
            'Komposisi Makro',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 95,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            children: const [
              _MacroCard(label: 'Protein', value: '42g', target: '60g', percent: 0.7, color: Colors.blue),
              SizedBox(width: 12),
              _MacroCard(label: 'Karbohidrat', value: '150g', target: '300g', percent: 0.5, color: Colors.orange),
              SizedBox(width: 12),
              _MacroCard(label: 'Lemak', value: '50g', target: '55g', percent: 0.9, color: Colors.red),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInsightSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text('Insight Minggu Ini', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          _InsightTile(
            icon: Icons.emoji_events_rounded,
            color: Colors.amber,
            title: 'Konsistensi Bagus!',
            message: 'Kamu mencapai target kalori 5 dari 7 hari minggu ini.',
          ),
        ],
      ),
    );
  }

  // ── Helper Widgets ─────────────────────────────────────────────────────────

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(24),
      boxShadow: [
        BoxShadow(
          color: AppColors.cardShadow.withOpacity(0.05),
          blurRadius: 15,
          offset: const Offset(0, 5),
        )
      ],
    );
  }

  Widget _buildBadge(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primarySplash,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.primary),
      ),
    );
  }

  Widget _buildTooltip(String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(6)),
      child: Text(text, style: const TextStyle(fontSize: 9, color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }

  LinearGradient _getBarGradient(bool isToday, bool isOver) {
    if (isToday) {
      return const LinearGradient(colors: [Color(0xFF43A047), Color(0xFF66BB6A)], begin: Alignment.topCenter, end: Alignment.bottomCenter);
    }
    return LinearGradient(
      colors: [
        isOver ? AppColors.accent : AppColors.primaryLight,
        isOver ? AppColors.accent.withOpacity(0.5) : AppColors.primarySplash,
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );
  }
}

// ── Sub-Components ───────────────────────────────────────────────────────────

class _SummaryCard extends StatelessWidget {
  final String label, value, unit, trend;
  final IconData icon;
  final Color iconColor, bgColor;

  const _SummaryCard({
    required this.label,
    required this.value,
    required this.unit,
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.trend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 155,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.surfaceGrey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(10)),
                child: Icon(icon, color: iconColor, size: 18),
              ),
              Text(trend, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.primary)),
            ],
          ),
          const Spacer(),
          Text(value + unit, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
        ],
      ),
    );
  }
}

class _MacroCard extends StatelessWidget {
  final String label, value, target;
  final double percent;
  final Color color;

  const _MacroCard({
    required this.label,
    required this.value,
    required this.target,
    required this.percent,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150, // Sedikit diperlebar agar lebih lega
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.surfaceGrey),
      ),
      child: Row(
        children: [
          _DonutChart(percent: percent, color: color),
          const SizedBox(width: 10),
          // FIX: Gunakan Expanded agar teks "Karbohidrat" tidak overflow dan bisa wrap
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, overflow: TextOverflow.ellipsis),
                ),
                Text(
                  value,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: color),
                ),
                Text(
                  '/ $target',
                  style: const TextStyle(fontSize: 10, color: AppColors.textMuted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DonutChart extends StatelessWidget {
  final double percent;
  final Color color;
  const _DonutChart({required this.percent, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44,
      height: 44,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: percent,
            strokeWidth: 5,
            backgroundColor: color.withOpacity(0.1),
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
          Text('${(percent * 100).toInt()}%', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }
}

class _ChartLegend extends StatelessWidget {
  const _ChartLegend();
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _dot(AppColors.primary, 'Hari ini'),
        const SizedBox(width: 16),
        _dot(AppColors.primaryLight, 'Normal'),
        const SizedBox(width: 16),
        _dot(AppColors.accent, 'Berlebih'),
      ],
    );
  }

  Widget _dot(Color color, String label) => Row(
        children: [
          Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textMuted)),
        ],
      );
}

class _InsightTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title, message;

  const _InsightTile({required this.icon, required this.color, required this.title, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.surfaceGrey),
      ),
      child: Row(
        children: [
          CircleAvatar(backgroundColor: color.withOpacity(0.1), child: Icon(icon, color: color, size: 20)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 2),
                Text(message, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}