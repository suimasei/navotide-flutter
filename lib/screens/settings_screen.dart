part of '../main.dart';

extension _SettingsScreen on _NavoHomeState {
  Widget _settings() => ListView(
        padding: const EdgeInsets.fromLTRB(18, 20, 18, 28),
        children: [
          const Text(
            'SETTINGS',
            style: TextStyle(
              color: blue,
              fontSize: 10,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Make NavoTide yours',
            style: TextStyle(
              color: ink,
              fontSize: 22,
              fontWeight: FontWeight.w900,
              letterSpacing: -.5,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Manage your account and app preferences.',
            style: TextStyle(color: muted, fontSize: 12),
          ),
          const SizedBox(height: 18),
          _Card(
            padding: EdgeInsets.zero,
            child: InkWell(
              borderRadius: BorderRadius.circular(15),
              onTap: _showAccountDetails,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 54,
                      height: 54,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [Color(0xFF4AA5D8), navy],
                        ),
                        border: Border.all(color: const Color(0xFFD7EAF7)),
                      ),
                      child: Center(
                        child: Text(
                          _initials(widget.userName),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.userName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: ink,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            widget.userEmail,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontSize: 11, color: muted),
                          ),
                          const SizedBox(height: 7),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEAF4FB),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              widget.role,
                              style: const TextStyle(
                                color: navy,
                                fontSize: 9,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.chevron_right_rounded, color: muted),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          const _SettingsSectionTitle('PREFERENCES'),
          const SizedBox(height: 8),
          _Card(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: Column(
              children: [
                _SettingsSwitch(
                  icon: Icons.notifications_active_outlined,
                  title: 'SMS flood alerts',
                  subtitle: 'Receive important warnings by text',
                  value: sms,
                  onChanged: (value) => refresh(() => sms = value),
                ),
                const Divider(height: 1, indent: 48),
                _SettingsSwitch(
                  icon: Icons.volume_up_outlined,
                  title: 'Critical alert sound',
                  subtitle: 'Play an alert for critical flood levels',
                  value: siren,
                  onChanged: (value) => refresh(() => siren = value),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const _SettingsSectionTitle('APP SETTINGS'),
          const SizedBox(height: 8),
          _Card(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
            child: Column(
              children: [
                _SettingsSwitch(
                  icon: Icons.schedule_rounded,
                  title: 'Automatic time',
                  subtitle: 'Use your device time for live updates',
                  value: liveClock,
                  onChanged: (value) => refresh(() => liveClock = value),
                ),
                const Divider(height: 1, indent: 48),
                _SettingsAction(
                  icon: Icons.support_agent_outlined,
                  title: 'Help & emergency contacts',
                  subtitle: 'Get help or view important numbers',
                  onTap: _emergencyDialog,
                ),
                const Divider(height: 1, indent: 48),
                _SettingsAction(
                  icon: Icons.info_outline_rounded,
                  title: 'About NavoTide',
                  subtitle: 'Version 1.0.0 · Flood warning system',
                  onTap: () => showAboutDialog(
                    context: context,
                    applicationName: 'NavoTide',
                    applicationVersion: '1.0.0',
                    applicationIcon: const _BrandMark(size: 44),
                    children: const [
                      Text(
                        'A hyper-local flood warning app for Navotas City.',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 50,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: red,
                backgroundColor: Colors.white,
                side: const BorderSide(color: Color(0xFFFECACA)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
              ),
              onPressed: _logoutDialog,
              icon: const Icon(Icons.logout_rounded, size: 18),
              label: const Text(
                'Log out',
                style: TextStyle(fontWeight: FontWeight.w800),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text(
              'NAVOTIDE  •  NAVOTAS CITY',
              style: TextStyle(
                color: Color(0xFF94A3B8),
                fontSize: 9,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.1,
              ),
            ),
          ),
        ],
      );

  void _showAccountDetails() => showDialog<void>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Account details'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _AccountDetail(label: 'Name', value: widget.userName),
              const SizedBox(height: 12),
              _AccountDetail(label: 'Email', value: widget.userEmail),
              const SizedBox(height: 12),
              _AccountDetail(label: 'Account type', value: widget.role),
              const SizedBox(height: 12),
              _AccountDetail(label: 'Monitored area', value: zoneInfo.label),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Done'),
            ),
          ],
        ),
      );
}

class _SettingsSectionTitle extends StatelessWidget {
  const _SettingsSectionTitle(this.title);
  final String title;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(left: 3),
        child: Text(
          title,
          style: const TextStyle(
            color: muted,
            fontSize: 10,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
          ),
        ),
      );
}

class _SettingsSwitch extends StatelessWidget {
  const _SettingsSwitch({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title, subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => SizedBox(
        height: 68,
        child: Row(
          children: [
            _SettingsIcon(icon: icon),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: ink,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: muted, fontSize: 10),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 4),
            Switch.adaptive(
              value: value,
              activeTrackColor: blue,
              onChanged: onChanged,
            ),
          ],
        ),
      );
}

class _SettingsAction extends StatelessWidget {
  const _SettingsAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(
          height: 68,
          child: Row(
            children: [
              _SettingsIcon(icon: icon),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: ink,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(color: muted, fontSize: 10),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: muted, size: 21),
            ],
          ),
        ),
      );
}

class _SettingsIcon extends StatelessWidget {
  const _SettingsIcon({required this.icon});
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: const Color(0xFFEAF4FB),
          borderRadius: BorderRadius.circular(11),
        ),
        child: Icon(icon, color: blue, size: 19),
      );
}

class _AccountDetail extends StatelessWidget {
  const _AccountDetail({required this.label, required this.value});
  final String label, value;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              color: muted,
              fontSize: 9,
              fontWeight: FontWeight.w800,
              letterSpacing: .8,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: const TextStyle(
              color: ink,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      );
}
