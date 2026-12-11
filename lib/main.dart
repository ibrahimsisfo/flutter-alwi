import 'package:material_ui/material_ui.dart';
import 'models/tournament.dart';
import 'pages/account_page.dart';
import 'pages/confirmation_page.dart';
import 'pages/home_page.dart';
import 'pages/my_registrations_page.dart';
import 'pages/placeholder_page.dart';
import 'pages/registration_form_page.dart';
import 'pages/tournament_detail_page.dart';
import 'theme.dart';
import 'widgets/banner_carousel.dart';

void main() {
  runApp(const ArenaPlayApp());
}

class ArenaPlayApp extends StatelessWidget {
  const ArenaPlayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ArenaPlay',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;
  final List<Registration> _registrations = [];
  int _regSeq = 1;
  UserProfile _profile = const UserProfile();

  void _goTo(int index) => setState(() => _index = index);

  String _nextId() {
    final id = 'ARN-${_regSeq.toString().padLeft(4, '0')}';
    _regSeq++;
    return id;
  }

  void _openTournament(Tournament t) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TournamentDetailPage(
          t: t,
          onRegister: () => _openRegistration(t),
        ),
      ),
    );
  }

  void _openRegistration(Tournament t) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RegistrationFormPage(
          tournament: t,
          initialProfile: _profile,
          onSubmit: (reg) {
            final saved = Registration(
              id: _nextId(),
              tournamentId: reg.tournamentId,
              tournamentName: reg.tournamentName,
              game: reg.game,
              teamName: reg.teamName,
              captain: reg.captain,
              whatsapp: reg.whatsapp,
              email: reg.email,
              members: reg.members,
              createdAt: reg.createdAt,
              status: reg.status,
            );
            setState(() {
              _registrations.add(saved);
              if (_profile.isEmpty) {
                _profile = UserProfile(name: reg.captain, whatsapp: reg.whatsapp, email: reg.email);
              }
            });
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (_) => ConfirmationPage(
                  registration: saved,
                  fee: t.fee,
                  onDone: () {
                    Navigator.of(context).popUntil((r) => r.isFirst);
                    _goTo(0);
                  },
                  onViewMine: () {
                    Navigator.of(context).popUntil((r) => r.isFirst);
                    _goTo(2);
                  },
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isWeb = width >= 800;

    final webPages = <Widget>[
      HomeContent(onOpenTournament: _openTournament, onSeeAll: () => _goTo(1), showInlineList: true, showCarousel: false),
      TournamentListPage(onOpen: _openTournament),
      const PlaceholderPage(
        title: 'Jadwal',
        message: 'Jadwal pertandingan akan ditampilkan di sini. Pilih turnamen untuk melihat detail jadwal.',
        icon: Icons.schedule,
      ),
      const PlaceholderPage(
        title: 'Tentang ArenaPlay',
        message: 'ArenaPlay adalah platform pendaftaran turnamen game komunitas. Daftar, bayar, dan bertanding.',
        icon: Icons.sports_esports,
      ),
      const PlaceholderPage(
        title: 'Kontak',
        message: 'Hubungi kami via WhatsApp: 0812-0000-0000\nEmail: hello@arenaplay.id',
        icon: Icons.support_agent,
      ),
      MyRegistrationsPage(registrations: _registrations, onBrowse: () => _goTo(1)),
      AccountPage(
        profile: _profile,
        registrations: _registrations,
        onSaveProfile: (p) => setState(() => _profile = p),
        onViewRegistrations: () => _goTo(5),
      ),
    ];

    final mobilePages = <Widget>[
      HomeContent(onOpenTournament: _openTournament, onSeeAll: () => _goTo(1), showInlineList: true),
      TournamentListPage(onOpen: _openTournament),
      MyRegistrationsPage(registrations: _registrations, onBrowse: () => _goTo(1)),
      AccountPage(
        profile: _profile,
        registrations: _registrations,
        onSaveProfile: (p) => setState(() => _profile = p),
        onViewRegistrations: () => _goTo(2),
      ),
    ];

    if (isWeb) {
      final webIndex = _index.clamp(0, webPages.length - 1);
      return Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1200),
                    child: BannerCarousel(onOpen: _openTournament),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              _WebTopBar(
                selected: webIndex,
                onSelect: _goTo,
                onBrandTap: () => _goTo(0),
                onMyRegs: () => _goTo(5),
                onAccount: () => _goTo(6),
              ),
              Expanded(child: IndexedStack(index: webIndex, children: webPages)),
            ],
          ),
        ),
      );
    }

    final safeIndex = _index.clamp(0, mobilePages.length - 1);
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [AppColors.purple, AppColors.cyan]),
                borderRadius: BorderRadius.circular(9),
              ),
              child: const Icon(Icons.sports_esports, size: 18, color: Colors.white),
            ),
            const SizedBox(width: 10),
            const Text('ArenaPlay', style: TextStyle(fontWeight: FontWeight.w800)),
          ],
        ),
      ),
      body: IndexedStack(index: safeIndex, children: mobilePages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: safeIndex,
        onDestinationSelected: _goTo,
        backgroundColor: const Color(0xFF141427),
        indicatorColor: AppColors.purple.withValues(alpha: 0.25),
        destinations: [
          const NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          const NavigationDestination(icon: Icon(Icons.emoji_events_outlined), selectedIcon: Icon(Icons.emoji_events), label: 'Turnamen'),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: _registrations.isNotEmpty,
              label: Text('${_registrations.length}'),
              child: const Icon(Icons.receipt_long_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: _registrations.isNotEmpty,
              label: Text('${_registrations.length}'),
              child: const Icon(Icons.receipt_long),
            ),
            label: 'Pendaftaran',
          ),
          const NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Akun'),
        ],
      ),
    );
  }
}

class _WebTopBar extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onSelect;
  final VoidCallback onBrandTap;
  final VoidCallback onMyRegs;
  final VoidCallback onAccount;
  const _WebTopBar({required this.selected, required this.onSelect, required this.onBrandTap, required this.onMyRegs, required this.onAccount});

  @override
  Widget build(BuildContext context) {
    final items = const ['Home', 'Turnamen', 'Jadwal', 'About', 'Contact'];
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: const BoxDecoration(
        color: Color(0xFF121224),
        border: Border(
          bottom: BorderSide(color: Color(0xFF2A2A42)),
          top: BorderSide(color: Color(0xFF2A2A42)),
        ),
      ),
      child: Align(
        alignment: Alignment.center,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Row(
            children: [
              InkWell(
                onTap: onBrandTap,
                borderRadius: BorderRadius.circular(10),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [AppColors.purple, AppColors.cyan]),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.sports_esports, color: Colors.white, size: 20),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'ArenaPlay',
                      style: TextStyle(color: AppColors.text, fontSize: 20, fontWeight: FontWeight.w800, letterSpacing: 0.3),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Flexible(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (var i = 0; i < items.length; i++)
                        _NavItem(label: items[i], active: selected == i, onTap: () => onSelect(i)),
                      _NavItem(label: 'Pendaftaran Saya', active: selected == 5, onTap: onMyRegs),
                      _NavItem(label: 'Akun', active: selected == 6, onTap: onAccount),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: () => onSelect(1),
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12)),
                child: const Text('Daftar Turnamen'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _NavItem({required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: active ? AppColors.cyan : Colors.transparent, width: 2)),
          ),
          child: Text(
            label,
            style: TextStyle(color: active ? AppColors.cyan : AppColors.muted, fontWeight: active ? FontWeight.w700 : FontWeight.w500, fontSize: 14),
          ),
        ),
      ),
    );
  }
}
