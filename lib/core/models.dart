enum UserRole { guest, customer, provider, admin }
enum BookingStatus { pending, accepted, rejected, completed, cancelled }
enum VerificationStatus { notSubmitted, pending, verified, rejected }
enum IssueStatus { open, resolved }

extension BookingStatusLabel on BookingStatus {
  String get label => switch (this) { BookingStatus.pending => 'Pending', BookingStatus.accepted => 'Accepted', BookingStatus.rejected => 'Rejected', BookingStatus.completed => 'Completed', BookingStatus.cancelled => 'Cancelled' };
}
extension VerificationStatusLabel on VerificationStatus {
  String get label => switch (this) { VerificationStatus.notSubmitted => 'Not submitted', VerificationStatus.pending => 'Awaiting review', VerificationStatus.verified => 'Verified', VerificationStatus.rejected => 'Rejected' };
}

class CategoryItem {
  const CategoryItem({required this.id, required this.name});
  final String id; final String name;
  CategoryItem copyWith({String? name}) => CategoryItem(id: id, name: name ?? this.name);
}
class Offering {
  const Offering({required this.id, required this.providerId, required this.categoryId, required this.title, required this.price, required this.durationMinutes, required this.priceLabel});
  final String id, providerId, categoryId, title, priceLabel;
  final int price, durationMinutes;
  Offering copyWith({String? title, String? categoryId, int? price, int? durationMinutes, String? priceLabel}) => Offering(id: id, providerId: providerId, categoryId: categoryId ?? this.categoryId, title: title ?? this.title, price: price ?? this.price, durationMinutes: durationMinutes ?? this.durationMinutes, priceLabel: priceLabel ?? this.priceLabel);
}
class ProviderProfile {
  const ProviderProfile({required this.id, required this.name, required this.description, required this.experience, required this.areas, required this.verification, required this.completedJobs, this.decidedAt, this.adminId});
  final String id, name, description, experience;
  final List<String> areas;
  final VerificationStatus verification;
  final int completedJobs;
  final DateTime? decidedAt;
  final String? adminId;
  ProviderProfile copyWith({String? description, String? experience, List<String>? areas, VerificationStatus? verification, DateTime? decidedAt, String? adminId, bool clearDecision = false}) => ProviderProfile(id: id, name: name, description: description ?? this.description, experience: experience ?? this.experience, areas: areas ?? this.areas, verification: verification ?? this.verification, completedJobs: completedJobs, decidedAt: clearDecision ? null : (decidedAt ?? this.decidedAt), adminId: clearDecision ? null : (adminId ?? this.adminId));
}
class StatusEvent {
  const StatusEvent({required this.status, required this.timestamp, this.note});
  final BookingStatus status; final DateTime timestamp; final String? note;
}
class Booking {
  const Booking({required this.id, required this.customerId, required this.customerName, required this.providerId, required this.providerName, required this.offeringId, required this.offeringTitle, required this.categoryId, required this.start, required this.end, required this.agreedPrice, required this.address, required this.notes, required this.status, required this.history, this.cancellationReason, this.noShowRecorded = false});
  final String id, customerId, customerName, providerId, providerName, offeringId, offeringTitle, categoryId, address, notes;
  final DateTime start, end;
  final int agreedPrice;
  final BookingStatus status;
  final List<StatusEvent> history;
  final String? cancellationReason;
  final bool noShowRecorded;
  Booking copyWith({BookingStatus? status, List<StatusEvent>? history, String? cancellationReason, bool? noShowRecorded}) => Booking(id: id, customerId: customerId, customerName: customerName, providerId: providerId, providerName: providerName, offeringId: offeringId, offeringTitle: offeringTitle, categoryId: categoryId, start: start, end: end, agreedPrice: agreedPrice, address: address, notes: notes, status: status ?? this.status, history: history ?? this.history, cancellationReason: cancellationReason ?? this.cancellationReason, noShowRecorded: noShowRecorded ?? this.noShowRecorded);
}
class ReviewItem {
  const ReviewItem({required this.id, required this.bookingId, required this.providerId, required this.customerName, required this.rating, required this.text, required this.createdAt, this.hidden = false});
  final String id, bookingId, providerId, customerName, text; final int rating; final DateTime createdAt; final bool hidden;
  ReviewItem copyWith({bool? hidden}) => ReviewItem(id: id, bookingId: bookingId, providerId: providerId, customerName: customerName, rating: rating, text: text, createdAt: createdAt, hidden: hidden ?? this.hidden);
}
class IssueRecord {
  const IssueRecord({required this.id, required this.bookingId, required this.customerId, required this.description, required this.createdAt, this.resolutionNote});
  final String id, bookingId, customerId, description; final DateTime createdAt; final String? resolutionNote;
  IssueStatus get status => resolutionNote == null ? IssueStatus.open : IssueStatus.resolved;
  IssueRecord resolve(String note) => IssueRecord(id: id, bookingId: bookingId, customerId: customerId, description: description, createdAt: createdAt, resolutionNote: note);
}
class AppNotification {
  const AppNotification({required this.id, required this.bookingId, required this.audience, required this.message, required this.createdAt});
  final String id, bookingId, message; final UserRole audience; final DateTime createdAt;
}
String formatMoney(int amount) => 'PKR $amount';
String formatDateTime(DateTime value) { final local = value.toLocal(); final hour = local.hour.toString().padLeft(2, '0'); final minute = local.minute.toString().padLeft(2, '0'); return '${local.day}/${local.month}/${local.year} · $hour:$minute'; }
