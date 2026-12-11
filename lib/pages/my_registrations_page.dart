import 'package:material_ui/material_ui.dart';
import '../models/tournament.dart';
import '../theme.dart';

class MyRegistrationsPage extends StatelessWidget {
  final List<Registration> registrations;
  final VoidCallback onBrowse;
  const MyRegistrationsPage({super.key, required this.registrations, required this.onBrowse});

  @override
  Widget build(BuildContext context) {
    if (registrations.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(color: AppColors.purple.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(20)),
                  child: const Icon(Icons.receipt_long, color: AppColors.cyan, size: 36),
                ),
                const SizedBox(height: 16),
                Text('Pendaftaran Saya', style: Theme.of(context).textTheme.headlineMedium, textAlign: TextAlign.center),
                const SizedBox(height: 8),
                const Text('Belum ada pendaftaran. Pilih turnamen lalu daftar timmu.', style: TextStyle(color: AppColors.muted), textAlign: TextAlign.center),
                const SizedBox(height: 16),
                ElevatedButton(onPressed: onBrowse, child: const Text('Lihat Turnamen')),
              ],
            ),
          ),
        ),
      );
    }

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Pendaftaran Saya', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 4),
            Text('${registrations.length} pendaftaran tersimpan', style: const TextStyle(color: AppColors.muted)),
            const SizedBox(height: 16),
            for (final r in registrations.reversed) ...[
              _RegCard(r: r),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}

class _RegCard extends StatelessWidget {
  final Registration r;
  const _RegCard({required this.r});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2A42)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(r.tournamentName, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: AppColors.text)),
                    const SizedBox(height: 2),
                    Text(r.game, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFF59E0B).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFFF59E0B).withValues(alpha: 0.4)),
                ),
                child: Text(r.status, style: const TextStyle(color: Color(0xFFFBBF24), fontSize: 11, fontWeight: FontWeight.w700)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              _meta(Icons.confirmation_number, r.id),
              _meta(Icons.groups, r.teamName),
              _meta(Icons.person, r.captain),
            ],
          ),
          const SizedBox(height: 10),
          Text('${r.members.length} anggota terdaftar', style: const TextStyle(color: AppColors.muted, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _meta(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: AppColors.cyan),
        const SizedBox(width: 6),
        Text(text, style: const TextStyle(color: AppColors.text, fontSize: 12)),
      ],
    );
  }
}


