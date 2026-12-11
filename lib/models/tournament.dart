class Tournament {
  final String id;
  final String name;
  final String game;
  final String date;
  final String time;
  final String prize;
  final int fee;
  final int slots;
  final int filled;
  final int teamSize;
  final String description;
  final List<String> rules;
  final List<String> prizeBreakdown;
  final IconTag icon;
  final BannerStyle banner;

  const Tournament({
    required this.id,
    required this.name,
    required this.game,
    required this.date,
    required this.time,
    required this.prize,
    required this.fee,
    required this.slots,
    required this.filled,
    required this.teamSize,
    required this.description,
    required this.rules,
    required this.prizeBreakdown,
    required this.icon,
    required this.banner,
  });

  int get remaining => slots - filled;
  double get fillRatio => filled / slots;
}

enum IconTag { mobile, fire, target, bolt }

class BannerStyle {
  final int colorA;
  final int colorB;
  final String tag;
  const BannerStyle(this.colorA, this.colorB, this.tag);
}

class Registration {
  final String id;
  final String tournamentId;
  final String tournamentName;
  final String game;
  final String teamName;
  final String captain;
  final String whatsapp;
  final String email;
  final List<TeamMember> members;
  final DateTime createdAt;
  final String status;

  const Registration({
    required this.id,
    required this.tournamentId,
    required this.tournamentName,
    required this.game,
    required this.teamName,
    required this.captain,
    required this.whatsapp,
    required this.email,
    required this.members,
    required this.createdAt,
    required this.status,
  });
}

class TeamMember {
  final String nickname;
  final String gameId;
  const TeamMember({required this.nickname, required this.gameId});
}


