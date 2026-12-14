part of '../main.dart';

class ZoneInfo {
  const ZoneInfo(this.label, this.shortLabel, this.level, this.maxTide);
  final String label;
  final String shortLabel;
  final double level;
  final String maxTide;
}

const zones = <String, ZoneInfo>{
  'san_roque_3': ZoneInfo(
    'Navotas City | Brgy. San Roque | Zone 3',
    'Brgy. San Roque (Zone 3)',
    1.2,
    '1.6m @ 15:30',
  ),
  'san_roque_1': ZoneInfo(
    'Navotas City | Brgy. San Roque | Zone 1',
    'Brgy. San Roque (Zone 1)',
    .9,
    '1.3m @ 15:30',
  ),
  'tangos_north': ZoneInfo(
    'Navotas City | Brgy. Tangos North | Zone 2',
    'Brgy. Tangos North (Zone 2)',
    1.5,
    '1.8m @ 15:30',
  ),
  'daanghari': ZoneInfo(
    'Navotas City | Brgy. Daanghari | Zone 4',
    'Brgy. Daanghari (Zone 4)',
    .7,
    '1.1m @ 15:30',
  ),
};
