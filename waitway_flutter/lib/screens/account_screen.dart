// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../theme/waitway_theme.dart';
import '../widgets/glass_surface.dart';
import '../widgets/motion_details.dart';
import '../widgets/wave_graphics.dart';

/// Full-screen account experience preview with a local demo profile.
class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  bool _signUp = false;
  bool _showCode = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  void _continue() {
    if (!_form.currentState!.validate()) return;
    final name = _signUp
        ? _name.text.trim()
        : _email.text.trim().split('@').first;
    Navigator.of(context).pop(name);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          const RoseBackdrop(),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final wide = constraints.maxWidth >= 850;
                return SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: wide ? 48 : 20,
                    vertical: 24,
                  ),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 48,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1100),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: TextButton.icon(
                                onPressed: () => Navigator.of(context).pop(),
                                icon: const Icon(Icons.arrow_back_rounded),
                                label: const Text('Back to WaitWay'),
                              ),
                            ),
                            const SizedBox(height: 24),
                            if (wide)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(child: _brand()),
                                  const SizedBox(width: 48),
                                  Expanded(child: _formCard()),
                                ],
                              )
                            else ...[
                              _brand(),
                              const SizedBox(height: 24),
                              _formCard(),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _brand() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const BrandReveal(child: WaitWayLogoMark(size: 76)),
      const SizedBox(height: 14),
      WaitWayWordmark(style: Theme.of(context).textTheme.displayLarge),
      const SizedBox(height: 10),
      Text(
        'Know the wait. Plan your day.',
        style: Theme.of(
          context,
        ).textTheme.headlineMedium?.copyWith(color: WaitWayTheme.roseSoft),
      ),
      const SizedBox(height: 10),
      const Text(
        'Discover quieter visit times and share queue updates with your community.',
        style: TextStyle(color: WaitWayTheme.softText, height: 1.5),
      ),
    ],
  );

  Widget _formCard() => GlassPanel(
    padding: const EdgeInsets.all(24),
    child: Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            _showCode
                ? 'Email code'
                : _signUp
                ? 'Create your profile'
                : 'Welcome back',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: 12),
          if (_showCode) ...[
            Text(
              'Email code delivery is not connected in this preview. You can still explore with a local demo profile.',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: WaitWayTheme.softText),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _continue,
              child: const Text('Continue to demo'),
            ),
            TextButton(
              onPressed: () => setState(() => _showCode = false),
              child: const Text('Back to account'),
            ),
          ] else ...[
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Log in')),
                ButtonSegment(value: true, label: Text('Sign up')),
              ],
              selected: {_signUp},
              onSelectionChanged: (value) {
                setState(() => _signUp = value.first);
                _form.currentState?.reset();
              },
            ),
            const SizedBox(height: 20),
            if (_signUp) ...[
              TextFormField(
                controller: _name,
                decoration: const InputDecoration(
                  labelText: 'Display name',
                  prefixIcon: Icon(Icons.person_outline),
                ),
                validator: (v) => v == null || v.trim().isEmpty
                    ? 'Enter a display name'
                    : null,
              ),
              const SizedBox(height: 14),
            ],
            TextFormField(
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.mail_outline),
              ),
              validator: (v) =>
                  v == null ||
                      !v.trim().contains('@') ||
                      !v.trim().split('@').last.contains('.')
                  ? 'Enter a valid email address'
                  : null,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                if (_form.currentState!.validate()) {
                  setState(() => _showCode = true);
                }
              },
              icon: const Icon(Icons.mail_outline),
              label: const Text('Continue with email code'),
            ),
            TextButton(
              onPressed: _continue,
              child: Text(_signUp ? 'Create demo profile' : 'Continue to demo'),
            ),
          ],
          const SizedBox(height: 8),
          const Text(
            'Demo only · No account is created and no email is saved.',
            style: TextStyle(fontSize: 12, color: WaitWayTheme.slateMuted),
          ),
        ],
      ),
    ),
  );
}
