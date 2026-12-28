import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum Role { guest, customer, provider, admin }

enum Status { pending, accepted, rejected, completed, cancelled }

extension StatusText on Status {
  String get label => name[0].toUpperCase() + name.substring(1);
}

class ProviderInfo {
  const ProviderInfo({
    required this.id,
    required this.name,
    required this.verified,
    required this.price,
    required this.duration,
  });
  final String id, name;
  final bool verified;
  final int price, duration;
}

class BookingInfo {
  BookingInfo({
    required this.id,
    required this.providerId,
    required this.providerName,
    required this.service,
    required this.price,
    required this.start,
    required this.end,
    required this.status,
    required this.history,
    this.reason,
    this.noShow = false,
  });
  final String id, providerId, providerName, service;
  final int price;
  final DateTime start, end;
  Status status;
  List<String> history;
  String? reason;
  bool noShow;
}

class DemoState {
  List<BookingInfo> bookings;
  Set<String> reviewed;
  DemoState({required this.bookings, required this.reviewed});
}

final demoProvider = StateNotifierProvider<DemoController, DemoState>(
  (ref) => DemoController(),
);
final roleProvider = StateProvider<Role>((ref) => Role.guest);
final adminAuthProvider = StateProvider<bool>((ref) => false);

class DemoController extends StateNotifier<DemoState> {
  DemoController() : super(_seed());
  static DemoState _seed() {
    final n = DateTime.now();
    return DemoState(
      reviewed: {'old'},
      bookings: [
        BookingInfo(
          id: 'BK-101',
          providerId: 'p1',
          providerName: 'Ahmer Ali',
          service: 'Tap & mixer repair',
          price: 1800,
          start: n.add(const Duration(days: 1)),
          end: n.add(const Duration(days: 1, hours: 1)),
          status: Status.pending,
          history: const ['Pending — submitted'],
        ),
        BookingInfo(
          id: 'BK-102',
          providerId: 'p1',
          providerName: 'Ahmer Ali',
          service: 'Leak diagnosis',
          price: 2500,
          start: n.add(const Duration(days: 1, minutes: 30)),
          end: n.add(const Duration(days: 1, hours: 2)),
          status: Status.pending,
          history: const ['Pending — submitted'],
        ),
        BookingInfo(
          id: 'BK-103',
          providerId: 'p1',
          providerName: 'Ahmer Ali',
          service: 'Tap & mixer repair',
          price: 1800,
          start: n.add(const Duration(days: 3)),
          end: n.add(const Duration(days: 3, hours: 1)),
          status: Status.accepted,
          history: const ['Pending — submitted', 'Accepted — provider'],
        ),
        BookingInfo(
          id: 'BK-104',
          providerId: 'p1',
          providerName: 'Ahmer Ali',
          service: 'Leak diagnosis',
          price: 2500,
          start: n.subtract(const Duration(days: 2)),
          end: n.subtract(const Duration(days: 2)),
          status: Status.completed,
          history: const ['Pending — submitted', 'Completed — done'],
        ),
      ],
    );
  }

  static final providers = const [
    ProviderInfo(
      id: 'p1',
      name: 'Ahmer Ali',
      verified: true,
      price: 1800,
      duration: 60,
    ),
    ProviderInfo(
      id: 'p2',
      name: 'Hamza Electric',
      verified: true,
      price: 2200,
      duration: 90,
    ),
    ProviderInfo(
      id: 'p3',
      name: 'CleanNest Team',
      verified: true,
      price: 5500,
      duration: 180,
    ),
  ];
  BookingInfo find(String id) => state.bookings.firstWhere((b) => b.id == id);
  bool contactAllowed(Role role, BookingInfo b) =>
      role == Role.provider && b.status == Status.accepted;
  void change(String id, Status next, {String reason = ''}) {
    final b = find(id);
    if (next == Status.cancelled && reason.trim().isEmpty) {
      throw StateError('Cancellation reason is required.');
    }
    final valid =
        (next == Status.accepted && b.status == Status.pending) ||
        (next == Status.rejected && b.status == Status.pending) ||
        (next == Status.completed &&
            b.status == Status.accepted &&
            !b.noShow) ||
        (next == Status.cancelled &&
            (b.status == Status.pending || b.status == Status.accepted));
    if (!valid) throw StateError('Invalid transition.');
    if (next == Status.accepted &&
        state.bookings.any(
          (o) =>
              o.id != id &&
              o.providerId == b.providerId &&
              o.status == Status.accepted &&
              b.start.isBefore(o.end) &&
              o.start.isBefore(b.end),
        )) {
      throw StateError('Overlaps an already accepted booking.');
    }
    b.status = next;
    if (next == Status.cancelled) b.reason = reason.trim();
    b.history = [...b.history, next.label];
    state = DemoState(bookings: [...state.bookings], reviewed: state.reviewed);
  }

  void addBooking(BookingInfo b) {
    state = DemoState(
      bookings: [b, ...state.bookings],
      reviewed: state.reviewed,
    );
  }

  void review(String id) {
    final b = find(id);
    if (b.status != Status.completed || state.reviewed.contains(id)) {
      throw StateError('Review unavailable.');
    }
    state = DemoState(
      bookings: [...state.bookings],
      reviewed: {...state.reviewed, id},
    );
  }

  void noShow(String id) {
    final b = find(id);
    if (b.status != Status.accepted) {
      throw StateError('No-show requires Accepted.');
    }
    b.noShow = true;
    state = DemoState(bookings: [...state.bookings], reviewed: state.reviewed);
  }

  void verifyDemo(bool approve, {bool deleted = true}) {
    if (!deleted) throw StateError('Deletion not confirmed; not approved.');
    state = DemoState(
      bookings: [...state.bookings],
      reviewed: {...state.reviewed, approve ? 'verified' : 'rejected'},
    );
  }
}

ThemeData appTheme() => ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: const Color(0xFFF6F8F7),
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF0F6B5F),
    primary: const Color(0xFF0F6B5F),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: const Color(0xFF0F6B5F),
      minimumSize: const Size(48, 48),
    ),
  ),
);

class HomeaseMobileApp extends ConsumerWidget {
  const HomeaseMobileApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Homease',
    theme: appTheme(),
    home: ref.watch(roleProvider) == Role.provider
        ? const ProviderHome()
        : const CustomerHome(),
  );
}

class CustomerHome extends ConsumerStatefulWidget {
  const CustomerHome({super.key});
  @override
  ConsumerState<CustomerHome> createState() => _CustomerHomeState();
}

class _CustomerHomeState extends ConsumerState<CustomerHome> {
  int tab = 0;
  String category = 'All';
  @override
  Widget build(BuildContext context) {
    final guest = ref.watch(roleProvider) == Role.guest;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Homease'),
        actions: [
          if (guest)
            TextButton(
              onPressed: () => Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => const LoginPage())),
              child: const Text('Log in'),
            ),
        ],
      ),
      body: guest
          ? _Discovery(
              category: category,
              onCategory: (c) => setState(() => category = c),
            )
          : [
              _Discovery(
                category: category,
                onCategory: (c) => setState(() => category = c),
              ),
              const _BookingsList(),
              const _Account(),
            ][tab],
      bottomNavigationBar: guest
          ? null
          : NavigationBar(
              selectedIndex: tab,
              onDestinationSelected: (i) => setState(() => tab = i),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.search),
                  label: 'Discover',
                ),
                NavigationDestination(
                  icon: Icon(Icons.list),
                  label: 'Bookings',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person),
                  label: 'Account',
                ),
              ],
            ),
    );
  }
}

class _Discovery extends ConsumerWidget {
  const _Discovery({required this.category, required this.onCategory});
  final String category;
  final ValueChanged<String> onCategory;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final providers = DemoController.providers
        .where(
          (p) =>
              category == 'All' ||
              category == 'Maintenance' && p.id != 'p3' ||
              category == 'Cleaning' && p.id == 'p3',
        )
        .toList();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Text(
          'Find trusted home services',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          children: [
            for (final c in ['All', 'Maintenance', 'Cleaning'])
              ChoiceChip(
                label: Text(c),
                selected: category == c,
                onSelected: (_) => onCategory(c),
              ),
          ],
        ),
        const SizedBox(height: 12),
        for (final p in providers.where((p) => p.verified))
          Card(
            child: ListTile(
              contentPadding: const EdgeInsets.all(14),
              title: Text('${p.name} — Verified'),
              subtitle: Text(
                'From PKR ${p.price} · ${p.duration} min · Islamabad',
              ),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => ProfilePage(provider: p)),
              ),
            ),
          ),
      ],
    );
  }
}

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppBar(title: const Text('Sign in / Register')),
    body: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Demo authentication',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: () {
              ref.read(roleProvider.notifier).state = Role.customer;
              Navigator.pop(context);
            },
            child: const Text('Continue as Customer'),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () {
              ref.read(roleProvider.notifier).state = Role.provider;
              Navigator.pop(context);
            },
            child: const Text('Continue as Service Provider'),
          ),
          const SizedBox(height: 20),
          const Text(
            'Prototype only. Production requires Supabase Auth and RLS.',
          ),
        ],
      ),
    ),
  );
}

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key, required this.provider});
  final ProviderInfo provider;
  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppBar(title: Text(provider.name)),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Verified provider\nFrom PKR ${provider.price} · ${provider.duration} minutes\nRatings and reviews',
            ),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () async {
            if (ref.read(roleProvider) != Role.customer) {
              await Navigator.of(context)
                  .push(MaterialPageRoute(builder: (_) => const LoginPage()));
            }
            if (!context.mounted || ref.read(roleProvider) != Role.customer) {
              return;
            }
            final now = DateTime.now().add(const Duration(days: 4));
            final b = BookingInfo(
              id: 'BK-${DateTime.now().millisecondsSinceEpoch % 100000}',
              providerId: provider.id,
              providerName: provider.name,
              service: 'Requested home service',
              price: provider.price,
              start: now,
              end: now.add(Duration(minutes: provider.duration)),
              status: Status.pending,
              history: const ['Pending — submitted'],
            );
            ref.read(demoProvider.notifier).addBooking(b);
            if (context.mounted) {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => BookingPage(id: b.id)));
            }
          },
          child: const Text('Request booking (cash on service)'),
        ),
      ],
    ),
  );
}

class ProviderHome extends ConsumerWidget {
  const ProviderHome({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    appBar: AppBar(
      title: const Text('Provider workspace'),
      actions: [
        IconButton(
          onPressed: () => ref.read(roleProvider.notifier).state = Role.guest,
          icon: const Icon(Icons.logout),
        ),
      ],
    ),
    body: const _BookingsList(providerMode: true),
  );
}

class _BookingsList extends ConsumerWidget {
  const _BookingsList({this.providerMode = false});
  final bool providerMode;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(demoProvider).bookings;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          providerMode ? 'Bookings & requests' : 'My bookings',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 12),
        for (final b in items)
          Card(
            child: ListTile(
              title: Text(b.service),
              subtitle: Text('${b.id} · PKR ${b.price}'),
              trailing: Chip(label: Text(b.status.label)),
              onTap: () => Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => BookingPage(id: b.id))),
            ),
          ),
      ],
    );
  }
}

class BookingPage extends ConsumerWidget {
  const BookingPage({super.key, required this.id});
  final String id;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(roleProvider);
    final b = ref.watch(demoProvider).bookings.firstWhere((x) => x.id == id);
    void run(void Function() fn) {
      try {
        fn();
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(e.toString().replaceFirst('Bad state: ', '')),
            ),
          );
        }
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text(b.id)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    b.service,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text('${b.status.label} · Agreed PKR ${b.price}'),
                  Text(
                    role == Role.provider &&
                            !ref
                                .read(demoProvider.notifier)
                                .contactAllowed(role, b)
                        ? 'Contact details hidden until Accepted'
                        : 'Address: House 18, G-11, Islamabad · +92 300 5550188',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              if (role == Role.customer &&
                  (b.status == Status.pending || b.status == Status.accepted))
                OutlinedButton(
                  onPressed: () => run(
                    () => ref
                        .read(demoProvider.notifier)
                        .change(
                          b.id,
                          Status.cancelled,
                          reason: 'Schedule changed',
                        ),
                  ),
                  child: const Text('Cancel with reason'),
                ),
              if (role == Role.customer &&
                  b.status == Status.completed &&
                  !ref.watch(demoProvider).reviewed.contains(b.id))
                FilledButton(
                  onPressed: () =>
                      run(() => ref.read(demoProvider.notifier).review(b.id)),
                  child: const Text('Submit review'),
                ),
              if (role == Role.provider && b.status == Status.pending)
                FilledButton(
                  onPressed: () => run(
                    () => ref
                        .read(demoProvider.notifier)
                        .change(b.id, Status.accepted),
                  ),
                  child: const Text('Accept'),
                ),
              if (role == Role.provider && b.status == Status.pending)
                OutlinedButton(
                  onPressed: () => run(
                    () => ref
                        .read(demoProvider.notifier)
                        .change(b.id, Status.rejected),
                  ),
                  child: const Text('Reject'),
                ),
              if (role == Role.provider &&
                  b.status == Status.accepted &&
                  !b.noShow)
                FilledButton(
                  onPressed: () => run(
                    () => ref
                        .read(demoProvider.notifier)
                        .change(b.id, Status.completed),
                  ),
                  child: const Text('Complete'),
                ),
              if (role == Role.provider &&
                  b.status == Status.accepted &&
                  !b.noShow)
                OutlinedButton(
                  onPressed: () =>
                      run(() => ref.read(demoProvider.notifier).noShow(b.id)),
                  child: const Text('Record no-show'),
                ),
            ],
          ),
          Text('Timeline: ${b.history.join(' → ')}'),
        ],
      ),
    );
  }
}

class _Account extends ConsumerWidget {
  const _Account();
  @override
  Widget build(BuildContext context, WidgetRef ref) => Center(
    child: OutlinedButton(
      onPressed: () => ref.read(roleProvider.notifier).state = Role.guest,
      child: const Text('Log out to guest browsing'),
    ),
  );
}

class AdminPortalApp extends ConsumerWidget {
  const AdminPortalApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'Homease Admin',
    theme: appTheme(),
    home: ref.watch(adminAuthProvider) ? const AdminHome() : const AdminLogin(),
  );
}

class AdminLogin extends ConsumerWidget {
  const AdminLogin({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: 400,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Homease Admin Portal',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 20),
                  const TextField(
                    decoration: InputDecoration(labelText: 'Admin email'),
                  ),
                  const TextField(
                    obscureText: true,
                    decoration: InputDecoration(labelText: 'Password'),
                  ),
                  const SizedBox(height: 18),
                  FilledButton(
                    onPressed: () =>
                        ref.read(adminAuthProvider.notifier).state = true,
                    child: const Text('Sign in to demo portal'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AdminHome extends ConsumerStatefulWidget {
  const AdminHome({super.key});
  @override
  ConsumerState<AdminHome> createState() => _AdminHomeState();
}

class _AdminHomeState extends ConsumerState<AdminHome> {
  int tab = 0;
  String result = 'Sana Plumbing — Awaiting review';
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Admin portal'),
      actions: [
        IconButton(
          onPressed: () => ref.read(adminAuthProvider.notifier).state = false,
          icon: const Icon(Icons.logout),
        ),
      ],
    ),
    body: Row(
      children: [
        NavigationRail(
          selectedIndex: tab,
          onDestinationSelected: (i) => setState(() => tab = i),
          labelType: NavigationRailLabelType.all,
          destinations: const [
            NavigationRailDestination(
              icon: Icon(Icons.dashboard),
              label: Text('Home'),
            ),
            NavigationRailDestination(
              icon: Icon(Icons.verified_user),
              label: Text('Verify'),
            ),
            NavigationRailDestination(
              icon: Icon(Icons.list),
              label: Text('Records'),
            ),
          ],
        ),
        Expanded(
          child: Padding(padding: const EdgeInsets.all(24), child: _page()),
        ),
      ],
    ),
  );
  Widget _page() {
    if (tab == 0) {
      return const Text(
        'Platform overview\n\nDemo chart values shown with numeric labels.',
        style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
      );
    }
    if (tab == 2) {
      return ListView(
        children: [
          for (final b in ref.watch(demoProvider).bookings)
            ListTile(
              title: Text(b.id),
              subtitle: Text(b.service),
              trailing: Text(b.status.label),
            ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(result, style: const TextStyle(fontSize: 20)),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: () {
            ref.read(demoProvider.notifier).verifyDemo(true);
            setState(
              () => result =
                  'Sana Plumbing — Verified after confirmed document deletion',
            );
          },
          child: const Text('Approve & delete document'),
        ),
        const SizedBox(height: 8),
        OutlinedButton(
          onPressed: () {
            ref.read(demoProvider.notifier).verifyDemo(false);
            setState(
              () => result = 'Sana Plumbing — Rejected; document deleted',
            );
          },
          child: const Text('Reject & delete document'),
        ),
        TextButton(
          onPressed: () {
            try {
              ref.read(demoProvider.notifier).verifyDemo(true, deleted: false);
            } catch (e) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(e.toString())));
            }
          },
          child: const Text('Test deletion failure'),
        ),
      ],
    );
  }
}
