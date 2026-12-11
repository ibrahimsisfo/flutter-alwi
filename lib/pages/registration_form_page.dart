import 'package:material_ui/material_ui.dart';
import '../models/tournament.dart';
import '../theme.dart';
import '../widgets/format.dart';
import 'account_page.dart';

class RegistrationFormPage extends StatefulWidget {
  final Tournament tournament;
  final void Function(Registration) onSubmit;
  final UserProfile? initialProfile;
  const RegistrationFormPage({super.key, required this.tournament, required this.onSubmit, this.initialProfile});

  @override
  State<RegistrationFormPage> createState() => _RegistrationFormPageState();
}

class _RegistrationFormPageState extends State<RegistrationFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _teamCtrl = TextEditingController();
  final _captainCtrl = TextEditingController();
  final _waCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  late final List<TextEditingController> _nickCtrls;
  late final List<TextEditingController> _idCtrls;
  bool _agree = false;
  bool _showAgreeError = false;

  Tournament get t => widget.tournament;

  @override
  void initState() {
    super.initState();
    final p = widget.initialProfile;
    if (p != null) {
      _captainCtrl.text = p.name;
      _waCtrl.text = p.whatsapp;
      _emailCtrl.text = p.email;
    }
    _nickCtrls = List.generate(t.teamSize, (_) => TextEditingController());
    _idCtrls = List.generate(t.teamSize, (_) => TextEditingController());
    if (p != null && p.name.trim().isNotEmpty && _nickCtrls.isNotEmpty) {
      _nickCtrls[0].text = p.name.trim();
    }
  }

  @override
  void dispose() {
    _teamCtrl.dispose();
    _captainCtrl.dispose();
    _waCtrl.dispose();
    _emailCtrl.dispose();
    for (final c in _nickCtrls) {
      c.dispose();
    }
    for (final c in _idCtrls) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    final valid = _formKey.currentState?.validate() ?? false;
    setState(() => _showAgreeError = !_agree);
    if (!valid || !_agree) return;
    final members = List.generate(
      t.teamSize,
      (i) => TeamMember(nickname: _nickCtrls[i].text.trim(), gameId: _idCtrls[i].text.trim()),
    );
    final reg = Registration(
      id: '',
      tournamentId: t.id,
      tournamentName: t.name,
      game: t.game,
      teamName: _teamCtrl.text.trim(),
      captain: _captainCtrl.text.trim(),
      whatsapp: _waCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      members: members,
      createdAt: DateTime.now(),
      status: 'Menunggu Pembayaran',
    );
    widget.onSubmit(reg);
  }

  String? _required(String? v, String label) {
    if (v == null || v.trim().isEmpty) return '$label wajib diisi';
    return null;
  }

  String? _phone(String? v) {
    if (v == null || v.trim().isEmpty) return 'Nomor WhatsApp wajib diisi';
    final s = v.trim().replaceAll(' ', '').replaceAll('-', '');
    if (!RegExp(r'^[0-9+]{9,15}$').hasMatch(s)) return 'Nomor WhatsApp tidak valid';
    return null;
  }

  String? _email(String? v) {
    if (v == null || v.trim().isEmpty) return 'Email wajib diisi';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim())) return 'Format email tidak valid';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Pendaftaran')),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 820),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _Header(t: t),
                  const SizedBox(height: 16),
                  _CardSection(
                    title: 'Data Tim',
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _teamCtrl,
                          decoration: const InputDecoration(labelText: 'Nama Tim', prefixIcon: Icon(Icons.flag)),
                          validator: (v) => _required(v, 'Nama tim'),
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _captainCtrl,
                          decoration: const InputDecoration(labelText: 'Nama Kapten', prefixIcon: Icon(Icons.person)),
                          validator: (v) => _required(v, 'Nama kapten'),
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _waCtrl,
                          decoration: const InputDecoration(labelText: 'Nomor WhatsApp', prefixIcon: Icon(Icons.chat), hintText: '08xxxxxxxxxx'),
                          keyboardType: TextInputType.phone,
                          validator: _phone,
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _emailCtrl,
                          decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email), hintText: 'tim@email.com'),
                          keyboardType: TextInputType.emailAddress,
                          validator: _email,
                          textInputAction: TextInputAction.next,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  _CardSection(
                    title: 'Anggota Tim (${t.teamSize} pemain)',
                    subtitle: 'Masukkan nickname dan ID game untuk setiap anggota.',
                    child: Column(
                      children: List.generate(t.teamSize, (i) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: i == t.teamSize - 1 ? 0 : 12),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF18182B),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFF2A2A42)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  i == 0 ? 'Anggota ${i + 1} (Kapten)' : 'Anggota ${i + 1}',
                                  style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.cyan, fontSize: 13),
                                ),
                                const SizedBox(height: 10),
                                LayoutBuilder(builder: (context, c) {
                                  final wide = c.maxWidth >= 520;
                                  final nick = TextFormField(
                                    controller: _nickCtrls[i],
                                    decoration: const InputDecoration(labelText: 'Nickname', prefixIcon: Icon(Icons.videogame_asset)),
                                    validator: (v) => _required(v, 'Nickname anggota ${i + 1}'),
                                    textInputAction: TextInputAction.next,
                                  );
                                  final id = TextFormField(
                                    controller: _idCtrls[i],
                                    decoration: const InputDecoration(labelText: 'ID Game', prefixIcon: Icon(Icons.badge)),
                                    validator: (v) => _required(v, 'ID game anggota ${i + 1}'),
                                    textInputAction: i == t.teamSize - 1 ? TextInputAction.done : TextInputAction.next,
                                  );
                                  if (wide) {
                                    return Row(children: [Expanded(child: nick), const SizedBox(width: 10), Expanded(child: id)]);
                                  }
                                  return Column(children: [nick, const SizedBox(height: 10), id]);
                                }),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 14),
                  _CardSection(
                    title: 'Persetujuan',
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CheckboxListTile(
                          value: _agree,
                          onChanged: (v) => setState(() {
                            _agree = v ?? false;
                            _showAgreeError = !_agree;
                          }),
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          activeColor: AppColors.purple,
                          title: const Text(
                            'Saya menyetujui aturan turnamen dan data yang diisi sudah benar.',
                            style: TextStyle(fontSize: 13, color: AppColors.text),
                          ),
                        ),
                        if (_showAgreeError)
                          const Padding(
                            padding: EdgeInsets.only(left: 12),
                            child: Text('Kamu harus menyetujui aturan turnamen', style: TextStyle(color: AppColors.danger, fontSize: 12)),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _submit,
                      icon: const Icon(Icons.check_circle),
                      label: const Text('Kirim Pendaftaran'),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final Tournament t;
  const _Header({required this.t});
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
            decoration: BoxDecoration(
              gradient: LinearGradient(colors: [Color(t.banner.colorA), Color(t.banner.colorB)]),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(iconFor(t.icon), color: Colors.white),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: AppColors.text)),
                const SizedBox(height: 2),
                Text('${t.game} • Biaya ${formatRupiah(t.fee)}', style: const TextStyle(color: AppColors.muted, fontSize: 12)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CardSection extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;
  const _CardSection({required this.title, this.subtitle, required this.child});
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
          if (subtitle != null) ...[
            const SizedBox(height: 4),
            Text(subtitle!, style: const TextStyle(color: AppColors.muted, fontSize: 12)),
          ],
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}
