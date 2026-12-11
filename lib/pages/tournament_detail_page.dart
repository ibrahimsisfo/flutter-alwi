import 'package:material_ui/material_ui.dart';
import '../models/tournament.dart';
import '../theme.dart';
import '../widgets/format.dart';

class TournamentDetailPage extends StatelessWidget {
  final Tournament t;
  final VoidCallback onRegister;
  const TournamentDetailPage({super.key, required this.t, required this.onRegister});

  @override
  Widget build(BuildContext context) {
    final full = t.remaining <= 0;
    return Scaffold(
      appBar: AppBar(title: Text(t.game)),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 900),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(t.banner.colorA), Color(t.banner.colorB)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Icon(iconFor(t.icon), color: Colors.white, size: 30),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              t.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '${t.date} • ${t.time}',
                              style: const TextStyle(color: Colors.white70, fontSize: 13),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                _pill(Icons.emoji_events, 'Hadiah ${t.prize}'),
                                _pill(Icons.payments, 'Biaya ${formatRupiah(t.fee)}'),
                                _pill(Icons.groups, '${t.teamSize} pemain/tim'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                _Section(
                  title: 'Deskripsi',
                  child: Text(t.description, style: const TextStyle(color: AppColors.text, height: 1.5)),
                ),
                const SizedBox(height: 12),
                _Section(
                  title: 'Jadwal',
                  child: Column(
                    children: [
                      _row(Icons.calendar_month, 'Tanggal', t.date),
                      const SizedBox(height: 10),
                      _row(Icons.schedule, 'Waktu', t.time),
                      const SizedBox(height: 10),
                      _row(Icons.group, 'Slot tim', '${t.filled}/${t.slots} terisi'),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                _Section(
                  title: 'Hadiah Juara',
                  child: Column(
                    children: t.prizeBreakdown
                        .map(
                          (p) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              children: [
                                const Icon(Icons.workspace_premium, color: AppColors.cyan, size: 18),
                                const SizedBox(width: 10),
                                Expanded(child: Text(p, style: const TextStyle(color: AppColors.text))),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(height: 12),
                _Section(
                  title: 'Aturan',
                  child: Column(
                    children: t.rules
                        .map(
                          (r) => Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Padding(
                                  padding: EdgeInsets.only(top: 4),
                                  child: Icon(Icons.circle, size: 8, color: AppColors.purple),
                                ),
                                const SizedBox(width: 10),
                                Expanded(child: Text(r, style: const TextStyle(color: AppColors.muted, height: 1.4))),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: full ? null : onRegister,
                    icon: const Icon(Icons.how_to_reg),
                    label: Text(full ? 'Slot Penuh' : 'Daftar Sekarang'),
                  ),
                ),
                const SizedBox(height: 8),
                if (!full)
                  Text(
                    'Sisa ${t.remaining} slot tersedia.',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppColors.success, fontSize: 12),
                  ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static Widget _pill(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white24),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _row(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.cyan),
        const SizedBox(width: 10),
        SizedBox(width: 90, child: Text(label, style: const TextStyle(color: AppColors.muted))),
        Expanded(child: Text(value, style: const TextStyle(color: AppColors.text, fontWeight: FontWeight.w600))),
      ],
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;
  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2A42)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text)),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}


