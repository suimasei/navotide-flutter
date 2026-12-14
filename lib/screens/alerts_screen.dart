part of '../main.dart';

extension _AlertsScreen on _NavoHomeState {
  Widget _alerts() => ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 22),
        children: [
          const Text(
            'Alerts & Tide Forecast',
            style: TextStyle(
                fontSize: 17, fontWeight: FontWeight.w800, color: ink),
          ),
          const SizedBox(height: 4),
          const Text(
            'Local conditions and warning notifications',
            style: TextStyle(fontSize: 11.5, color: muted),
          ),
          const SizedBox(height: 13),
          _Card(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '6-Hour Tide & River Level Forecast',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                    color: ink,
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 190,
                  child: CustomPaint(
                    painter: ForecastPainter(level: level),
                    child: const SizedBox.expand(),
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Forecast simulation • Updated 14:31',
                  style: TextStyle(fontSize: 10, color: muted),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Recent notifications',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: ink,
                  ),
                ),
              ),
              TextButton(
                onPressed: () => refresh(() => unread = 0),
                child: const Text('Mark all read'),
              ),
            ],
          ),
          _AlertCard(
            icon: Icons.trending_up,
            color: amber,
            title: 'River level is rising',
            description:
                'Zone 3 sensor detected a rising water level of ${level.toStringAsFixed(1)}m.',
            time: '2 min ago',
            unread: unread > 0,
          ),
          const SizedBox(height: 9),
          const _AlertCard(
            icon: Icons.water_drop,
            color: blue,
            title: 'High tide forecast',
            description: 'The next high tide is expected around 15:30.',
            time: '18 min ago',
            unread: false,
          ),
          const SizedBox(height: 9),
          const _AlertCard(
            icon: Icons.check_circle,
            color: green,
            title: 'Sensor network operational',
            description:
                'All 4 monitoring nodes reported healthy battery and connectivity.',
            time: '1 hr ago',
            unread: false,
          ),
          if (level >= 1.5) ...[
            const SizedBox(height: 9),
            const _AlertCard(
              icon: Icons.warning_amber_rounded,
              color: red,
              title: 'Flood threshold exceeded',
              description:
                  'Avoid C4 Road and riverside routes. Evacuation centers are on standby.',
              time: 'Now',
              unread: true,
            ),
          ],
        ],
      );
}
