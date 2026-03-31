import 'package:flutter/material.dart';

import '../models/match_request.dart';
import '../utils/theme.dart';

class MatchCard extends StatelessWidget {
  const MatchCard({super.key, required this.match, required this.onTap});

  final MatchRequest match;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final needLabel = match.remainingSlots == 1
        ? 'Need 1 player'
        : 'Need ${match.remainingSlots} players';
    final isDark = AppTheme.isDark(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor(context),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(color: AppTheme.borderColor(context)),
          boxShadow: [
            BoxShadow(
              color: AppTheme.softShadowColor(context),
              blurRadius: 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(17),
              decoration: const BoxDecoration(
                color: AppTheme.darkNavy,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: Colors.white12,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.shield_rounded,
                            color: AppTheme.accentYellow,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                match.teamName,
                                style: Theme.of(context).textTheme.titleLarge
                                    ?.copyWith(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w900,
                                    ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                match.matchType,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: Colors.white70,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  _StatusBadge(label: match.statusLabel, isOpen: match.isOpen),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(17),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _BoardItem(
                          icon: Icons.stadium_rounded,
                          label: 'Field',
                          value: match.fieldName,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _BoardItem(
                          icon: Icons.location_on_rounded,
                          label: 'City',
                          value: match.location,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _BoardItem(
                          icon: Icons.event_rounded,
                          label: 'Date',
                          value: match.date,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _BoardItem(
                          icon: Icons.access_time_filled_rounded,
                          label: 'Time',
                          value: match.time,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: match.isOpen
                            ? [
                                AppTheme.primaryGreen.withValues(
                                  alpha: isDark ? 0.18 : 0.10,
                                ),
                                AppTheme.primaryGreen.withValues(
                                  alpha: isDark ? 0.24 : 0.18,
                                ),
                              ]
                            : [
                                AppTheme.elevatedSurfaceColor(context),
                                AppTheme.subtleSurfaceColor(context),
                              ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: match.isOpen
                            ? AppTheme.primaryGreen.withValues(alpha: 0.24)
                            : AppTheme.borderColor(context),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: match.isOpen
                                ? AppTheme.primaryGreen
                                : AppTheme.darkNavy,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Icon(
                            match.isOpen
                                ? Icons.groups_2_rounded
                                : Icons.lock_rounded,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                needLabel,
                                style: Theme.of(context).textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.w900),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                match.isOpen
                                    ? '${match.joinedPlayers} already joined • Tap to open fixture'
                                    : 'All required players already joined',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: AppTheme.mutedTextColor(context),
                                    ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        Icon(
                          Icons.arrow_outward_rounded,
                          size: 20,
                          color: match.isOpen
                              ? AppTheme.primaryGreen
                              : AppTheme.mutedTextColor(context),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.label, required this.isOpen});

  final String label;
  final bool isOpen;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: isOpen ? AppTheme.accentYellow : Colors.white24,
        borderRadius: BorderRadius.circular(16),
        border: isOpen
            ? null
            : Border.all(color: Colors.white.withValues(alpha: 0.14)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: isOpen ? AppTheme.darkNavy : Colors.white,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _BoardItem extends StatelessWidget {
  const _BoardItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final isDark = AppTheme.isDark(context);

    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: AppTheme.elevatedSurfaceColor(context),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.borderColor(context)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: isDark
                  ? AppTheme.primaryGreen.withValues(alpha: 0.16)
                  : AppTheme.primaryGreen.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, size: 18, color: AppTheme.primaryGreen),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.mutedTextColor(context),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
