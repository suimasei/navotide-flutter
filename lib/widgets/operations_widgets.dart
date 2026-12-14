part of '../main.dart';

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({
    required this.name,
    required this.unread,
    required this.onAccount,
    required this.onAlerts,
  });
  final String name;
  final int unread;
  final VoidCallback onAccount, onAlerts;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.fromLTRB(18, 12, 14, 28),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1D4E89), Color(0xFF24639E), Color(0xFF19457A)],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Row(
            children: [
              const _BrandMark(size: 47),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          'NavoTide:',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(width: 6),
                        const _LivePill(),
                      ],
                    ),
                    const Text(
                      'Hyper-Local IoT Warning System',
                      style:
                          TextStyle(color: Color(0xFFDCEEFF), fontSize: 10.5),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onAlerts,
                color: Colors.white,
                icon: Badge(
                  isLabelVisible: unread > 0,
                  label: Text('$unread'),
                  child: const Icon(Icons.notifications_none_rounded),
                ),
              ),
              InkWell(
                onTap: onAccount,
                borderRadius: BorderRadius.circular(30),
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.white.withValues(alpha: .19),
                  child: Text(
                    _initials(name),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
}

class _LivePill extends StatelessWidget {
  const _LivePill();
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
        decoration: BoxDecoration(
          color: Colors.greenAccent.withValues(alpha: .16),
          borderRadius: BorderRadius.circular(7),
          border: Border.all(color: Colors.greenAccent.withValues(alpha: .3)),
        ),
        child: const Text(
          'LIVE',
          style: TextStyle(
            color: Color(0xFFA7F3D0),
            fontWeight: FontWeight.w900,
            fontSize: 8,
            letterSpacing: .6,
          ),
        ),
      );
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({
    required this.index,
    required this.unread,
    required this.onTap,
  });
  final int index, unread;
  final ValueChanged<int> onTap;
  @override
  Widget build(BuildContext context) {
    const items = [
      (Icons.dashboard_rounded, 'Dashboard'),
      (Icons.map_outlined, 'Map'),
      (Icons.notifications_none_rounded, 'Alerts'),
      (Icons.settings_outlined, 'Settings'),
    ];
    return NavigationBar(
      height: 67,
      selectedIndex: index,
      onDestinationSelected: onTap,
      backgroundColor: Colors.white,
      indicatorColor: const Color(0xFFE7F1FA),
      destinations: [
        for (var i = 0; i < items.length; i++)
          NavigationDestination(
            icon: i == 2 && unread > 0
                ? Badge(label: Text('$unread'), child: Icon(items[i].$1))
                : Icon(items[i].$1),
            label: items[i].$2,
          ),
      ],
    );
  }
}

class RiverGauge extends StatelessWidget {
  const RiverGauge({
    required this.level,
    required this.color,
    required this.trend,
  });
  final double level;
  final Color color;
  final String trend;
  @override
  Widget build(BuildContext context) => CustomPaint(
        painter: GaugePainter(level: level, color: color),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${level.toStringAsFixed(1)}M',
                style: const TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.w900,
                  color: ink,
                  letterSpacing: -1,
                ),
              ),
              Text(
                trend,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: .6,
                  color: color,
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      );
}

class GaugePainter extends CustomPainter {
  GaugePainter({required this.level, required this.color});
  final double level;
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = math.min(size.width, size.height) * .42;
    final rect = Rect.fromCircle(center: c, radius: r);
    final colors = [
      green,
      const Color(0xFF84CC16),
      const Color(0xFFFACC15),
      const Color(0xFFF97316),
      red,
    ];
    final start = math.pi * .75;
    final sweep = math.pi * 1.5;
    for (var i = 0; i < 5; i++) {
      canvas.drawArc(
        rect,
        start + sweep * i / 5 + 0.025,
        sweep / 5 - 0.045,
        false,
        Paint()
          ..color = colors[i]
          ..style = PaintingStyle.stroke
          ..strokeWidth = 10
          ..strokeCap = StrokeCap.round,
      );
    }
    canvas.drawCircle(c, r - 12, Paint()..color = const Color(0xFFEAF4FB));
    final fill = (level - .4) / 1.5;
    final waterRect = Rect.fromCircle(center: c, radius: r - 19);
    canvas.save();
    canvas.clipPath(Path()..addOval(waterRect));
    final h = (r - 19) * 2 * (1 - fill * .7);
    canvas.drawRect(
      Rect.fromLTWH(c.dx - (r - 19), c.dy + (r - 19) - h, (r - 19) * 2, h),
      Paint()..color = color.withValues(alpha: .18),
    );
    final wave = Path();
    final base = c.dy + (r - 19) - h;
    wave.moveTo(c.dx - (r - 19), base);
    for (double x = -r + 19; x <= r - 19; x += 3) {
      wave.lineTo(c.dx + x, base + math.sin(x * .11) * 3);
    }
    wave.lineTo(c.dx + r - 19, c.dy + r - 19);
    wave.lineTo(c.dx - r + 19, c.dy + r - 19);
    wave.close();
    canvas.drawPath(wave, Paint()..color = color.withValues(alpha: .45));
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant GaugePainter old) =>
      old.level != level || old.color != color;
}

class FloodMap extends StatelessWidget {
  const FloodMap({
    super.key,
    required this.level,
    required this.zones,
    required this.sensors,
    required this.evacuation,
    required this.selectedSensor,
    required this.onSensor,
  });
  final double level;
  final bool zones, sensors, evacuation;
  final String selectedSensor;
  final ValueChanged<String> onSensor;
  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(13),
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Stack(
              fit: StackFit.expand,
              children: [
                CustomPaint(
                  painter:
                      FloodMapPainter(zones: zones, evacuation: evacuation),
                ),
                if (sensors) ...[
                  _MapPin(
                    left: .16,
                    top: .18,
                    width: constraints.maxWidth,
                    height: constraints.maxHeight,
                    id: 'hall',
                    label: '0.4m',
                    color: green,
                    selected: selectedSensor == 'hall',
                    onTap: onSensor,
                  ),
                  _MapPin(
                    left: .39,
                    top: .43,
                    width: constraints.maxWidth,
                    height: constraints.maxHeight,
                    id: 'zone3',
                    label: '${level.toStringAsFixed(1)}m',
                    color: blue,
                    selected: selectedSensor == 'zone3',
                    onTap: onSensor,
                  ),
                  _MapPin(
                    left: .64,
                    top: .24,
                    width: constraints.maxWidth,
                    height: constraints.maxHeight,
                    id: 'sanroque',
                    label: '0.9m',
                    color: amber,
                    selected: selectedSensor == 'sanroque',
                    onTap: onSensor,
                  ),
                  _MapPin(
                    left: .78,
                    top: .65,
                    width: constraints.maxWidth,
                    height: constraints.maxHeight,
                    id: 'c4',
                    label: '1.5m',
                    color: red,
                    selected: selectedSensor == 'c4',
                    onTap: onSensor,
                  ),
                ],
                if (evacuation)
                  Positioned(
                    left: 9,
                    top: 9,
                    child: _Pill(
                      'EVACUATION CENTERS',
                      const Color(0xFFDCFCE7),
                      green,
                    ),
                  ),
                Positioned(
                  right: 8,
                  bottom: 7,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .92),
                      borderRadius: BorderRadius.circular(7),
                    ),
                    child: const Text(
                      'NAVOTAS CITY • ZONE 3',
                      style: TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.w900,
                        color: navy,
                        letterSpacing: .4,
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      );
}

class _MapPin extends StatelessWidget {
  const _MapPin({
    required this.left,
    required this.top,
    required this.width,
    required this.height,
    required this.id,
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
  });
  final double left, top, width, height;
  final String id, label;
  final Color color;
  final bool selected;
  final ValueChanged<String> onTap;
  @override
  Widget build(BuildContext context) => Positioned(
        left: width * left,
        top: height * top,
        child: GestureDetector(
          onTap: () => onTap(id),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                decoration: BoxDecoration(
                  color: selected ? navy : color,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.white, width: 2),
                  boxShadow: const [
                    BoxShadow(color: Color(0x330F172A), blurRadius: 5),
                  ],
                ),
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              Icon(Icons.location_on, color: color, size: selected ? 25 : 21),
            ],
          ),
        ),
      );
}

class FloodMapPainter extends CustomPainter {
  FloodMapPainter({required this.zones, required this.evacuation});
  final bool zones, evacuation;
  @override
  void paint(Canvas canvas, Size size) {
    final b = Rect.fromLTWH(0, 0, size.width, size.height);
    canvas.drawRect(b, Paint()..color = const Color(0xFFE8EEF0));
    final river = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width * .22, 0)
      ..cubicTo(
        size.width * .16,
        size.height * .3,
        size.width * .28,
        size.height * .47,
        size.width * .19,
        size.height * .7,
      )
      ..cubicTo(
        size.width * .14,
        size.height * .84,
        size.width * .20,
        size.height * .91,
        size.width * .13,
        size.height,
      )
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(river, Paint()..color = const Color(0xFF9DD9F2));
    if (zones) {
      _poly(
          canvas,
          size,
          [
            const Offset(.25, .16),
            const Offset(.54, .11),
            const Offset(.56, .43),
            const Offset(.30, .48),
          ],
          const Color(0x5534D399));
      _poly(
          canvas,
          size,
          [
            const Offset(.27, .51),
            const Offset(.65, .43),
            const Offset(.73, .68),
            const Offset(.31, .78),
          ],
          const Color(0x66FACC15));
      _poly(
          canvas,
          size,
          [
            const Offset(.57, .15),
            const Offset(.91, .17),
            const Offset(.92, .55),
            const Offset(.71, .54),
          ],
          const Color(0x66FB923C));
      _poly(
          canvas,
          size,
          [
            const Offset(.69, .60),
            const Offset(1, .54),
            const Offset(1, 1),
            const Offset(.70, .91),
          ],
          const Color(0x66EF4444));
    }
    final road = Paint()
      ..color = Colors.white
      ..strokeWidth = 3;
    for (var i = 1; i < 7; i++) {
      final y = size.height * i / 7;
      canvas.drawLine(Offset(size.width * .23, y), Offset(size.width, y), road);
    }
    for (var i = 1; i < 5; i++) {
      final x = size.width * (.25 + i * .15);
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), road);
    }
    canvas.drawLine(
      Offset(size.width * .68, size.height),
      Offset(size.width * .98, size.height * .05),
      Paint()
        ..color = const Color(0xFFCBD5E1)
        ..strokeWidth = 8,
    );
    canvas.drawLine(
      Offset(size.width * .68, size.height),
      Offset(size.width * .98, size.height * .05),
      Paint()
        ..color = Colors.white
        ..strokeWidth = 4,
    );
    final tp = TextPainter(
      text: const TextSpan(
        text: 'NAVOTAS RIVER',
        style: TextStyle(
          color: Color(0xFF2568A0),
          fontWeight: FontWeight.w800,
          fontSize: 8,
          letterSpacing: 1,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, Offset(4, size.height * .83));
    if (evacuation) {
      canvas.drawCircle(
        Offset(size.width * .37, size.height * .22),
        9,
        Paint()..color = green,
      );
      final t = TextPainter(
        text: const TextSpan(
          text: 'E',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 10,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      t.paint(canvas, Offset(size.width * .37 - 3, size.height * .22 - 6));
    }
  }

  void _poly(Canvas c, Size s, List<Offset> p, Color color) {
    final path = Path()..moveTo(p[0].dx * s.width, p[0].dy * s.height);
    for (final x in p.skip(1)) {
      path.lineTo(x.dx * s.width, x.dy * s.height);
    }
    path.close();
    c.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant FloodMapPainter old) =>
      old.zones != zones || old.evacuation != evacuation;
}

class _SensorDetails extends StatelessWidget {
  const _SensorDetails({required this.sensor, required this.level});
  final String sensor;
  final double level;
  @override
  Widget build(BuildContext context) {
    final map = {
      'hall': (
        'Node #NT-01: Brgy. San Roque Hall',
        'SAFE',
        '0.40 m',
        'All Vehicles',
        '98%',
        green,
      ),
      'zone3': (
        'Node #NT-03: Brgy. San Roque (Zone 3)',
        'RISING',
        '${level.toStringAsFixed(2)} m',
        'Light Vehicles',
        '94%',
        blue,
      ),
      'sanroque': (
        'Node #NT-02: San Roque Street',
        'CAUTION',
        '0.90 m',
        'Passable w/ Care',
        '91%',
        amber,
      ),
      'c4': (
        'Node #NT-04: C4 Road Underpass',
        'FLOODED',
        '1.50 m',
        'Not Passable',
        '89%',
        red,
      ),
    };
    final d = map[sensor]!;
    return _Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.sensors, color: d.$6, size: 19),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  d.$1,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
              ),
              _Pill(d.$2, d.$6.withValues(alpha: .12), d.$6),
            ],
          ),
          const Divider(height: 20),
          Row(
            children: [
              Expanded(child: _InfoValue('WATER DEPTH', d.$3)),
              Expanded(child: _InfoValue('ROAD ACCESS', d.$4)),
              Expanded(child: _InfoValue('BATTERY', d.$5)),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoValue extends StatelessWidget {
  const _InfoValue(this.label, this.value);
  final String label, value;
  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 8.5,
              color: muted,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 10.5,
              color: ink,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      );
}

class _LayerChip extends StatelessWidget {
  const _LayerChip(this.label, this.active, this.onTap);
  final String label;
  final bool active;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => ActionChip(
        label: Text(
          label,
          style: TextStyle(
            fontSize: 10.5,
            color: active ? Colors.white : ink,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: active ? blue : Colors.white,
        side: BorderSide(color: active ? blue : const Color(0xFFE2E8F0)),
        onPressed: onTap,
        visualDensity: VisualDensity.compact,
      );
}

class _Pill extends StatelessWidget {
  const _Pill(this.label, this.bg, this.fg);
  final String label;
  final Color bg, fg;
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: fg,
            fontSize: 9,
            fontWeight: FontWeight.w900,
            letterSpacing: .4,
          ),
        ),
      );
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor = ink,
  });
  final IconData icon;
  final String label, value;
  final Color valueColor;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: 7),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 13, color: muted),
            const SizedBox(width: 5),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: const TextStyle(fontSize: 9.5, color: muted)),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      color: valueColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

class _LegendRow extends StatelessWidget {
  const _LegendRow();
  @override
  Widget build(BuildContext context) => const Wrap(
        spacing: 12,
        runSpacing: 7,
        children: [
          _LegendDot(green, 'Safe'),
          _LegendDot(Color(0xFFFACC15), 'Caution'),
          _LegendDot(Color(0xFFFB923C), 'Warning'),
          _LegendDot(red, 'Flooded'),
        ],
      );
}

class _LegendDot extends StatelessWidget {
  const _LegendDot(this.color, this.text);
  final Color color;
  final String text;
  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 5),
          Text(text, style: const TextStyle(fontSize: 9.5, color: muted)),
        ],
      );
}

class _AlertCard extends StatelessWidget {
  const _AlertCard({
    required this.icon,
    required this.color,
    required this.title,
    required this.description,
    required this.time,
    required this.unread,
  });
  final IconData icon;
  final Color color;
  final String title, description, time;
  final bool unread;
  @override
  Widget build(BuildContext context) => _Card(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 35,
              height: 35,
              decoration: BoxDecoration(
                color: color.withValues(alpha: .1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: ink,
                          ),
                        ),
                      ),
                      if (unread)
                        Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            color: Color(0xFFE56B6F),
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 10.5,
                      height: 1.35,
                      color: muted,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    time,
                    style: const TextStyle(
                        fontSize: 9.5, color: Color(0xFF94A3B8)),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

class ForecastPainter extends CustomPainter {
  ForecastPainter({required this.level});
  final double level;
  @override
  void paint(Canvas canvas, Size size) {
    final pad = const EdgeInsets.fromLTRB(33, 12, 10, 28);
    final w = size.width - pad.horizontal, h = size.height - pad.vertical;
    final origin = Offset(pad.left, pad.top);
    final grid = Paint()
      ..color = const Color(0xFFE2E8F0)
      ..strokeWidth = 1;
    for (var i = 0; i < 5; i++) {
      final y = origin.dy + h * i / 4;
      canvas.drawLine(Offset(origin.dx, y), Offset(origin.dx + w, y), grid);
    }
    final pts = <Offset>[];
    for (var i = 0; i <= 24; i++) {
      final x = origin.dx + w * i / 24;
      final phase = i / 24;
      final v =
          level * .55 + .42 + math.sin((phase * math.pi * 1.5) - .9) * .27;
      final normalized = ((v - .4) / 1.6).clamp(0.0, 1.0).toDouble();
      final y = origin.dy + h * (1 - normalized);
      pts.add(Offset(x, y));
    }
    final line = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (final p in pts.skip(1)) {
      line.lineTo(p.dx, p.dy);
    }
    final area = Path.from(line)
      ..lineTo(origin.dx + w, origin.dy + h)
      ..lineTo(origin.dx, origin.dy + h)
      ..close();
    canvas.drawPath(
      area,
      Paint()
        ..shader = LinearGradient(
          colors: [blue.withValues(alpha: .22), blue.withValues(alpha: .01)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(Rect.fromLTWH(origin.dx, origin.dy, w, h)),
    );
    canvas.drawPath(
      line,
      Paint()
        ..color = blue
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );
    for (var i = 0; i < 4; i++) {
      final tp = TextPainter(
        text: TextSpan(
          text: ['0.4m', '0.8m', '1.2m', '1.6m'][3 - i],
          style: const TextStyle(fontSize: 9, color: muted),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(0, origin.dy + h * i / 4 - 5));
    }
    for (var i = 0; i < 4; i++) {
      final tp = TextPainter(
        text: TextSpan(
          text: ['14:00', '16:00', '18:00', '20:00'][i],
          style: const TextStyle(fontSize: 9, color: muted),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(
        canvas,
        Offset(origin.dx + w * i / 3 - tp.width / 2, origin.dy + h + 8),
      );
    }
    final cur = pts.first;
    canvas.drawCircle(cur, 5, Paint()..color = Colors.white);
    canvas.drawCircle(cur, 3.2, Paint()..color = blue);
  }

  @override
  bool shouldRepaint(covariant ForecastPainter old) => old.level != level;
}

class _Hotline extends StatelessWidget {
  const _Hotline(this.name, this.number);
  final String name, number;
  @override
  Widget build(BuildContext context) => ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const CircleAvatar(
          backgroundColor: Color(0xFFFFF1F2),
          child: Icon(Icons.call, color: red, size: 18),
        ),
        title: Text(
          name,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
        ),
        subtitle: Text(number),
        trailing: IconButton(
          onPressed: () => _toast(context, 'Calling $number…'),
          icon: const Icon(Icons.phone_in_talk_outlined, color: blue),
        ),
      );
}

void _toast(BuildContext context, String message) =>
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF0F172A),
        duration: const Duration(seconds: 2),
      ),
    );
String _initials(String name) {
  final p = name.trim().split(RegExp(r'\s+'));
  if (p.isEmpty) return 'NT';
  return p.take(2).map((x) => x.isEmpty ? '' : x[0].toUpperCase()).join();
}

String _date(DateTime d) => '${_month(d.month)} ${d.day}, ${d.year}';
String _time(DateTime d) =>
    '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}:${d.second.toString().padLeft(2, '0')}';
String _month(int m) => const [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ][m - 1];
