class Stats {
  const Stats({
    required this.hp,
    required this.atk,
    required this.def,
    required this.speAtk,
    required this.speDef,
    required this.vit,
  });

  factory Stats.fromJson(Map<String, dynamic> json) {
    return Stats(
      hp: json['hp'] as int,
      atk: json['atk'] as int,
      def: json['def'] as int,
      speAtk: json['spe_atk'] as int,
      speDef: json['spe_def'] as int,
      vit: json['vit'] as int,
    );
  }

  final int hp;
  final int atk;
  final int def;
  final int speAtk;
  final int speDef;
  final int vit;
}
