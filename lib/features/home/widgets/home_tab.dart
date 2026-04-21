import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/models/models.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  int _selectedCategory = 0;

  static const List<CategoryItem> _categories = [
    CategoryItem(emoji: '🥗', label: 'Semua'),
    CategoryItem(emoji: '🥩', label: 'Protein'),
    CategoryItem(emoji: '🥦', label: 'Sayur'),
    CategoryItem(emoji: '🍱', label: 'Makan Siang'),
    CategoryItem(emoji: '🍎', label: 'Buah'),
  ];

  static final List<FoodItem> _todaySpecial = [
    const FoodItem(name: 'Salad Quinoa', imageUrl: 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=400', calories: '340 Kal', tag: 'Sehat', price: 'Rp 45.000'),
    const FoodItem(name: 'Smoothie Bowl', imageUrl: 'https://images.unsplash.com/photo-1490474418585-ba9bad8fd0ea?w=400', calories: '280 Kal', tag: 'Populer', price: 'Rp 38.000', tagColor: AppColors.accentBlue),
    const FoodItem(name: 'Avocado Toast', imageUrl: 'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=400', calories: '310 Kal', tag: 'Trending', price: 'Rp 42.000', tagColor: AppColors.accent),
  ];

  static final List<FoodItem> _popular = [
    const FoodItem(name: 'Greek Salad', imageUrl: 'https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=400', calories: '220 Kal • 8g protein', tag: 'Rendah Kalori', price: 'Rp 32.000'),
    const FoodItem(name: 'Grilled Salmon', imageUrl: 'https://images.unsplash.com/photo-1467003909585-2f8a72700288?w=400', calories: '410 Kal • 35g protein', tag: 'Tinggi Protein', price: 'Rp 78.000', tagColor: AppColors.accentBlue),
    const FoodItem(name: 'Chicken Bowl', imageUrl: 'https://images.unsplash.com/photo-1512058564366-18510be2db19?w=400', calories: '520 Kal • 40g protein', tag: 'Populer', price: 'Rp 55.000', tagColor: AppColors.accent),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Search Bar ──────────────────────────────────────────────────
          _buildSearchBar(),

          // ── Daily Progress Banner ────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: _buildDailyBanner(),
          ),
          const SizedBox(height: 24),

          // ── Category Chips (ala Laresto) ─────────────────────────────────
          _buildCategoryChips(),
          const SizedBox(height: 22),

          // ── Today's Special (ala Ecobi "Today's Special") ────────────────
          _buildSectionHeader('Spesial Hari Ini 🌿', 'Lihat Semua'),
          const SizedBox(height: 12),
          _buildTodaySpecialList(),
          const SizedBox(height: 24),

          // ── Scan CTA (ala Laresto scan banner) ──────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: _buildScanCta(context),
          ),
          const SizedBox(height: 24),

          // ── Popular Food (ala Laresto list card) ─────────────────────────
          _buildSectionHeader('Makanan Populer 🔥', null),
          const SizedBox(height: 12),
          _buildPopularList(),
          const SizedBox(height: 90),
        ],
      ),
    );
  }

  // ── Search Bar ─────────────────────────────────────────────────────────────
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.surfaceGrey,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            const SizedBox(width: 14),
            const Icon(Icons.search_rounded, color: AppColors.textMuted, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Cari makanan atau nutrisi...',
                  hintStyle: TextStyle(fontSize: 13, color: AppColors.textMuted, fontWeight: FontWeight.w500),
                  border: InputBorder.none,
                  isDense: true,
                ),
              ),
            ),
            // Filter button
            Container(
              margin: const EdgeInsets.all(6),
              width: 36, height: 36,
              decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.tune_rounded, color: Colors.white, size: 18),
            ),
          ],
        ),
      ),
    );
  }

  // ── Daily Banner (BMI + kalori dalam satu card hijau) ─────────────────────
  Widget _buildDailyBanner() {
    const consumed = 1350;
    const target   = 1800;
    final progress = consumed / target;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF43A047), Color(0xFF66BB6A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.38), blurRadius: 20, offset: const Offset(0, 8))],
      ),
      child: Column(
        children: [
          // Baris atas: IMT + Target kalori
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('IMT Kamu', style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.7), fontWeight: FontWeight.w600, letterSpacing: 0.4)),
                    const SizedBox(height: 4),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text('22.5', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: -1)),
                        const SizedBox(width: 8),
                        Container(
                          margin: const EdgeInsets.only(bottom: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.22), borderRadius: BorderRadius.circular(30)),
                          child: const Text('Normal ✓', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Kalori donut — diperbesar ke 86×86, teks tengah cukup persentase saja
              SizedBox(
                width: 86, height: 86,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox.expand(
                      child: CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 8,
                        backgroundColor: Colors.white.withOpacity(0.22),
                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${(progress * 100).toInt()}%',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900, color: Colors.white),
                        ),
                        Text(
                          'kalori',
                          style: TextStyle(fontSize: 9, color: Colors.white.withOpacity(0.75)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Progress bar kalori
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Dikonsumsi hari ini', style: TextStyle(fontSize: 11, color: Colors.white.withOpacity(0.75))),
              Text('$consumed / $target Kal', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: Colors.white)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 7,
              backgroundColor: Colors.white.withOpacity(0.22),
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
          const SizedBox(height: 14),
          // 3 makro ringkasan (ala Ecobi)
          Row(
            children: [
              _MacroMini(label: 'Protein', value: '42g', total: '60g', color: const Color(0xFF80CBC4)),
              _dividerDot(),
              _MacroMini(label: 'Karbo', value: '150g', total: '300g', color: const Color(0xFFFFCC80)),
              _dividerDot(),
              _MacroMini(label: 'Lemak', value: '50g', total: '55g', color: const Color(0xFFEF9A9A)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _dividerDot() => Container(
    width: 1, height: 32,
    margin: const EdgeInsets.symmetric(horizontal: 12),
    color: Colors.white.withOpacity(0.2),
  );

  // ── Category Chips (horizontal scroll, ala Laresto tab) ────────────────────
  Widget _buildCategoryChips() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 18),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) {
          final cat      = _categories[i];
          final selected = _selectedCategory == i;
          return GestureDetector(
            onTap: () => setState(() => _selectedCategory = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: selected ? AppColors.primary : AppColors.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: selected ? AppColors.primary : AppColors.divider, width: 1.5),
                boxShadow: selected
                    ? [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))]
                    : [],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(cat.emoji, style: const TextStyle(fontSize: 14)),
                  const SizedBox(width: 6),
                  Text(
                    cat.label,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: selected ? Colors.white : AppColors.textSecondary),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ── Section Header ─────────────────────────────────────────────────────────
  Widget _buildSectionHeader(String title, String? action) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800, letterSpacing: -0.3, color: AppColors.textPrimary)),
          if (action != null)
            GestureDetector(
              child: Text('$action →', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.primary)),
            ),
        ],
      ),
    );
  }

  // ── Today's Special — horizontal cards (ala Laresto popular food) ──────────
  Widget _buildTodaySpecialList() {
    return SizedBox(
      height: 210,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 18),
        itemCount: _todaySpecial.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (_, i) => _TodayCard(food: _todaySpecial[i]),
      ),
    );
  }

  // ── Scan CTA Banner (ala Laresto big scan card) ────────────────────────────
  Widget _buildScanCta(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/scan'),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: AppColors.accentLight,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.accent.withOpacity(0.3), width: 1.5),
        ),
        child: Row(
          children: [
            Container(
              width: 54, height: 54,
              decoration: BoxDecoration(color: AppColors.accent, borderRadius: BorderRadius.circular(18)),
              child: const Icon(Icons.document_scanner_rounded, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Pindai Makananmu', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.textPrimary, letterSpacing: -0.2)),
                  SizedBox(height: 3),
                  Text('Ketahui kandungan nutrisi secara instan', style: TextStyle(fontSize: 11, color: AppColors.textSecondary, height: 1.4)),
                ],
              ),
            ),
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(color: AppColors.accent, borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18),
            ),
          ],
        ),
      ),
    );
  }

  // ── Popular Food — vertical list (ala Laresto list view) ───────────────────
  Widget _buildPopularList() {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 18),
      itemCount: _popular.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (_, i) => _PopularCard(food: _popular[i]),
    );
  }
}

// ── _MacroMini ─────────────────────────────────────────────────────────────────
class _MacroMini extends StatelessWidget {
  final String label, value, total;
  final Color  color;
  const _MacroMini({required this.label, required this.value, required this.total, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: -0.3)),
          Text('/ $total', style: TextStyle(fontSize: 9, color: Colors.white.withOpacity(0.6))),
          const SizedBox(height: 4),
          Container(
            height: 3,
            margin: const EdgeInsets.symmetric(horizontal: 4),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(2)),
            child: FractionallySizedBox(
              widthFactor: _calcRatio(),
              alignment: Alignment.centerLeft,
              child: Container(decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2))),
            ),
          ),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(fontSize: 9, color: Colors.white.withOpacity(0.7), fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  double _calcRatio() {
    final v = double.tryParse(value.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 0;
    final t = double.tryParse(total.replaceAll(RegExp(r'[^0-9.]'), '')) ?? 1;
    return (v / t).clamp(0.0, 1.0);
  }
}

// ── _TodayCard (kartu horizontal spesial hari ini) ────────────────────────────
class _TodayCard extends StatelessWidget {
  final FoodItem food;
  const _TodayCard({required this.food});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 158,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: AppColors.cardShadow, blurRadius: 14, offset: const Offset(0, 5))],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Foto
          Stack(
            children: [
              Image.network(food.imageUrl, height: 118, width: 158, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(height: 118, color: AppColors.surfaceGrey, child: const Icon(Icons.broken_image_outlined, color: AppColors.textMuted))),
              // Tag badge
              Positioned(
                top: 10, left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: food.tagColor, borderRadius: BorderRadius.circular(20)),
                  child: Text(food.tag, style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: Colors.white)),
                ),
              ),
              // Favourite button
              Positioned(
                top: 8, right: 8,
                child: Container(
                  width: 28, height: 28,
                  decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)]),
                  child: const Icon(Icons.favorite_border_rounded, size: 15, color: AppColors.accent),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(food.name, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 13, color: AppColors.textPrimary, letterSpacing: -0.2)),
                const SizedBox(height: 3),
                Text(food.calories, style: const TextStyle(fontSize: 10, color: AppColors.textMuted, fontWeight: FontWeight.w500)),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(food.price, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.primary)),
                    Container(
                      width: 24, height: 24,
                      decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
                      child: const Icon(Icons.add_rounded, color: Colors.white, size: 16),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── _PopularCard (kartu vertikal list ala Laresto) ────────────────────────────
class _PopularCard extends StatelessWidget {
  final FoodItem food;
  const _PopularCard({required this.food});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: AppColors.cardShadow, blurRadius: 14, offset: const Offset(0, 4))],
      ),
      child: Row(
        children: [
          // Foto bulat
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.network(food.imageUrl, width: 70, height: 70, fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(width: 70, height: 70, color: AppColors.surfaceGrey)),
          ),
          const SizedBox(width: 14),
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tag
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(color: food.tagColor.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
                  child: Text(food.tag, style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: food.tagColor)),
                ),
                const SizedBox(height: 5),
                Text(food.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.textPrimary, letterSpacing: -0.2)),
                const SizedBox(height: 3),
                Text(food.calories, style: const TextStyle(fontSize: 11, color: AppColors.textMuted)),
              ],
            ),
          ),
          // Harga + tombol add
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Icon(Icons.favorite_border_rounded, color: AppColors.textMuted, size: 18),
              const SizedBox(height: 10),
              Text(food.price, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.textPrimary)),
              const SizedBox(height: 6),
              Container(
                width: 30, height: 30,
                decoration: BoxDecoration(color: AppColors.primarySplash, borderRadius: BorderRadius.circular(10)),
                child: const Icon(Icons.add_rounded, color: AppColors.primary, size: 18),
              ),
            ],
          ),
        ],
      ),
    );
  }
}