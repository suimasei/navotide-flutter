part of '../main.dart';

class _OceanHero extends StatelessWidget {
  const _OceanHero({this.compact = false});
  final bool compact;
  @override
  Widget build(BuildContext context) => Container(
        width: double.infinity,
        padding:
            EdgeInsets.fromLTRB(24, compact ? 40 : 24, 24, compact ? 70 : 28),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1D4E89), Color(0xFF24639E), Color(0xFF19457A)],
          ),
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(36)),
        ),
        child: Stack(
          children: [
            const Positioned(
              right: -40,
              top: -60,
              child: _Ring(size: 180, color: Color(0x1938BDF8)),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (compact) ...[
                    const _NetworkPill(),
                    const SizedBox(height: 20)
                  ],
                  _BrandMark(size: compact ? 84 : 72),
                  const SizedBox(height: 12),
                  const Text(
                    'NavoTide:',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -.5,
                    ),
                  ),
                  const SizedBox(height: 1),
                  Text(
                    compact
                        ? 'Hyper-Local IoT Warning System'
                        : 'Hyper-Local Flood Warning',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 11.5,
                      color: Color(0xFFE0F2FE),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({this.size = 48});
  final double size;
  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF102C54),
          border: Border.all(color: sky.withValues(alpha: .6), width: 1.5),
          boxShadow: [
            BoxShadow(color: sky.withValues(alpha: .16), blurRadius: 18)
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Image.asset(
          'assets/navotide_logo.png',
          width: size,
          height: size,
          fit: BoxFit.cover,
        ),
      );
}

class _NetworkPill extends StatelessWidget {
  const _NetworkPill();
  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: .13),
          border: Border.all(color: Colors.white24),
          borderRadius: BorderRadius.circular(30),
        ),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.circle, size: 7, color: Color(0xFF34D399)),
            SizedBox(width: 6),
            Text(
              'NAVOTAS CITY DRRMO NETWORK',
              style: TextStyle(
                color: Color(0xFFE0F2FE),
                fontSize: 9,
                fontWeight: FontWeight.w800,
                letterSpacing: .7,
              ),
            ),
          ],
        ),
      );
}

class _Ring extends StatelessWidget {
  const _Ring({required this.size, required this.color});
  final double size;
  final Color color;
  @override
  Widget build(BuildContext context) => IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 1.4),
          ),
        ),
      );
}

class _AuthTab extends StatelessWidget {
  const _AuthTab({
    required this.label,
    required this.active,
    required this.onTap,
  });
  final String label;
  final bool active;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Expanded(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: active ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              boxShadow: active
                  ? const [BoxShadow(color: Color(0x120F172A), blurRadius: 5)]
                  : null,
            ),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w800,
                color: active ? navy : muted,
              ),
            ),
          ),
        ),
      );
}

class _Card extends StatelessWidget {
  const _Card({required this.child, this.padding = const EdgeInsets.all(14)});
  final Widget child;
  final EdgeInsets padding;
  @override
  Widget build(BuildContext context) => Container(
        padding: padding,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0C0F172A),
              blurRadius: 15,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: child,
      );
}

class _Field extends StatelessWidget {
  const _Field({
    required this.label,
    required this.hint,
    required this.controller,
    this.obscure = false,
    this.trailing,
    this.leading,
    this.keyboard,
  });
  final String label, hint;
  final TextEditingController controller;
  final bool obscure;
  final Widget? trailing;
  final Widget? leading;
  final TextInputType? keyboard;
  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label.toUpperCase(),
                style: const TextStyle(
                  color: muted,
                  fontWeight: FontWeight.w800,
                  fontSize: 11,
                  letterSpacing: .8,
                ),
              ),
            ],
          ),
          const SizedBox(height: 5),
          TextField(
            controller: controller,
            obscureText: obscure,
            keyboardType: keyboard,
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: leading,
              prefixIconConstraints: const BoxConstraints(minWidth: 40),
              suffixIcon: trailing,
              filled: true,
              fillColor: const Color(0xFFF8FAFC),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 13,
                vertical: 14,
              ),
              hintStyle:
                  const TextStyle(color: Color(0xFF94A3B8), fontSize: 12),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: blue, width: 1.4),
              ),
            ),
          ),
        ],
      );
}

class _ZoneDropdown extends StatelessWidget {
  const _ZoneDropdown({required this.value, required this.onChanged});
  final String value;
  final ValueChanged<String> onChanged;
  @override
  Widget build(BuildContext context) => DropdownButtonFormField<String>(
        initialValue: value,
        isExpanded: true,
        decoration: InputDecoration(
          labelText: 'Barangay & Zone',
          filled: true,
          fillColor: const Color(0xFFF8FAFC),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(11),
            borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
          ),
        ),
        items: zones.entries
            .map(
              (e) => DropdownMenuItem(
                value: e.key,
                child: Text(
                  e.value.label,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            )
            .toList(),
        onChanged: (v) {
          if (v != null) onChanged(v);
        },
      );
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({required this.label, required this.onPressed});
  final String label;
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) => SizedBox(
        height: 52,
        child: FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: blue,
            foregroundColor: Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            elevation: 3,
          ),
          onPressed: onPressed,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style:
                    const TextStyle(fontWeight: FontWeight.w800, fontSize: 13),
              ),
              const SizedBox(width: 10),
              const Icon(Icons.arrow_forward, size: 17),
            ],
          ),
        ),
      );
}
