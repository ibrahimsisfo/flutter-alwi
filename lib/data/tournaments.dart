import '../models/tournament.dart';

const tournaments = <Tournament>[
  Tournament(
    id: 'mlbb',
    name: 'MLBB Community Cup',
    game: 'Mobile Legends',
    date: '20 Des 2026',
    time: '10:00 WIB',
    prize: 'Rp 5.000.000',
    fee: 50000,
    slots: 32,
    filled: 24,
    teamSize: 5,
    description:
        'Turnamen Mobile Legends tingkat komunitas untuk tim amatir dan semi-pro. '
        'Format bracket single elimination, best of 1 di babak awal dan best of 3 di final. '
        'Pertandingan disiarkan langsung di channel komunitas ArenaPlay.',
    rules: [
      'Setiap tim wajib terdiri dari 5 pemain inti dan maksimal 1 cadangan.',
      'Pemain hanya boleh terdaftar di satu tim.',
      'Gunakan akun asli, dilarang memakai joki atau cheat.',
      'Wajib hadir 15 menit sebelum jadwal pertandingan.',
      'Keputusan panitia bersifat final.',
    ],
    prizeBreakdown: ['Juara 1: Rp 2.500.000', 'Juara 2: Rp 1.500.000', 'Juara 3: Rp 1.000.000'],
    icon: IconTag.mobile,
    banner: BannerStyle(0xFF6D28D9, 0xFF0EA5E9, 'MOBA'),
  ),
  Tournament(
    id: 'ff',
    name: 'Free Fire Clash',
    game: 'Free Fire',
    date: '22 Des 2026',
    time: '13:00 WIB',
    prize: 'Rp 3.000.000',
    fee: 35000,
    slots: 48,
    filled: 41,
    teamSize: 4,
    description:
        'Adu strategi dan refleks di Free Fire Clash. Mode squad dengan sistem poin '
        'akumulasi selama 4 ronde. Cocok untuk tim yang ingin unjuk kemampuan di panggung kompetitif.',
    rules: [
      'Satu tim terdiri dari 4 pemain inti.',
      'Dilarang menggunakan emulator atau tools pihak ketiga.',
      'Nickname wajib sama dengan yang didaftarkan.',
      'Keterlambatan lebih dari 10 menit dianggap gugur.',
      'Panitia berhak mendiskualifikasi tim yang melanggar aturan.',
    ],
    prizeBreakdown: ['Juara 1: Rp 1.500.000', 'Juara 2: Rp 900.000', 'Juara 3: Rp 600.000'],
    icon: IconTag.fire,
    banner: BannerStyle(0xFFF97316, 0xFFDC2626, 'BATTLE ROYALE'),
  ),
  Tournament(
    id: 'pubg',
    name: 'PUBG Mobile Squad War',
    game: 'PUBG Mobile',
    date: '27 Des 2026',
    time: '15:00 WIB',
    prize: 'Rp 4.000.000',
    fee: 40000,
    slots: 24,
    filled: 10,
    teamSize: 4,
    description:
        'Squad War menghadirkan pertempuran sengit di Erangel dan Miramar. '
        'Kumpulkan poin tertinggi lewat placement dan eliminasi untuk jadi yang terbaik.',
    rules: [
      'Satu tim terdiri dari 4 pemain.',
      'Wajib menggunakan perangkat mobile, bukan emulator.',
      'Dilarang melakukan teaming dengan tim lain.',
      'Screenshot hasil wajib dikirim setelah match.',
      'Keputusan admin final dan tidak dapat diganggu gugat.',
    ],
    prizeBreakdown: ['Juara 1: Rp 2.000.000', 'Juara 2: Rp 1.200.000', 'Juara 3: Rp 800.000'],
    icon: IconTag.target,
    banner: BannerStyle(0xFF059669, 0xFF0F766E, 'TACTICAL'),
  ),
  Tournament(
    id: 'valo',
    name: 'Valorant Spike Rush',
    game: 'Valorant',
    date: '29 Des 2026',
    time: '18:00 WIB',
    prize: 'Rp 6.000.000',
    fee: 75000,
    slots: 16,
    filled: 9,
    teamSize: 5,
    description:
        'Turnamen Valorant untuk tim yang siap adu aim dan strategi. '
        'Format single elimination, best of 1, dengan final best of 3. '
        'Buka untuk semua rank.',
    rules: [
      'Satu tim terdiri dari 5 pemain inti dan 1 cadangan opsional.',
      'Semua pemain wajib berada di server Asia Pasifik.',
      'Dilarang menggunakan script, bug exploit, atau cheat.',
      'Pause hanya diperbolehkan maksimal 2 kali per map.',
      'Komunikasi dengan panitia melalui WhatsApp kapten.',
    ],
    prizeBreakdown: ['Juara 1: Rp 3.000.000', 'Juara 2: Rp 2.000.000', 'Juara 3: Rp 1.000.000'],
    icon: IconTag.bolt,
    banner: BannerStyle(0xFFE11D48, 0xFF7C3AED, 'FPS'),
  ),
];


