part of '../main.dart';

class NavoHome extends StatefulWidget {
  const NavoHome({
    super.key,
    required this.userName,
    required this.userEmail,
    required this.role,
    required this.zoneKey,
  });
  final String userName, userEmail, role, zoneKey;
  @override
  State<NavoHome> createState() => _NavoHomeState();
}

class _NavoHomeState extends State<NavoHome> {
  int tab = 0;
  int unread = 2;
  double level = 1.2;
  late String zoneKey;
  String sensor = 'zone3';
  bool zonesLayer = true, sensorsLayer = true, evacLayer = false;
  bool sms = true, siren = true, liveClock = false;
  late Timer clockTimer;
  DateTime now = DateTime(2026, 3, 21, 14, 31, 5);

  @override
  void initState() {
    super.initState();
    zoneKey = widget.zoneKey;
    clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted && liveClock) setState(() => now = DateTime.now());
    });
  }

  @override
  void dispose() {
    clockTimer.cancel();
    super.dispose();
  }

  ZoneInfo get zoneInfo => zones[zoneKey]!;
  Color get riskColor => level < 1
      ? green
      : level < 1.5
          ? amber
          : red;
  String get trend => level < 1
      ? 'NORMAL'
      : level < 1.5
          ? 'RISING'
          : 'CRITICAL';

  void setLevel(double value, {bool toast = false}) {
    setState(() => level = value.clamp(.4, 1.9).toDouble());
    if (toast)
      _toast(
        context,
        'Simulated water level set to ${level.toStringAsFixed(1)}m',
      );
  }

  void refresh(VoidCallback update) => setState(update);

  void setZone(String value) {
    setState(() {
      zoneKey = value;
      level = zones[value]!.level;
    });
    _toast(context, 'Updated monitoring location');
  }

  void logout() => Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const AuthScreen()),
        (_) => false,
      );

  @override
  Widget build(BuildContext context) {
    final views = [_dashboard(), _mapView(), _alerts(), _settings()];
    return Scaffold(
      body: Column(
        children: [
          _HomeHeader(
            name: widget.userName,
            unread: unread,
            onAccount: _accountDialog,
            onAlerts: () => setState(() => tab = 2),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(25),
              ),
              child: ColoredBox(
                color: page,
                child: SafeArea(
                  top: false,
                  child: IndexedStack(index: tab, children: views),
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _BottomNav(
        index: tab,
        unread: unread,
        onTap: (v) => setState(() => tab = v),
      ),
    );
  }

  void _accountDialog() => showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        backgroundColor: Colors.white,
        builder: (ctx) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 8, 22, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: CircleAvatar(
                    backgroundColor: blue,
                    child: Text(
                      _initials(widget.userName),
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                  title: Text(
                    widget.userName,
                    style: const TextStyle(fontWeight: FontWeight.w800),
                  ),
                  subtitle: Text(widget.userEmail),
                ),
                ListTile(
                  leading: const Icon(Icons.settings_outlined),
                  title: const Text('Account & sensor settings'),
                  onTap: () {
                    Navigator.pop(ctx);
                    setState(() => tab = 3);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.logout, color: red),
                  title: const Text('Log out', style: TextStyle(color: red)),
                  onTap: () {
                    Navigator.pop(ctx);
                    logout();
                  },
                ),
              ],
            ),
          ),
        ),
      );
  void _zoneDialog() => showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        backgroundColor: Colors.white,
        builder: (ctx) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Select IoT Monitoring Zone',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
                ),
                const SizedBox(height: 10),
                ...zones.entries.map(
                  (e) => ListTile(
                    leading: Icon(
                      Icons.location_on_outlined,
                      color: e.key == zoneKey ? blue : muted,
                    ),
                    title: Text(
                      e.value.label,
                      style: const TextStyle(fontSize: 12),
                    ),
                    trailing: e.key == zoneKey
                        ? const Icon(Icons.check_circle, color: green)
                        : null,
                    onTap: () {
                      Navigator.pop(ctx);
                      setZone(e.key);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      );
  void _emergencyDialog() => showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        backgroundColor: Colors.white,
        builder: (ctx) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Navotas Emergency Hotlines',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
                ),
                const SizedBox(height: 12),
                const _Hotline('Navotas City DRRMO', '(02) 8281-1111'),
                const _Hotline('National Emergency Hotline', '911'),
                const _Hotline('Navotas Rescue', '(02) 8281-1111'),
              ],
            ),
          ),
        ),
      );
  void _logoutDialog() => showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Log out of NavoTide?'),
          content:
              const Text('You can sign in again to view local flood alerts.'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(ctx);
                logout();
              },
              child: const Text('Log out'),
            ),
          ],
        ),
      );
}
