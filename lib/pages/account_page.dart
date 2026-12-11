import 'package:material_ui/material_ui.dart';
import '../models/tournament.dart';
import '../theme.dart';

class UserProfile {
  final String name;
  final String whatsapp;
  final String email;
  const UserProfile({this.name = '', this.whatsapp = '', this.email = ''});

  bool get isEmpty => name.trim().isEmpty && whatsapp.trim().isEmpty && email.trim().isEmpty;

  UserProfile copyWith({String? name, String? whatsapp, String? email}) {
    return UserProfile(
      name: name ?? this.name,
      whatsapp: whatsapp ?? this.whatsapp,
      email: email ?? this.email,
    );
  }
}

class AccountPage extends StatelessWidget {
  final UserProfile profile;
  final List<Registration> registrations;
  final ValueChanged<UserProfile> onSaveProfile;
  final VoidCallback onViewRegistrations;

  const AccountPage({
    super.key,
    required this.profile,
    required this.registrations,
    required this.onSaveProfile,
    required this.onViewRegistrations,
  });

  @override
  Widget build(BuildContext context) {
    final pending = registrations.where((r) => r.status.toLowerCase().contains('menunggu')).length;
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 900),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Akun', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 4),
            const Text('Kelola profil dan lihat ringkasan aktivitasmu.', style: TextStyle(color: AppColors.muted)),
            const SizedBox(height: 16),
            _ProfileCard(profile: profile, onEdit: () => _openEdit(context)),
            const SizedBox(height: 14),
            _StatsRow(total: registrations.length, pending: pending),
            const SizedBox(height: 14),
            _ActionCard(
              icon: Icons.receipt_long,
              title: 'Pendaftaran Saya',
              subtitle: registrations.isEmpty
                  ? 'Belum ada pendaftaran turnamen.'
                  : '${registrations.length} pendaftaran tersimpan.',
              actionLabel: 'Lihat',
              onTap: onViewRegistrations,
            ),
            const SizedBox(height: 14),
            _InfoCard(),
          ],
        ),
      ),
    );
  }

  void _openEdit(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => _EditProfileDialog(initial: profile, onSave: onSaveProfile),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  final UserProfile profile;
  final VoidCallback onEdit;
  const _ProfileCard({required this.profile, required this.onEdit});

  @override
  Widget build(BuildContext context) {
    final displayName = profile.name.trim().isEmpty ? 'Pemain ArenaPlay' : profile.name.trim();
    final initial = displayName.characters.first.toUpperCase();
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2A42)),
      ),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [AppColors.purple, AppColors.cyan]),
              borderRadius: BorderRadius.circular(20),
            ),
            alignment: Alignment.center,
            child: Text(initial, style: const TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(displayName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.text)),
                const SizedBox(height: 4),
                Text(
                  profile.whatsapp.trim().isEmpty ? 'WhatsApp belum diisi' : profile.whatsapp.trim(),
                  style: const TextStyle(color: AppColors.muted, fontSize: 13),
                ),
                const SizedBox(height: 2),
                Text(
                  profile.email.trim().isEmpty ? 'Email belum diisi' : profile.email.trim(),
                  style: const TextStyle(color: AppColors.muted, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          OutlinedButton.icon(
            onPressed: onEdit,
            icon: const Icon(Icons.edit, size: 16),
            label: const Text('Edit'),
          ),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  final int total;
  final int pending;
  const _StatsRow({required this.total, required this.pending});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final wide = c.maxWidth >= 520;
      final items = [
        _StatBox(icon: Icons.emoji_events, label: 'Total Pendaftaran', value: '$total', color: AppColors.cyan),
        _StatBox(icon: Icons.hourglass_bottom, label: 'Menunggu Pembayaran', value: '$pending', color: const Color(0xFFFBBF24)),
      ];
      if (wide) {
        return Row(children: [
          Expanded(child: items[0]),
          const SizedBox(width: 12),
          Expanded(child: items[1]),
        ]);
      }
      return Column(children: [items[0], const SizedBox(height: 12), items[1]]);
    });
  }
}

class _StatBox extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  const _StatBox({required this.icon, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2A42)),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: AppColors.text)),
                const SizedBox(height: 2),
                Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback onTap;
  const _ActionCard({required this.icon, required this.title, required this.subtitle, required this.actionLabel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF2A2A42)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(color: AppColors.purple.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: AppColors.cyan),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.text)),
                const SizedBox(height: 2),
                Text(subtitle, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
              ],
            ),
          ),
          TextButton(onPressed: onTap, child: Text(actionLabel)),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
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
          const Text('Bantuan & Info', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.text)),
          const SizedBox(height: 12),
          _infoRow(Icons.support_agent, 'WhatsApp Admin', '0812-0000-0000'),
          const SizedBox(height: 10),
          _infoRow(Icons.email_outlined, 'Email', 'hello@arenaplay.id'),
          const SizedBox(height: 10),
          _infoRow(Icons.info_outline, 'Versi Aplikasi', 'ArenaPlay v1.0.0'),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: AppColors.cyan),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 11)),
              const SizedBox(height: 2),
              Text(value, style: const TextStyle(color: AppColors.text, fontSize: 13, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ],
    );
  }
}

class _EditProfileDialog extends StatefulWidget {
  final UserProfile initial;
  final ValueChanged<UserProfile> onSave;
  const _EditProfileDialog({required this.initial, required this.onSave});

  @override
  State<_EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<_EditProfileDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _wa;
  late final TextEditingController _email;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.initial.name);
    _wa = TextEditingController(text: widget.initial.whatsapp);
    _email = TextEditingController(text: widget.initial.email);
  }

  @override
  void dispose() {
    _name.dispose();
    _wa.dispose();
    _email.dispose();
    super.dispose();
  }

  String? _optionalPhone(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    final s = v.trim().replaceAll(' ', '').replaceAll('-', '');
    if (!RegExp(r'^[0-9+]{9,15}$').hasMatch(s)) return 'Nomor WhatsApp tidak valid';
    return null;
  }

  String? _optionalEmail(String? v) {
    if (v == null || v.trim().isEmpty) return null;
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim())) return 'Format email tidak valid';
    return null;
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    widget.onSave(UserProfile(name: _name.text.trim(), whatsapp: _wa.text.trim(), email: _email.text.trim()));
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Profil berhasil disimpan')));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surface,
      title: const Text('Edit Profil', style: TextStyle(color: AppColors.text, fontWeight: FontWeight.w700)),
      content: SizedBox(
        width: 420,
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: _name,
                decoration: const InputDecoration(labelText: 'Nama', prefixIcon: Icon(Icons.person)),
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _wa,
                decoration: const InputDecoration(labelText: 'Nomor WhatsApp', prefixIcon: Icon(Icons.chat), hintText: '08xxxxxxxxxx'),
                keyboardType: TextInputType.phone,
                validator: _optionalPhone,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _email,
                decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email), hintText: 'nama@email.com'),
                keyboardType: TextInputType.emailAddress,
                validator: _optionalEmail,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _save(),
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: const Text('Batal')),
        ElevatedButton(onPressed: _save, child: const Text('Simpan')),
      ],
    );
  }
}
