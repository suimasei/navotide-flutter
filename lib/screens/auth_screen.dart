part of '../main.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final email = TextEditingController(text: 'zyann.condino@navotas.ph');
  final password = TextEditingController();
  final name = TextEditingController();
  final mobile = TextEditingController();
  bool register = false;
  bool hidePassword = true;
  bool rememberMe = true;
  String zone = 'san_roque_3';

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    name.dispose();
    mobile.dispose();
    super.dispose();
  }

  void enter({bool official = false}) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => NavoHome(
          userName: official
              ? 'Ramon Reyes'
              : (name.text.trim().isEmpty
                  ? 'Zyann Kyle Condino'
                  : name.text.trim()),
          userEmail: official ? 'drrmo@navotas.gov.ph' : email.text.trim(),
          role: official ? 'Barangay Official' : 'Resident',
          zoneKey: zone,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.viewInsetsOf(context).bottom;
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: ColoredBox(color: page)),
          const Positioned(
            top: -70,
            right: -60,
            child: _Ring(size: 230, color: Color(0x1838BDF8)),
          ),
          SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: bottom > 0 ? bottom + 18 : 24),
              child: Column(
                children: [
                  _OceanHero(compact: true),
                  Transform.translate(
                    offset: const Offset(0, -28),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: _Card(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF1F5F9),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Row(
                                children: [
                                  _AuthTab(
                                    label: 'Sign In',
                                    active: !register,
                                    onTap: () =>
                                        setState(() => register = false),
                                  ),
                                  _AuthTab(
                                    label: 'Register',
                                    active: register,
                                    onTap: () =>
                                        setState(() => register = true),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              register
                                  ? 'Create Resident Account'
                                  : 'Welcome back',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 17,
                                color: ink,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              register
                                  ? 'Get hyper-local SMS & app flood warnings'
                                  : 'Sign in to monitor live river & flood alerts',
                              style: const TextStyle(
                                fontSize: 12,
                                color: muted,
                              ),
                            ),
                            const SizedBox(height: 16),
                            if (register) ...[
                              _Field(
                                label: 'Full Name',
                                hint: 'e.g. Maria Clara Santos',
                                controller: name,
                              ),
                              const SizedBox(height: 12),
                              _Field(
                                label: 'Mobile Number (SMS Alerts)',
                                hint: '09XX-XXX-XXXX',
                                controller: mobile,
                                keyboard: TextInputType.phone,
                              ),
                              const SizedBox(height: 12),
                              _ZoneDropdown(
                                value: zone,
                                onChanged: (v) => setState(() => zone = v),
                              ),
                              const SizedBox(height: 12),
                            ] else ...[
                              _Field(
                                label: 'Email or Mobile',
                                hint: 'zyann.condino@navotas.ph',
                                controller: email,
                                leading: const Icon(
                                  Icons.person_outline,
                                  size: 19,
                                  color: Color(0xFF94A3B8),
                                ),
                              ),
                              const SizedBox(height: 12),
                            ],
                            _Field(
                              label: 'Password',
                              hint: 'Enter password',
                              controller: password,
                              obscure: hidePassword,
                              leading: const Icon(
                                Icons.lock_outline,
                                size: 18,
                                color: Color(0xFF94A3B8),
                              ),
                              trailing: IconButton(
                                visualDensity: VisualDensity.compact,
                                onPressed: () => setState(
                                  () => hidePassword = !hidePassword,
                                ),
                                icon: Icon(
                                  hidePassword
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  size: 19,
                                  color: muted,
                                ),
                              ),
                            ),
                            if (!register) ...[
                              const SizedBox(height: 9),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Checkbox(
                                        value: rememberMe,
                                        visualDensity: VisualDensity.compact,
                                        materialTapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                        activeColor: blue,
                                        onChanged: (value) => setState(
                                          () => rememberMe = value ?? false,
                                        ),
                                      ),
                                      const SizedBox(width: 3),
                                      const Text(
                                        'Keep me signed in',
                                        style: TextStyle(
                                          fontSize: 11.5,
                                          color: muted,
                                        ),
                                      ),
                                    ],
                                  ),
                                  TextButton(
                                    style: TextButton.styleFrom(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 2,
                                        vertical: 6,
                                      ),
                                      minimumSize: Size.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                    onPressed: () => _toast(
                                      context,
                                      'Password reset link sent via SMS.',
                                    ),
                                    child: const Text(
                                      'Forgot password?',
                                      style: TextStyle(fontSize: 11.5),
                                    ),
                                  ),
                                ],
                              ),
                            ] else
                              const SizedBox(height: 14),
                            _PrimaryButton(
                              label: register
                                  ? 'Create Account & Continue'
                                  : 'Sign In',
                              onPressed: () => enter(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(28, 0, 28, 20),
                    child: Text(
                      'Navotas City Disaster Risk Reduction & Management Office • Offline SMS Fallback Ready',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 10.5,
                        color: muted,
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
