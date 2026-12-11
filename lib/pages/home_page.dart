import 'package:material_ui/material_ui.dart';
import '../data/tournaments.dart';
import '../models/tournament.dart';
import '../theme.dart';
import '../widgets/banner_carousel.dart';
import '../widgets/tournament_card.dart';

class HomeContent extends StatelessWidget {
  final void Function(Tournament) onOpenTournament;
  final VoidCallback onSeeAll;
  final bool showInlineList;
  final bool showCarousel;
  const HomeContent({
    super.key,
    required this.onOpenTournament,
    required this.onSeeAll,
    this.showInlineList = true,
    this.showCarousel = true,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            if (showCarousel) ...[
              BannerCarousel(onOpen: onOpenTournament),
              const SizedBox(height: 24),
            ],
            _sectionHeader(
              context,
              title: 'Daftar Turnamen',
              subtitle: 'Pilih turnamen favoritmu dan daftar sekarang.',
              action: TextButton(onPressed: onSeeAll, child: const Text('Lihat semua')),
            ),
            const SizedBox(height: 12),
            _TournamentGrid(onOpen: onOpenTournament),
            const SizedBox(height: 24),
            _whySection(context),
          ],
        ),
      ),
    );
  }

  Widget _sectionHeader(BuildContext context,
      {required String title, required String subtitle, Widget? action}) {
    return Wrap(
      spacing: 12,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      alignment: WrapAlignment.spaceBetween,
      children: [
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 4),
              Text(subtitle, style: const TextStyle(color: AppColors.muted)),
            ],
          ),
        ),
        ?action,
      ],
    );
  }

  Widget _whySection(BuildContext context) {
    final items = const [
      (Icons.verified, 'Kompetitif & Fair', 'Aturan jelas dan panitia aktif menjaga jalannya pertandingan.'),
      (Icons.payments, 'Hadiah Menarik', 'Total hadiah jutaan rupiah untuk setiap turnamen komunitas.'),
      (Icons.support_agent, 'Support Responsif', 'Admin siap membantu proses pendaftaran dan konfirmasi pembayaran.'),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Kenapa ArenaPlay?', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        LayoutBuilder(builder: (context, c) {
          final wide = c.maxWidth >= 800;
          final children = items
              .map((e) => Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFF2A2A42)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: AppColors.purple.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(e.$1, color: AppColors.cyan),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(e.$2, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.text)),
                              const SizedBox(height: 4),
                              Text(e.$3, style: const TextStyle(color: AppColors.muted, fontSize: 12, height: 1.4)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ))
              .toList();
          if (wide) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < children.length; i++) ...[
                  Expanded(child: children[i]),
                  if (i != children.length - 1) const SizedBox(width: 12),
                ],
              ],
            );
          }
          return Column(
            children: [
              for (var i = 0; i < children.length; i++) ...[
                children[i],
                if (i != children.length - 1) const SizedBox(height: 10),
              ],
            ],
          );
        }),
      ],
    );
  }
}

class _TournamentGrid extends StatelessWidget {
  final void Function(Tournament) onOpen;
  const _TournamentGrid({required this.onOpen});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final cross = c.maxWidth >= 980 ? 3 : (c.maxWidth >= 640 ? 2 : 1);
      if (cross == 1) {
        return Column(
          children: [
            for (final t in tournaments) ...[
              TournamentCard(t: t, onTap: () => onOpen(t)),
              const SizedBox(height: 12),
            ],
          ],
        );
      }
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: tournaments.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: cross,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          mainAxisExtent: 250,
        ),
        itemBuilder: (context, i) => TournamentCard(t: tournaments[i], onTap: () => onOpen(tournaments[i])),
      );
    });
  }
}

class TournamentListPage extends StatelessWidget {
  final void Function(Tournament) onOpen;
  const TournamentListPage({super.key, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('Semua Turnamen', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 4),
            const Text('Temukan turnamen yang cocok untuk timmu.', style: TextStyle(color: AppColors.muted)),
            const SizedBox(height: 16),
            _TournamentGrid(onOpen: onOpen),
          ],
        ),
      ),
    );
  }
}
