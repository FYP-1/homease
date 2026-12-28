import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/models.dart';

final mockRepositoryProvider = StateNotifierProvider<MockRepository, MockState>((ref) => MockRepository());
final sessionRoleProvider = StateProvider<UserRole>((ref) => UserRole.guest);
final adminAuthenticatedProvider = StateProvider<bool>((ref) => false);

class MockState {
  const MockState({required this.categories, required this.areas, required this.providers, required this.offerings, required this.bookings, required this.reviews, required this.issues, required this.notifications, required this.strikes, required this.suspendedCustomers, required this.customerPhone});
  final List<CategoryItem> categories; final List<String> areas; final List<ProviderProfile> providers; final List<Offering> offerings; final List<Booking> bookings; final List<ReviewItem> reviews; final List<IssueRecord> issues; final List<AppNotification> notifications; final Map<String, int> strikes; final Set<String> suspendedCustomers; final String customerPhone;
  MockState copyWith({List<CategoryItem>? categories, List<ProviderProfile>? providers, List<Offering>? offerings, List<Booking>? bookings, List<ReviewItem>? reviews, List<IssueRecord>? issues, List<AppNotification>? notifications, Map<String, int>? strikes, Set<String>? suspendedCustomers, String? customerPhone}) => MockState(categories: categories ?? this.categories, areas: areas, providers: providers ?? this.providers, offerings: offerings ?? this.offerings, bookings: bookings ?? this.bookings, reviews: reviews ?? this.reviews, issues: issues ?? this.issues, notifications: notifications ?? this.notifications, strikes: strikes ?? this.strikes, suspendedCustomers: suspendedCustomers ?? this.suspendedCustomers, customerPhone: customerPhone ?? this.customerPhone);
}

class MockRepository extends StateNotifier<MockState> {
  MockRepository() : super(_seed());
  static const currentCustomerId = 'customer-1';
  static const currentProviderId = 'provider-1';

  static Booking _b(String id, String providerId, String providerName, String offeringId, String title, String categoryId, DateTime start, int duration, int price, BookingStatus status, {String? customerId, String reason = '', bool noShow = false}) {
    final now = DateTime.now();
    return Booking(id: id, customerId: customerId ?? currentCustomerId, customerName: customerId == 'customer-2' ? 'Ayesha R.' : 'Saif H.', providerId: providerId, providerName: providerName, offeringId: offeringId, offeringTitle: title, categoryId: categoryId, start: start, end: start.add(Duration(minutes: duration)), agreedPrice: price, address: 'House 18, Street 7, G-11/3, Islamabad', notes: 'Please call on arrival. Parking available outside.', status: status, history: [StatusEvent(status: BookingStatus.pending, timestamp: now.subtract(const Duration(days: 2))), if (status != BookingStatus.pending) StatusEvent(status: status, timestamp: now.subtract(const Duration(hours: 5)), note: reason.isEmpty ? null : reason)], cancellationReason: status == BookingStatus.cancelled ? reason : null, noShowRecorded: noShow);
  }

  static MockState _seed() {
    final now = DateTime.now();
    return MockState(
      categories: const [CategoryItem(id: 'cat-maintenance', name: 'Home maintenance & repair'), CategoryItem(id: 'cat-cleaning', name: 'Cleaning services')],
      areas: const ['G-11', 'G-13', 'F-10', 'F-11', 'Blue Area', 'Bahria Town', 'Chandni Chowk'],
      providers: const [
        ProviderProfile(id: 'provider-1', name: 'Ahmer Ali', description: 'Careful home repair specialist for plumbing, taps, leak diagnosis and general fittings.', experience: '6 years of residential maintenance experience', areas: ['G-11', 'F-11', 'Blue Area'], verification: VerificationStatus.verified, completedJobs: 128),
        ProviderProfile(id: 'provider-2', name: 'Hamza Electric', description: 'Certified electrician for safe switch, breaker, wiring and appliance repairs.', experience: '8 years of electrical repair experience', areas: ['G-13', 'F-10', 'Blue Area'], verification: VerificationStatus.verified, completedJobs: 214),
        ProviderProfile(id: 'provider-3', name: 'CleanNest Team', description: 'Detailed kitchen, bathroom and full-room cleaning with careful material handling.', experience: '5 years serving homes in Islamabad', areas: ['G-11', 'F-10', 'F-11'], verification: VerificationStatus.verified, completedJobs: 96),
        ProviderProfile(id: 'provider-4', name: 'Bilal AC Care', description: 'Air-conditioner servicing, gas pressure checks and cooling troubleshooting.', experience: '7 years in AC installation and service', areas: ['Rawalpindi', 'Bahria Town', 'Chandni Chowk'], verification: VerificationStatus.verified, completedJobs: 174),
        ProviderProfile(id: 'provider-5', name: 'Sana Plumbing Services', description: 'Pending demonstration applicant for testing admin document review and deletion.', experience: '4 years of residential plumbing experience', areas: ['F-10', 'G-13'], verification: VerificationStatus.pending, completedJobs: 0),
      ],
      offerings: const [
        Offering(id: 'o-1', providerId: 'provider-1', categoryId: 'cat-maintenance', title: 'Tap & mixer repair', price: 1800, durationMinutes: 60, priceLabel: 'Fixed price'),
        Offering(id: 'o-2', providerId: 'provider-1', categoryId: 'cat-maintenance', title: 'Leak diagnosis & sealing', price: 2500, durationMinutes: 90, priceLabel: 'Starting price'),
        Offering(id: 'o-3', providerId: 'provider-2', categoryId: 'cat-maintenance', title: 'Switch/socket replacement', price: 1500, durationMinutes: 60, priceLabel: 'Fixed price'),
        Offering(id: 'o-4', providerId: 'provider-2', categoryId: 'cat-maintenance', title: 'Electrical fault diagnosis', price: 2200, durationMinutes: 90, priceLabel: 'Starting price'),
        Offering(id: 'o-5', providerId: 'provider-3', categoryId: 'cat-cleaning', title: 'Kitchen deep cleaning', price: 5500, durationMinutes: 180, priceLabel: 'Fixed price'),
        Offering(id: 'o-6', providerId: 'provider-3', categoryId: 'cat-cleaning', title: 'Bathroom deep cleaning', price: 3200, durationMinutes: 120, priceLabel: 'Fixed price'),
        Offering(id: 'o-7', providerId: 'provider-4', categoryId: 'cat-maintenance', title: 'AC full service', price: 4500, durationMinutes: 120, priceLabel: 'Fixed price'),
      ],
      bookings: [
        _b('BK-101', 'provider-1', 'Ahmer Ali', 'o-1', 'Tap & mixer repair', 'cat-maintenance', now.add(const Duration(days: 1, hours: 2)), 60, 1800, BookingStatus.pending),
        _b('BK-102', 'provider-1', 'Ahmer Ali', 'o-2', 'Leak diagnosis & sealing', 'cat-maintenance', now.add(const Duration(days: 1, hours: 2, minutes: 15)), 90, 2500, BookingStatus.pending),
        _b('BK-103', 'provider-1', 'Ahmer Ali', 'o-1', 'Tap & mixer repair', 'cat-maintenance', now.add(const Duration(days: 2, hours: 4)), 60, 1800, BookingStatus.accepted),
        _b('BK-104', 'provider-1', 'Ahmer Ali', 'o-2', 'Leak diagnosis & sealing', 'cat-maintenance', now.subtract(const Duration(days: 1)), 90, 2500, BookingStatus.completed),
        _b('BK-105', 'provider-2', 'Hamza Electric', 'o-3', 'Switch/socket replacement', 'cat-maintenance', now.subtract(const Duration(days: 3)), 60, 1500, BookingStatus.completed),
        _b('BK-106', 'provider-1', 'Ahmer Ali', 'o-2', 'Leak diagnosis & sealing', 'cat-maintenance', now.add(const Duration(days: 3)), 90, 2500, BookingStatus.cancelled, reason: 'Family schedule changed'),
        _b('BK-107', 'provider-1', 'Ahmer Ali', 'o-1', 'Tap & mixer repair', 'cat-maintenance', now.subtract(const Duration(days: 1, hours: 2)), 60, 1800, BookingStatus.accepted),
        _b('BK-108', 'provider-1', 'Ahmer Ali', 'o-1', 'Tap & mixer repair', 'cat-maintenance', now.subtract(const Duration(days: 5)), 60, 1800, BookingStatus.completed, customerId: 'customer-2'),
      ],
      reviews: [ReviewItem(id: 'r-1', bookingId: 'BK-105', providerId: 'provider-2', customerName: 'Saif H.', rating: 5, text: 'Explained the fault clearly and completed the repair neatly.', createdAt: now.subtract(const Duration(days: 2))), ReviewItem(id: 'r-2', bookingId: 'BK-108', providerId: 'provider-1', customerName: 'Ayesha R.', rating: 4, text: 'Professional and punctual. The leak has not returned.', createdAt: now.subtract(const Duration(days: 4)))],
      issues: const [],
      notifications: [AppNotification(id: 'n-1', bookingId: 'BK-103', audience: UserRole.customer, message: 'BK-103 was accepted by Ahmer Ali.', createdAt: now.subtract(const Duration(hours: 4))), AppNotification(id: 'n-2', bookingId: 'BK-106', audience: UserRole.customer, message: 'BK-106 was cancelled with a saved reason.', createdAt: now.subtract(const Duration(hours: 8))), AppNotification(id: 'n-3', bookingId: 'BK-101', audience: UserRole.provider, message: 'New booking request BK-101 is waiting for your response.', createdAt: now.subtract(const Duration(hours: 2)))],
      strikes: const {'customer-2': 2}, suspendedCustomers: const {}, customerPhone: '+92 300 5550188',
    );
  }

  ProviderProfile providerById(String id) => state.providers.firstWhere((p) => p.id == id);
  Offering offeringById(String id) => state.offerings.firstWhere((o) => o.id == id);
  Booking bookingById(String id) => state.bookings.firstWhere((b) => b.id == id);
  List<Offering> offeringsFor(String providerId) => state.offerings.where((o) => o.providerId == providerId).toList();
  List<Booking> bookingsForCustomer(String customerId) => state.bookings.where((b) => b.customerId == customerId).toList();
  List<Booking> bookingsForProvider(String providerId) => state.bookings.where((b) => b.providerId == providerId).toList();
  List<ReviewItem> visibleReviewsFor(String providerId) => state.reviews.where((r) => r.providerId == providerId && !r.hidden).toList();
  double? averageRating(String providerId) { final r = visibleReviewsFor(providerId); return r.isEmpty ? null : r.fold<int>(0, (s, e) => s + e.rating) / r.length; }
  bool hasReview(String bookingId) => state.reviews.any((r) => r.bookingId == bookingId);
  ReviewItem? reviewForBooking(String bookingId) { for (final r in state.reviews) { if (r.bookingId == bookingId) return r; } return null; }
  IssueRecord? issueForBooking(String bookingId) { for (final i in state.issues) { if (i.bookingId == bookingId) return i; } return null; }
  int strikesFor(String customerId) => state.strikes[customerId] ?? 0;
  bool canSeeContact({required UserRole role, required Booking booking, String viewerProviderId = currentProviderId}) => role == UserRole.provider && booking.providerId == viewerProviderId && booking.status == BookingStatus.accepted;
  void setCustomerPhone(String phone) { if (phone.trim().isEmpty) throw StateError('Enter a phone number.'); state = state.copyWith(customerPhone: phone.trim()); }

  void addCategory(String name) { final clean = name.trim(); if (clean.isEmpty) throw StateError('Category name is required.'); if (state.categories.any((c) => c.name.toLowerCase() == clean.toLowerCase())) throw StateError('A category with this name already exists.'); state = state.copyWith(categories: [...state.categories, CategoryItem(id: 'cat-${DateTime.now().millisecondsSinceEpoch}', name: clean)]); }
  void renameCategory(String id, String name) { final clean = name.trim(); if (clean.isEmpty) throw StateError('Category name is required.'); state = state.copyWith(categories: [for (final c in state.categories) if (c.id == id) c.copyWith(name: clean) else c]); }

  void updateProviderProfile({required String description, required String experience, required List<String> areas}) { if (description.trim().isEmpty || areas.isEmpty) throw StateError('Add a description and select at least one service area.'); state = state.copyWith(providers: [for (final p in state.providers) if (p.id == currentProviderId) p.copyWith(description: description.trim(), experience: experience.trim(), areas: List.unmodifiable(areas)) else p]); }
  void saveOffering({String? id, required String title, required String categoryId, required int price, required int durationMinutes, required String priceLabel}) { if (title.trim().isEmpty || price <= 0 || durationMinutes <= 0) throw StateError('Use a service title, positive price, and positive duration.'); if (id == null) { state = state.copyWith(offerings: [...state.offerings, Offering(id: 'offering-${DateTime.now().millisecondsSinceEpoch}', providerId: currentProviderId, categoryId: categoryId, title: title.trim(), price: price, durationMinutes: durationMinutes, priceLabel: priceLabel)]); return; } state = state.copyWith(offerings: [for (final o in state.offerings) if (o.id == id) o.copyWith(title: title.trim(), categoryId: categoryId, price: price, durationMinutes: durationMinutes, priceLabel: priceLabel) else o]); }

  void submitVerification() { if (providerById(currentProviderId).verification == VerificationStatus.pending) throw StateError('An application is already awaiting review.'); _setVerification(currentProviderId, VerificationStatus.pending); }
  void decideVerification(String providerId, {required bool approve, bool deletionConfirmed = true}) { final p = providerById(providerId); if (p.verification != VerificationStatus.pending) throw StateError('This application has already been reviewed.'); if (!deletionConfirmed) throw StateError('Document deletion could not be confirmed. The provider has not been approved.'); state = state.copyWith(providers: [for (final e in state.providers) if (e.id == providerId) p.copyWith(verification: approve ? VerificationStatus.verified : VerificationStatus.rejected, decidedAt: DateTime.now(), adminId: 'admin-demo') else e]); }
  void _setVerification(String providerId, VerificationStatus status) { state = state.copyWith(providers: [for (final p in state.providers) if (p.id == providerId) p.copyWith(verification: status, clearDecision: status != VerificationStatus.verified) else p]); }
  void resetVerificationDemo() => _setVerification(currentProviderId, VerificationStatus.notSubmitted);
  void simulateRejectedVerification() => _setVerification(currentProviderId, VerificationStatus.rejected);

  String createBooking({required String providerId, required String offeringId, required DateTime start, required String address, required String notes}) {
    if (state.suspendedCustomers.contains(currentCustomerId)) throw StateError('This customer account is suspended from creating bookings.');
    final p = providerById(providerId); if (p.verification != VerificationStatus.verified) throw StateError('This provider is no longer available for public bookings.');
    final o = offeringById(offeringId); if (address.trim().isEmpty) throw StateError('Service address is required.');
    final now = DateTime.now(); final id = 'BK-${now.millisecondsSinceEpoch.toString().substring(5)}';
    final b = Booking(id: id, customerId: currentCustomerId, customerName: 'Saif H.', providerId: providerId, providerName: p.name, offeringId: offering.id, offeringTitle: o.title, categoryId: o.categoryId, start: start, end: start.add(Duration(minutes: o.durationMinutes)), agreedPrice: o.price, address: address.trim(), notes: notes.trim(), status: BookingStatus.pending, history: [StatusEvent(status: BookingStatus.pending, timestamp: now)]);
    state = state.copyWith(bookings: [b, ...state.bookings]); return id;
  }

  void transitionBooking(String bookingId, BookingStatus target, {required UserRole actor, String reason = ''}) {
    final b = bookingById(bookingId); final clean = reason.trim();
    if (actor == UserRole.guest || actor == UserRole.admin) throw StateError('This role cannot change booking status.');
    if (actor == UserRole.customer && b.customerId != currentCustomerId) throw StateError('You can only manage your own bookings.');
    if (actor == UserRole.provider && b.providerId != currentProviderId) throw StateError('You can only manage bookings assigned to you.');
    if (target == BookingStatus.cancelled && clean.isEmpty) throw StateError('Cancellation reason is required.');
    final valid = switch (target) {
      BookingStatus.accepted => actor == UserRole.provider && b.status == BookingStatus.pending,
      BookingStatus.rejected => actor == UserRole.provider && b.status == BookingStatus.pending,
      BookingStatus.completed => actor == UserRole.provider && b.status == BookingStatus.accepted && !b.noShowRecorded,
      BookingStatus.cancelled => b.status == BookingStatus.pending || b.status == BookingStatus.accepted ? (actor == UserRole.customer || (actor == UserRole.provider && b.status == BookingStatus.accepted)) : false,
      BookingStatus.pending => false,
    };
    if (!valid) throw StateError('${b.status.label} cannot transition to ${target.label}.');
    if (target == BookingStatus.accepted && state.bookings.any((o) => o.id != b.id && o.providerId == b.providerId && o.status == BookingStatus.accepted && b.start.isBefore(o.end) && o.start.isBefore(b.end))) throw StateError('This time overlaps an already accepted booking. The request remains in its current state.');
    final now = DateTime.now();
    final updated = b.copyWith(status: target, history: [...b.history, StatusEvent(status: target, timestamp: now, note: clean.isEmpty ? null : clean)], cancellationReason: target == BookingStatus.cancelled ? clean : null);
    final updatedBookings = [for (final x in state.bookings) if (x.id == bookingId) updated else x];
    final updatedProviders = target == BookingStatus.completed ? [for (final p in state.providers) if (p.id == b.providerId) ProviderProfile(id: p.id, name: p.name, description: p.description, experience: p.experience, areas: p.areas, verification: p.verification, completedJobs: p.completedJobs + 1, decidedAt: p.decidedAt, adminId: p.adminId) else p] : state.providers;
    final notifications = [...state.notifications];
    if ({BookingStatus.accepted, BookingStatus.rejected, BookingStatus.completed, BookingStatus.cancelled}.contains(target)) {
      final toCustomer = !(target == BookingStatus.cancelled && actor == UserRole.customer);
      notifications.insert(0, AppNotification(id: 'notification-${now.microsecondsSinceEpoch}', bookingId: bookingId, audience: toCustomer ? UserRole.customer : UserRole.provider, message: '$bookingId is now ${target.label}.${clean.isEmpty ? '' : ' Reason: $clean'}', createdAt: now));
    }
    state = state.copyWith(bookings: updatedBookings, providers: updatedProviders, notifications: notifications);
  }

  void markNoShow(String bookingId) { final b = bookingById(bookingId); if (b.providerId != currentProviderId || b.status != BookingStatus.accepted) throw StateError('No-show can only be marked on your own Accepted booking.'); if (!b.start.isBefore(DateTime.now())) throw StateError('No-show can only be recorded after the scheduled start time.'); if (b.noShowRecorded) return; state = state.copyWith(bookings: [for (final x in state.bookings) if (x.id == bookingId) b.copyWith(noShowRecorded: true) else x], strikes: {...state.strikes, b.customerId: strikesFor(b.customerId) + 1}); }
  void suspendCustomer(String customerId) { state = state.copyWith(suspendedCustomers: {...state.suspendedCustomers, customerId}); }

  void submitReview(String bookingId, {required int rating, required String text}) { final b = bookingById(bookingId); if (b.customerId != currentCustomerId || b.status != BookingStatus.completed) throw StateError('You can review only your own Completed booking.'); if (hasReview(bookingId)) throw StateError('A review has already been submitted for this booking.'); if (rating < 1 || rating > 5 || text.trim().isEmpty) throw StateError('Choose a 1–5 rating and write a short review.'); final now = DateTime.now(); state = state.copyWith(reviews: [ReviewItem(id: 'review-${now.microsecondsSinceEpoch}', bookingId: bookingId, providerId: b.providerId, customerName: b.customerName, rating: rating, text: text.trim(), createdAt: now), ...state.reviews]); }
  void toggleReviewHidden(String reviewId) { state = state.copyWith(reviews: [for (final r in state.reviews) if (r.id == reviewId) r.copyWith(hidden: !r.hidden) else r]); }
  String reportIssue(String bookingId, String description) { if (issueForBooking(bookingId) != null) throw StateError('An issue report already exists for this booking.'); if (description.trim().isEmpty) throw StateError('Describe the issue before submitting.'); final now = DateTime.now(); final issue = IssueRecord(id: 'ISS-${now.millisecondsSinceEpoch.toString().substring(6)}', bookingId: bookingId, customerId: currentCustomerId, description: description.trim(), createdAt: now); state = state.copyWith(issues: [issue, ...state.issues]); return issue.id; }
  void resolveIssue(String issueId, String note) { if (note.trim().isEmpty) throw StateError('Resolution note is required.'); state = state.copyWith(issues: [for (final i in state.issues) if (i.id == issueId && i.status == IssueStatus.open) i.resolve(note.trim()) else i]); }
}
