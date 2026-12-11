import 'package:material_ui/material_ui.dart';
import '../models/tournament.dart';

IconData iconFor(IconTag tag) {
  switch (tag) {
    case IconTag.mobile:
      return Icons.phone_iphone;
    case IconTag.fire:
      return Icons.local_fire_department;
    case IconTag.target:
      return Icons.gps_fixed;
    case IconTag.bolt:
      return Icons.bolt;
  }
}

String formatRupiah(int value) {
  final s = value.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    final pos = s.length - i;
    buf.write(s[i]);
    if (pos > 1 && pos % 3 == 1) buf.write('.');
  }
  return 'Rp $buf';
}


