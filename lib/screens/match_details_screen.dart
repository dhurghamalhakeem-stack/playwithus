import 'package:flutter/material.dart';

import '../models/match_request.dart';
import '../utils/theme.dart';

class MatchDetailsScreen extends StatelessWidget {
  const MatchDetailsScreen({
    super.key,
    required this.match,
    required this.onJoinMatch,
  });

  final MatchRequest match;
  final VoidCallback onJoinMatch;

  @override
  Widget build(BuildContext context) {
    final canJoin = match.isOpen && !match.isJoinedByUser;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: 'Back',
        ),
        title: const Text('Match Details'),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(18, 14, 18, 20),
                children: [
                  _DetailsHero(match: match),
                  const SizedBox(height: 18),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _QuickStatTile(
                          title: 'Needed',
                          value: '${match.totalNeeded}',
                          icon: Icons.groups_2_rounded,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _QuickStatTile(
                          title: 'Joined',
                          value: '${match.joinedPlayers}',
                          icon: Icons.sports_handball_rounded,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _QuickStatTile(
                          title: 'Left',
                          value: '${match.remainingSlots}',
                          icon: Icons.flash_on_rounded,
                          highlighted: true,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _WidePanel(
                    title: 'Event Snapshot',
                    icon: Icons.scoreboard_rounded,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _InfoTile(
                                label: 'Date',
                                value: match.date,
                                icon: Icons.event_rounded,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _InfoTile(
                                label: 'Kickoff',
                                value: match.time,
                                icon: Icons.access_time_filled_rounded,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _InfoTile(
                                label: 'Format',
                                value: match.matchType,
                                icon: Icons.sports_football_rounded,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _InfoTile(
                                label: 'Status',
                                value: match.statusLabel,
                                icon: Icons.verified_rounded,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _WidePanel(
                    title: 'Venue',
                    icon: Icons.stadium_rounded,
                    child: Column(
                      children: [
                        _InfoTile(
                          label: 'Field',
                          value: match.fieldName,
                          icon: Icons.stadium_rounded,
                        ),
                        const SizedBox(height: 12),
                        _InfoTile(
                          label: 'City',
                          value: match.location,
                          icon: Icons.location_on_rounded,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _WidePanel(
                    title: 'Your Activity',
                    icon: Icons.person_pin_circle_rounded,
                    child: Column(
                      children: [
                        _InfoTile(
                          label: 'Created by you',
                          value: match.isCreatedByUser ? 'Yes' : 'No',
                          icon: Icons.campaign_rounded,
                        ),
                        const SizedBox(height: 12),
                        _InfoTile(
                          label: 'Joined by you',
                          value: match.isJoinedByUser ? 'Yes' : 'Not yet',
                          icon: Icons.person_add_alt_1_rounded,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  _WidePanel(
                    title: 'Organizer Notes',
                    icon: Icons.edit_note_rounded,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.elevatedSurfaceColor(context),
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: AppTheme.borderColor(context),
                        ),
                      ),
                      child: Text(
                        match.notes,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppTheme.primaryTextColor(context),
                          height: 1.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SafeArea(
              top: false,
              minimum: const EdgeInsets.fromLTRB(18, 10, 18, 20),
              child: FilledButton.icon(
                onPressed: canJoin
                    ? () {
                        onJoinMatch();
                        Navigator.of(context).pop(true);
                      }
                    : null,
                icon: Icon(
                  match.isJoinedByUser
                      ? Icons.verified_rounded
                      : match.isOpen
                      ? Icons.sports_soccer_rounded
                      : Icons.lock_rounded,
                ),
                label: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  child: Text(
                    match.isJoinedByUser
                        ? 'Already Joined'
                        : match.isOpen
                        ? 'Join This Match'
                        : 'Match Full',
                  ),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.primaryGreen,
                  disabledBackgroundColor: AppTheme.isDark(context)
                      ? AppTheme.darkRaised
                      : const Color(0xFFCBD5E1),
                  disabledForegroundColor: AppTheme.isDark(context)
                      ? AppTheme.mutedText
                      : Colors.white70,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailsHero extends StatelessWidget {
  const _DetailsHero({required this.match});

  final MatchRequest match;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppTheme.darkNavy, Color(0xFF12344E), AppTheme.primaryGreen],
        ),
        borderRadius: BorderRadius.circular(34),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 62,
                height: 62,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Icon(
                  Icons.shield_rounded,
                  color: AppTheme.accentYellow,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: match.isOpen ? AppTheme.accentYellow : Colors.white24,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Text(
                  match.statusLabel,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: match.isOpen ? AppTheme.darkNavy : Colors.white,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            match.teamName,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: Colors.white,
              fontSize: 30,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            '${match.fieldName} • ${match.location}',
            style: Theme.of(
              context,
            ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _HeroLabel(
                    label: 'Kickoff',
                    value: '${match.date}\n${match.time}',
                  ),
                ),
                Expanded(
                  child: _HeroLabel(
                    label: 'Need',
                    value: '${match.remainingSlots} players',
                  ),
                ),
                Expanded(
                  child: _HeroLabel(label: 'Format', value: match.matchType),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroLabel extends StatelessWidget {
  const _HeroLabel({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label.toUpperCase(),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Colors.white60,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            height: 1.3,
          ),
        ),
      ],
    );
  }
}

class _QuickStatTile extends StatelessWidget {
  const _QuickStatTile({
    required this.title,
    required this.value,
    required this.icon,
    this.highlighted = false,
  });

  final String title;
  final String value;
  final IconData icon;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: highlighted
            ? AppTheme.accentYellow
            : AppTheme.surfaceColor(context),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: highlighted
              ? Colors.transparent
              : AppTheme.borderColor(context),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: highlighted ? AppTheme.darkNavy : AppTheme.primaryGreen,
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: highlighted
                  ? AppTheme.darkNavy
                  : AppTheme.primaryTextColor(context),
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: highlighted
                  ? AppTheme.darkNavy
                  : AppTheme.mutedTextColor(context),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _WidePanel extends StatelessWidget {
  const _WidePanel({
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor(context),
        borderRadius: BorderRadius.circular(28),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppTheme.primaryGreen.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: AppTheme.primaryGreen, size: 20),
              ),
              const SizedBox(width: 12),
              Text(title, style: Theme.of(context).textTheme.titleLarge),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.elevatedSurfaceColor(context),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppTheme.borderColor(context)),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor(context),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              size: 18,
              color: AppTheme.isDark(context)
                  ? AppTheme.accentYellow
                  : AppTheme.darkNavy,
            ),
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
