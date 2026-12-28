import 'package:flutter/material.dart';

import '../core/models.dart';
import '../core/theme.dart';

class HomeaseLogo extends StatelessWidget {
  const HomeaseLogo({super.key, this.compact = false});
  final bool compact;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: HomeaseColors.primarySoft,
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Icon(
          Icons.other_houses_rounded,
          color: HomeaseColors.primary,
          size: 24,
        ),
      ),
      if (!compact) ...[
        const SizedBox(width: 10),
        const Text(
          'Homease',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: HomeaseColors.primaryText,
          ),
        ),
      ],
    ],
  );
}

class Panel extends StatelessWidget {
  const Panel({super.key, required this.child, this.padding = 16, this.color});
  final Widget child;
  final double padding;
  final Color? color;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: EdgeInsets.all(padding),
    decoration: BoxDecoration(
      color: color ?? HomeaseColors.surface,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: HomeaseColors.border),
    ),
    child: child,
  );
}

class PageHeading extends StatelessWidget {
  const PageHeading(this.title, {super.key, this.subtitle, this.trailing});
  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: HomeaseColors.ink,
              ),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
      if (subtitle != null) ...[
        const SizedBox(height: 5),
        Text(
          subtitle!,
          style: const TextStyle(color: HomeaseColors.muted, fontSize: 14),
        ),
      ],
    ],
  );
}

class StatusBadge extends StatelessWidget {
  const StatusBadge(this.status, {super.key});
  final BookingStatus status;

  @override
  Widget build(BuildContext context) {
    final (bg, fg, icon) = switch (status) {
      BookingStatus.pending => (
        const Color(0xFFFFF3D6),
        const Color(0xFF694500),
        Icons.schedule,
      ),
      BookingStatus.accepted => (
        const Color(0xFFDFF5EC),
        const Color(0xFF115C43),
        Icons.check_circle_outline,
      ),
      BookingStatus.rejected => (
        const Color(0xFFFDE8E7),
        const Color(0xFF8A2424),
        Icons.cancel_outlined,
      ),
      BookingStatus.completed => (
        const Color(0xFFE7EEFF),
        const Color(0xFF234B91),
        Icons.task_alt,
      ),
      BookingStatus.cancelled => (
        const Color(0xFFECEFF1),
        const Color(0xFF45525A),
        Icons.block,
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: fg),
          const SizedBox(width: 5),
          Text(
            status.label,
            style: TextStyle(
              color: fg,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class VerifiedBadge extends StatelessWidget {
  const VerifiedBadge({super.key});
  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: const [
      Icon(Icons.verified, size: 17, color: HomeaseColors.primary),
      SizedBox(width: 4),
      Text(
        'Verified',
        style: TextStyle(
          color: HomeaseColors.primaryText,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    ],
  );
}

class RatingText extends StatelessWidget {
  const RatingText({super.key, this.rating});
  final double? rating;
  @override
  Widget build(BuildContext context) => rating == null
      ? const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.star_outline, size: 18, color: HomeaseColors.muted),
            SizedBox(width: 4),
            Text(
              'No reviews yet',
              style: TextStyle(color: HomeaseColors.muted, fontSize: 13),
            ),
          ],
        )
      : Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.star_rounded, size: 19, color: Color(0xFFD98200)),
            const SizedBox(width: 4),
            Text(
              rating!.toStringAsFixed(1),
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ],
        );
}

class InfoBanner extends StatelessWidget {
  const InfoBanner({
    super.key,
    required this.title,
    required this.message,
    this.warning = false,
    this.action,
  });
  final String title;
  final String message;
  final bool warning;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: warning ? const Color(0xFFFFF3D6) : HomeaseColors.primarySoft,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(
        color: warning ? const Color(0xFFE3C368) : const Color(0xFFB7DDD5),
      ),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          warning ? Icons.warning_amber_rounded : Icons.info_outline,
          color: warning ? const Color(0xFF694500) : HomeaseColors.primary,
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: warning
                      ? const Color(0xFF694500)
                      : HomeaseColors.primaryText,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                message,
                style: const TextStyle(color: HomeaseColors.ink, height: 1.4),
              ),
              if (action != null) ...[const SizedBox(height: 8), action!],
            ],
          ),
        ),
      ],
    ),
  );
}

class EmptyView extends StatelessWidget {
  const EmptyView({
    super.key,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
  });
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Panel(
    color: HomeaseColors.surfaceMuted,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(
          Icons.inbox_outlined,
          color: HomeaseColors.primary,
          size: 30,
        ),
        const SizedBox(height: 10),
        Text(
          title,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(message, style: const TextStyle(color: HomeaseColors.muted)),
        if (actionLabel != null && onAction != null) ...[
          const SizedBox(height: 12),
          OutlinedButton(onPressed: onAction, child: Text(actionLabel!)),
        ],
      ],
    ),
  );
}

class TimelineList extends StatelessWidget {
  const TimelineList({super.key, required this.events});
  final List<StatusEvent> events;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (var i = 0; i < events.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    margin: const EdgeInsets.only(top: 5),
                    decoration: const BoxDecoration(
                      color: HomeaseColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  if (i < events.length - 1)
                    Container(
                      width: 2,
                      height: 38,
                      color: HomeaseColors.border,
                    ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      events[i].status.label,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    Text(
                      formatDateTime(events[i].timestamp),
                      style: const TextStyle(
                        fontSize: 12,
                        color: HomeaseColors.muted,
                      ),
                    ),
                    if (events[i].note != null)
                      Text(
                        events[i].note!,
                        style: const TextStyle(color: HomeaseColors.muted),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
    ],
  );
}

class ProviderCard extends StatelessWidget {
  const ProviderCard({
    super.key,
    required this.provider,
    required this.rating,
    required this.priceSummary,
    required this.onTap,
  });
  final ProviderProfile provider;
  final double? rating;
  final String priceSummary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    child: InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: HomeaseColors.primarySoft,
                  child: Text(
                    provider.name.characters.first,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: HomeaseColors.primaryText,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        provider.name,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      const VerifiedBadge(),
                    ],
                  ),
                ),
                RatingText(rating: rating),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              provider.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: HomeaseColors.muted, height: 1.4),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 6,
              children: [
                Text(
                  priceSummary,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  '${provider.completedJobs} completed jobs',
                  style: const TextStyle(
                    color: HomeaseColors.muted,
                    fontSize: 12,
                  ),
                ),
                Text(
                  'Areas: ${provider.areas.take(2).join(', ')}',
                  style: const TextStyle(
                    color: HomeaseColors.muted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}

class BookingCard extends StatelessWidget {
  const BookingCard({
    super.key,
    required this.booking,
    required this.onTap,
    this.subtitle,
  });
  final Booking booking;
  final VoidCallback onTap;
  final String? subtitle;

  @override
  Widget build(BuildContext context) => Card(
    child: InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    booking.offeringTitle,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                StatusBadge(booking.status),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '${booking.providerName} · ${booking.id}',
              style: const TextStyle(color: HomeaseColors.muted),
            ),
            const SizedBox(height: 8),
            Text(
              formatDateTime(booking.start),
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Text(
                  formatMoney(booking.agreedPrice),
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                if (booking.noShowRecorded) ...[
                  const SizedBox(width: 12),
                  const Text(
                    'Customer no-show recorded',
                    style: TextStyle(
                      color: Color(0xFF8A2424),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 6),
              Text(
                subtitle!,
                style: const TextStyle(
                  color: HomeaseColors.muted,
                  fontSize: 12,
                ),
              ),
            ],
          ],
        ),
      ),
    ),
  );
}
