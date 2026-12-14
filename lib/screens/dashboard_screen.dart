part of '../main.dart';

extension _DashboardScreen on _NavoHomeState {
  Widget _dashboard() => ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 22),
        children: [
          Row(
            children: [
              Expanded(
                child: InkWell(
                  onTap: _zoneDialog,
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          zoneInfo.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                            color: ink,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Tap to change monitoring zone',
                          style: TextStyle(fontSize: 10.5, color: muted),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    _date(now),
                    style: const TextStyle(fontSize: 10, color: muted),
                  ),
                  Text(
                    _time(now),
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: ink,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          _Card(
            padding: const EdgeInsets.all(13),
            child: Row(
              children: [
                SizedBox(
                  width: 148,
                  height: 148,
                  child:
                      RiverGauge(level: level, color: riskColor, trend: trend),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Current River Level',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                          color: ink,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _Metric(
                        icon: Icons.schedule,
                        label: 'Last update',
                        value: '14:31:05 (30s ago)',
                      ),
                      _Metric(
                        icon: Icons.sensors,
                        label: 'Sensor status',
                        value: level >= 1.5 ? 'FLOOD ALERT' : 'OK (GREEN LED)',
                        valueColor: level >= 1.5 ? red : green,
                      ),
                      _Metric(
                        icon: Icons.water,
                        label: 'Current tide',
                        value: '(${level.toStringAsFixed(1)}m @ 14:31)',
                      ),
                      _Metric(
                        icon: Icons.trending_up,
                        label: 'High tide',
                        value: '(Max ${zoneInfo.maxTide})',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 11),
          _Card(
            padding: const EdgeInsets.all(13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  level < 1
                      ? 'STATUS: River level is within safe operating limits.'
                      : level < 1.5
                          ? 'ALERT: High peak expected at 15:30.'
                          : 'CRITICAL: Flood threshold exceeded. Avoid C4 Road & riverside.',
                  style: TextStyle(
                    color: riskColor,
                    fontWeight: FontWeight.w800,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  level >= 1.5
                      ? 'ACTION: Evacuation centers at Brgy. Hall are open and on standby.'
                      : 'INFO: River is ${level.toStringAsFixed(1)}m at 14:31. ${level < 1 ? 'Roads remain passable.' : 'Water is rising.'}',
                  style:
                      const TextStyle(color: ink, fontSize: 11.5, height: 1.35),
                ),
              ],
            ),
          ),
          const SizedBox(height: 11),
          _Card(
            padding: const EdgeInsets.all(13),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.map_outlined, color: blue, size: 19),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        zoneInfo.shortLabel,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => refresh(() => tab = 1),
                      child: const Text('Open map'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SizedBox(
                  height: 180,
                  child: FloodMap(
                    level: level,
                    zones: true,
                    sensors: true,
                    evacuation: false,
                    selectedSensor: sensor,
                    onSensor: (v) => refresh(() => sensor = v),
                  ),
                ),
                const SizedBox(height: 8),
                const _LegendRow(),
              ],
            ),
          ),
          const SizedBox(height: 11),
          _Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Emergency Contacts',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Navotas City DRRMO is ready to assist your area.',
                  style: TextStyle(color: muted, fontSize: 11.5),
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: _emergencyDialog,
                  icon: const Icon(Icons.call, size: 17),
                  label: const Text('View emergency hotlines'),
                ),
              ],
            ),
          ),
        ],
      );
}
