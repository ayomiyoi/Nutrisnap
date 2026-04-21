import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/models/models.dart';

class NutrisiScreen extends StatelessWidget {
  const NutrisiScreen({super.key});

  static const List<NutrientData> _nutrients = [
    NutrientData(label: 'Protein',      progress: 0.70, detail: '42g / 60g',      color: Color(0xFF42A5F5), icon: Icons.fitness_center_rounded),
    NutrientData(label: 'Karbohidrat',  progress: 0.50, detail: '150g / 300g',    color: Color(0xFFFFC107), icon: Icons.grain_rounded),
    NutrientData(label: 'Lemak',        progress: 0.90, detail: '50g / 55g',       color: Color(0xFFFF7043), icon: Icons.water_drop_rounded),
    NutrientData(label: 'Natrium',      progress: 0.30, detail: '600mg / 2000mg', color: Color(0xFFAB47BC), icon: Icons.science_rounded),
    NutrientData(label: 'Serat',        progress: 0.55, detail: '14g / 25g',       color: Color(0xFF4CAF50), icon: Icons.eco_rounded),
    NutrientData(label: 'Vitamin C',    progress: 0.40, detail: '36mg / 90mg',    color: Color(0xFFFFB300), icon: Icons.wb_sunny_rounded),
  ];

  static const _meals = [
    (time: 'Sarapan',  cal: 420, icon: '🌅', items: 'Oatmeal + Buah'),
    (time: 'Makan Siang', cal: 680, icon: '☀️', items: 'Nasi + Ayam + Sayur'),
    (time: 'Camilan',  cal: 150, icon: '🍎', items: 'Apel + Yogurt'),
    (time: 'Makan Malam', cal: 100, icon: '🌙', items: 'Belum dicatat'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          children: [
            _buildHeader(),
            _buildRingCard(),
            const SizedBox(height: 20),
            _buildMealTimeline(),
            const SizedBox(height: 20),
            _buildNutrientSection(),
            const SizedBox(height: 90),
          ],
        ),
      ),
    );
  }

  // ── Header ─────────────────────────────────────────────────────────────────
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('HARI INI', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textMuted, letterSpacing: 1.4)),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Rincian Gizi', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: AppColors.textPrimary, letterSpacing: -0.6)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: AppColors.primarySplash, borderRadius: BorderRadius.circular(12)),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today_rounded, size: 12, color: AppColors.primary),
                    const SizedBox(width: 4),
                    Text('Senin, 30 Jun', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.primary)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Ring card — overview kalori + makro (ala Ecobi green card) ─────────────
  Widget _buildRingCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF43A047), Color(0xFF81C784)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.35), blurRadius: 22, offset: const Offset(0, 9))],
      ),
      child: Column(
        children: [
          // ── Baris atas: donut + sisa kalori ──────────────────────────────
          Row(
            children: [
              // Donut — diperbesar jadi 120×120, isi teks hanya persentase
              SizedBox(
                width: 120, height: 120,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Track ring
                    SizedBox.expand(
                      child: CircularProgressIndicator(
                        value: 1,
                        strokeWidth: 11,
                        valueColor: AlwaysStoppedAnimation(Colors.white.withOpacity(0.18)),
                      ),
                    ),
                    // Progress ring
                    SizedBox.expand(
                      child: CircularProgressIndicator(
                        value: 0.75,
                        strokeWidth: 11,
                        backgroundColor: Colors.transparent,
                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    ),
                    // Teks tengah — hanya 2 baris agar tidak sesak
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          '75%',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -0.5),
                        ),
                        Text(
                          'tercapai',
                          style: TextStyle(fontSize: 10, color: Colors.white.withOpacity(0.75), fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              // Info kalori di sebelah kanan donut
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Dikonsumsi', style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.7), fontWeight: FontWeight.w500)),
                    const Text('1.350 Kal', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -0.5)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.22), borderRadius: BorderRadius.circular(20)),
                          child: Text('Sisa 450 Kal', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text('Target harian', style: TextStyle(fontSize: 10, color: Colors.white.withOpacity(0.6))),
                    const Text('1.800 Kal', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          // ── Baris bawah: 3 mini bar makro ─────────────────────────────────
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(16)),
            child: Column(
              children: [
                _MiniBar(label: 'Protein', value: 42, total: 60,  color: const Color(0xFF80CBC4)),
                const SizedBox(height: 8),
                _MiniBar(label: 'Karbo',   value: 120, total: 300, color: const Color(0xFFFFCC80)),
                const SizedBox(height: 8),
                _MiniBar(label: 'Lemak',   value: 50,  total: 55,  color: const Color(0xFFEF9A9A)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Meal Timeline (ala Laresto meal plan) ──────────────────────────────────
  Widget _buildMealTimeline() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 18),
          child: Text('Log Makanan', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textPrimary, letterSpacing: -0.3)),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            children: _meals.asMap().entries.map((e) {
              final i    = e.key;
              final meal = e.value;
              final isEmpty = meal.cal < 200 && i == 3;
              return _MealTimelineRow(
                icon: meal.icon,
                time: meal.time,
                items: meal.items,
                cal: meal.cal,
                isEmpty: isEmpty,
                isLast: i == _meals.length - 1,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  // ── Nutrient Detail List ───────────────────────────────────────────────────
  Widget _buildNutrientSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 18),
          child: Text('Detail Nutrisi', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: AppColors.textPrimary, letterSpacing: -0.3)),
        ),
        const SizedBox(height: 12),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 18),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [BoxShadow(color: AppColors.cardShadow, blurRadius: 14, offset: const Offset(0, 5))],
          ),
          child: Column(
            children: _nutrients.asMap().entries.map((e) {
              final i = e.key;
              final n = e.value;
              return Column(
                children: [
                  _NutrientRow(data: n),
                  if (i < _nutrients.length - 1)
                    Divider(height: 1, indent: 18, endIndent: 18, color: AppColors.divider),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

// ── Sub-widgets ───────────────────────────────────────────────────────────────

class _MiniBar extends StatelessWidget {
  final String label;
  final int value, total;
  final Color color;
  const _MiniBar({required this.label, required this.value, required this.total, required this.color});

  @override
  Widget build(BuildContext context) {
    final ratio = (value / total).clamp(0.0, 1.0);
    return Row(
      children: [
        SizedBox(width: 38, child: Text(label, style: TextStyle(fontSize: 9, color: Colors.white.withOpacity(0.75), fontWeight: FontWeight.w600))),
        Expanded(
          child: Stack(
            children: [
              Container(height: 5, decoration: BoxDecoration(color: Colors.white.withOpacity(0.18), borderRadius: BorderRadius.circular(4))),
              FractionallySizedBox(
                widthFactor: ratio,
                child: Container(height: 5, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4))),
              ),
            ],
          ),
        ),
        const SizedBox(width: 6),
        Text('${value}g', style: const TextStyle(fontSize: 9, color: Colors.white, fontWeight: FontWeight.w700)),
      ],
    );
  }
}

class _MealTimelineRow extends StatelessWidget {
  final String icon, time, items;
  final int    cal;
  final bool   isEmpty, isLast;
  const _MealTimelineRow({required this.icon, required this.time, required this.items, required this.cal, required this.isEmpty, required this.isLast});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Timeline line
          Column(
            children: [
              Container(
                width: 38, height: 38,
                decoration: BoxDecoration(
                  color: isEmpty ? AppColors.surfaceGrey : AppColors.primarySplash,
                  shape: BoxShape.circle,
                ),
                child: Center(child: Text(icon, style: const TextStyle(fontSize: 18))),
              ),
              if (!isLast)
                Expanded(child: Container(width: 2, margin: const EdgeInsets.symmetric(vertical: 4), color: AppColors.divider)),
            ],
          ),
          const SizedBox(width: 14),
          // Konten
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
              child: Container(
                padding: const EdgeInsets.all(14),
                margin: const EdgeInsets.only(bottom: 0),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: isEmpty ? AppColors.divider : Colors.transparent),
                  boxShadow: isEmpty ? [] : [BoxShadow(color: AppColors.cardShadow, blurRadius: 10, offset: const Offset(0, 3))],
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(time, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: isEmpty ? AppColors.textMuted : AppColors.textPrimary)),
                          const SizedBox(height: 2),
                          Text(items, style: TextStyle(fontSize: 11, color: isEmpty ? AppColors.textMuted : AppColors.textSecondary)),
                        ],
                      ),
                    ),
                    if (isEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(color: AppColors.primarySplash, borderRadius: BorderRadius.circular(10)),
                        child: const Text('+ Catat', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.primary)),
                      )
                    else
                      Text('$cal Kal', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.primary)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NutrientRow extends StatelessWidget {
  final NutrientData data;
  const _NutrientRow({required this.data});

  @override
  Widget build(BuildContext context) {
    final isWarning = data.progress >= 0.85;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(width: 36, height: 36, decoration: BoxDecoration(color: data.color.withOpacity(0.1), borderRadius: BorderRadius.circular(10)), child: Icon(data.icon, color: data.color, size: 18)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(data.label, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: AppColors.textPrimary)),
                    if (isWarning) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                        decoration: BoxDecoration(color: const Color(0xFFFFEECC), borderRadius: BorderRadius.circular(6)),
                        child: const Text('⚠ Hampir penuh', style: TextStyle(fontSize: 8, color: Color(0xFFF57C00), fontWeight: FontWeight.w700)),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(value: data.progress, color: data.color, backgroundColor: data.color.withOpacity(0.1), minHeight: 6),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(data.detail, style: const TextStyle(fontSize: 11, color: AppColors.textMuted, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}