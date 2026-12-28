import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/models.dart';
import '../core/theme.dart';
import '../data/mock_repository.dart';
import '../widgets/shared.dart';
import 'bookings.dart';
import 'discovery.dart';
import 'provider_tools.dart';

class HomeaseMobileApp extends ConsumerWidget {
  const HomeaseMobileApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(sessionRoleProvider);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Homease Mobile Prototype',
      theme: buildHomeaseTheme(),
      home: role == UserRole.provider
          ? const ProviderShell()
          : const MobileShell(),
    );
  }
}

class MobileShell extends ConsumerStatefulWidget {
  const MobileShell({super.key});
  @override
  ConsumerState<MobileShell> createState() => _MobileShellState();
}

class _MobileShellState extends ConsumerState<MobileShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final role = ref.watch(sessionRoleProvider);
    final guest = role == UserRole.guest;
    final pages = [
      const DiscoveryPage(),
      const BookingsListPage(role: UserRole.customer),
      const NotificationsPage(role: UserRole.customer),
      const AccountPage(),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const HomeaseLogo(),
        actions: [
          if (guest)
            Padding(
              padding: const EdgeInsets.only(right: 10),
              child: FilledButton(
                onPressed: () => Navigator.of(context)
                    .push(MaterialPageRoute(builder: (_) => const AuthPage())),
                child: const Text('Log in'),
              ),
            )
          else
            IconButton(
              tooltip: 'Account',
              onPressed: () => Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => const AccountPage())),
              icon: const Icon(Icons.account_circle_outlined),
            ),
        ],
      ),
      body: SafeArea(
        child: guest ? const DiscoveryPage() : pages[index.clamp(0, 3)],
      ),
      bottomNavigationBar: guest
          ? null
          : NavigationBar(
              selectedIndex: index.clamp(0, 3),
              onDestinationSelected: (i) => setState(() => index = i),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.search_outlined),
                  selectedIcon: Icon(Icons.search),
                  label: 'Discover',
                ),
                NavigationDestination(
                  icon: Icon(Icons.receipt_long_outlined),
                  selectedIcon: Icon(Icons.receipt_long),
                  label: 'Bookings',
                ),
                NavigationDestination(
                  icon: Icon(Icons.notifications_outlined),
                  selectedIcon: Icon(Icons.notifications),
                  label: 'Alerts',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person),
                  label: 'Account',
                ),
              ],
            ),
    );
  }
}

class ProviderShell extends ConsumerStatefulWidget {
  const ProviderShell({super.key});
  @override
  ConsumerState<ProviderShell> createState() => _ProviderShellState();
}

class _ProviderShellState extends ConsumerState<ProviderShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final verification = ref
        .watch(mockRepositoryProvider)
        .providers
        .firstWhere((p) => p.id == MockRepository.currentProviderId)
        .verification;
    final pages = const [
      BookingsListPage(role: UserRole.provider),
      OfferingsPage(),
      ProviderProfileEditorPage(),
      NotificationsPage(role: UserRole.provider),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('Provider workspace'),
        actions: [
          if (verification != VerificationStatus.verified)
            IconButton(
              tooltip: 'Verification status: ${verification.label}',
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const VerificationPage()),
              ),
              icon: const Icon(
                Icons.verified_user_outlined,
                color: HomeaseColors.error,
              ),
            )
          else
            IconButton(
              tooltip: 'Verification status: Verified',
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const VerificationPage()),
              ),
              icon: const Icon(Icons.verified, color: HomeaseColors.primary),
            ),
          IconButton(
            tooltip: 'Account',
            onPressed: () => Navigator.of(context)
                .push(MaterialPageRoute(builder: (_) => const AccountPage())),
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: SafeArea(child: pages[index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.work_outline),
            selectedIcon: Icon(Icons.work),
            label: 'Bookings',
          ),
          NavigationDestination(
            icon: Icon(Icons.handyman_outlined),
            selectedIcon: Icon(Icons.handyman),
            label: 'Services',
          ),
          NavigationDestination(
            icon: Icon(Icons.badge_outlined),
            selectedIcon: Icon(Icons.badge),
            label: 'Profile',
          ),
          NavigationDestination(
            icon: Icon(Icons.notifications_outlined),
            selectedIcon: Icon(Icons.notifications),
            label: 'Alerts',
          ),
        ],
      ),
    );
  }
}
