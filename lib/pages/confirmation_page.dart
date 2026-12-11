import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../models/tournament.dart';
import '../theme.dart';

class ConfirmationPage extends StatelessWidget {
  final Registration registration;
  final int fee;
  final VoidCallback onDone;
  final VoidCallback onViewMine;
  const ConfirmationPage({
    super.key,
    required this.registration,
    required this.fee,
    required this.onDone,
    required this.onViewMine,
  });

  @override
  Widget build(BuildContext context) {
    final r = registration;
    return Scaffold(
      appBar: AppBar(title: const Text('Konfirmasi Pendaftaran')),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: const Color(0xFF2A2A42)),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: AppColors.success.withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.check_circle, color: AppColors.success, size: 36),
                      ),
                      const SizedBox(height: 14),
                      const Text('Pendaftaran Berhasil!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.text)),
                      const SizedBox(height: 6),
                      const Text('Simpan nomor pendaftaranmu dan selesaikan pembayaran.', style: TextStyle(color: AppColors.muted), textAlign: TextAlign.center),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: AppColors.purple.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.purple.withValues(alpha: 0.4)),
                        ),
                        child: Column(
                          children: [
                            const Text('Nomor Pendaftaran', style: TextStyle(color: AppColors.muted, fontSize: 12)),
                            const SizedBox(height: 4),
                            SelectableText(
                              r.id,
                              style: const TextStyle(color: AppColors.cyan, fontSize: 28, fontWeight: FontWeight.w800, letterSpacing: 1.5),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                _Section(
                  title: 'Ringkasan Pendaftaran',
                  child: Column(
                    children: [
                      _row('Turnamen', r.tournamentName),
                      _row('Game', r.game),
                      _row('Nama Tim', r.teamName),
                      _row('Kapten', r.captain),
                      _row('WhatsApp', r.whatsapp),
                      _row('Email', r.email),
                      _row('Status', r.status, valueColor: const Color(0xFFFBBF24)),
                      const Divider(height: 20),
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text('Anggota Tim', style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.text)),
                      ),
                      const SizedBox(height: 8),
                      for (var i = 0; i < r.members.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(
                            children: [
                              SizedBox(width: 24, child: Text('${i + 1}.', style: const TextStyle(color: AppColors.muted, fontSize: 12))),
                              Expanded(child: Text(r.members[i].nickname, style: const TextStyle(color: AppColors.text, fontSize: 13))),
                              Text(r.members[i].gameId, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                _Section(
                  title: 'Info Pembayaran',
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Transfer biaya pendaftaran ke salah satu akun berikut, lalu konfirmasi ke admin dengan menyertakan nomor pendaftaran.',
                        style: TextStyle(color: AppColors.muted, fontSize: 13, height: 1.4),
                      ),
                      const SizedBox(height: 14),
                      _PayRow(label: 'DANA', number: '0812-3456-7890', name: 'a.n. ArenaPlay'),
                      const SizedBox(height: 10),
                      _PayRow(label: 'OVO', number: '0812-9876-5432', name: 'a.n. ArenaPlay'),
                      const SizedBox(height: 14),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.cyan.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.cyan.withValues(alpha: 0.25)),
                        ),
                        child: Text(
                          'Total bayar: Rp ${_fmt(fee)}',
                          style: const TextStyle(color: AppColors.cyan, fontWeight: FontWeight.w700),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    ElevatedButton.icon(onPressed: onViewMine, icon: const Icon(Icons.receipt_long), label: const Text('Lihat Pendaftaran Saya')),
                    OutlinedButton.icon(onPressed: onDone, icon: const Icon(Icons.home), label: const Text('Kembali ke Home')),
                  ],
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String _fmt(int value) {
    final s = value.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      final pos = s.length - i;
      buf.write(s[i]);
      if (pos > 1 && pos % 3 == 1) buf.write('.');
    }
    return buf.toString();
  }

  static Widget _row(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 110, child: Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 13))),
          Expanded(child: Text(value, style: TextStyle(color: valueColor ?? AppColors.text, fontSize: 13, fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }
}

class _PayRow extends StatelessWidget {
  final String label;
  final String number;
  final String name;
  const _PayRow({required this.label, required this.number, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceAlt,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF2A2A42)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.purple.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            alignment: Alignment.center,
            child: Text(label, style: const TextStyle(color: AppColors.cyan, fontWeight: FontWeight.w800, fontSize: 11)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(number, style: const TextStyle(color: AppColors.text, fontWeight: FontWeight.w700, fontSize: 15)),
                const SizedBox(height: 2),
                Text(name, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Salin',
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: number));
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Nomor $label disalin')));
              }
            },
            icon: const Icon(Icons.copy, color: AppColors.cyan),
          ),
        ],
      ),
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
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text)),
        const SizedBox(height: 12),
        child,
      ]),
    );
  }
}


