part of '../main.dart';

extension _MapScreen on _NavoHomeState {
  Widget _mapView() => ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 22),
        children: [
          const Text(
            'Hyper-Local IoT Flood Map',
            style: TextStyle(
                fontSize: 17, fontWeight: FontWeight.w800, color: ink),
          ),
          const SizedBox(height: 4),
          const Text(
            'Flood conditions and nearby IoT sensors',
            style: TextStyle(color: muted, fontSize: 11.5),
          ),
          const SizedBox(height: 13),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            children: [
              _LayerChip(
                'Flood Zones',
                zonesLayer,
                () => refresh(() => zonesLayer = !zonesLayer),
              ),
              _LayerChip(
                'IoT Sensors',
                sensorsLayer,
                () => refresh(() => sensorsLayer = !sensorsLayer),
              ),
              _LayerChip(
                'Evacuation',
                evacLayer,
                () => refresh(() => evacLayer = !evacLayer),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _Card(
            padding: const EdgeInsets.all(8),
            child: SizedBox(
              height: 330,
              child: FloodMap(
                level: level,
                zones: zonesLayer,
                sensors: sensorsLayer,
                evacuation: evacLayer,
                selectedSensor: sensor,
                onSensor: (v) => refresh(() => sensor = v),
              ),
            ),
          ),
          const SizedBox(height: 12),
          _SensorDetails(sensor: sensor, level: level),
          const SizedBox(height: 12),
          const _LegendRow(),
        ],
      );
}
