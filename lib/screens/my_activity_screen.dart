import 'package:flutter/material.dart';

import '../models/match_request.dart';
import '../utils/theme.dart';
import '../widgets/match_card.dart';

class MyActivityScreen extends StatelessWidget {
  const MyActivityScreen({
    super.key,
    required this.matches,
    required this.onMatchTap,
  });

  final List<MatchRequest> matches;
  final ValueChanged<MatchRequest> onMatchTap;

  @override
  Widget build(BuildContext context) {
    final createdMatches = matches
        .where((match) => match.isCreatedByUser)
        .toList();
    final joinedMatches = matches
        .where((match) => match.isJoinedByUser)
        .toList();
    final createdOpen = createdMatches.where((match) => match.isOpen).length;

    return DefaultTabController(
      length: 2,
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          AppTheme.darkNavy,
                          Color(0xFF17314A),
                          AppTheme.primaryGreen,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(34),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Your football dashboard',
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(color: Colors.white, fontSize: 28),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'A split activity center for requests you created and matches you joined.',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      SizedBox(
                        width: (MediaQuery.of(context).size.width - 60) / 3,
                        child: _ActivityStatCard(
                          title: 'Created',
                          value: '${createdMatches.length}',
                          icon: Icons.campaign_rounded,
                        ),
                      ),
                      SizedBox(
                        width: (MediaQuery.of(context).size.width - 60) / 3,
                        child: _ActivityStatCard(
                          title: 'Joined',
                          value: '${joinedMatches.length}',
                          icon: Icons.sports_handball_rounded,
                        ),
                      ),
                      SizedBox(
                        width: (MediaQuery.of(context).size.width - 60) / 3,
                        child: _ActivityStatCard(
                          title: 'Open',
                          value: '$createdOpen',
                          icon: Icons.flash_on_rounded,
                          highlighted: true,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceColor(context),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: AppTheme.borderColor(context)),
                    ),
                    child: const TabBar(
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicator: BoxDecoration(
                        color: AppTheme.darkNavy,
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      padding: EdgeInsets.all(6),
                      tabs: [
                        Tab(text: 'Created Requests'),
                        Tab(text: 'Joined Matches'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _ActivityBoard(
                    title: 'Created Requests',
                    subtitle:
                        'Requests you published for other players to join.',
                    matches: createdMatches,
                    emptyTitle: 'No created requests yet',
                    emptyMessage:
                        'Your football event requests will appear here after you create one.',
                    onMatchTap: onMatchTap,
                  ),
                  _ActivityBoard(
                    title: 'Joined Matches',
                    subtitle:
                        'Matches where you already claimed a place in the squad.',
                    matches: joinedMatches,
                    emptyTitle: 'No joined matches yet',
                    emptyMessage:
                        'Join a fixture from the home screen and it will appear here.',
                    onMatchTap: onMatchTap,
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

class _ActivityBoard extends StatelessWidget {
  const _ActivityBoard({
    required this.title,
    required this.subtitle,
    required this.matches,
    required this.emptyTitle,
    required this.emptyMessage,
    required this.onMatchTap,
  });

  final String title;
  final String subtitle;
  final List<MatchRequest> matches;
  final String emptyTitle;
  final String emptyMessage;
  final ValueChanged<MatchRequest> onMatchTap;

  @override
  Widget build(BuildContext context) {
    if (matches.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor(context),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: AppTheme.borderColor(context)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    color: AppTheme.primaryGreen.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: const Icon(
                    Icons.sports_soccer_rounded,
                    size: 34,
                    color: AppTheme.primaryGreen,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  emptyTitle,
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  emptyMessage,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.mutedTextColor(context),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 120),
      itemCount: matches.length + 1,
      separatorBuilder: (_, __) => const SizedBox(height: 14),
      itemBuilder: (context, index) {
        if (index == 0) {
          return Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppTheme.surfaceColor(context),
              borderRadius: BorderRadius.circular(26),
              border: Border.all(color: AppTheme.borderColor(context)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppTheme.mutedTextColor(context),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    _MiniBadge(label: '${matches.length} total', dark: true),
                    const SizedBox(width: 8),
                    _MiniBadge(
                      label:
                          '${matches.where((match) => match.isOpen).length} still open',
                    ),
                  ],
                ),
              ],
            ),
          );
        }

        final match = matches[index - 1];
        return MatchCard(match: match, onTap: () => onMatchTap(match));
      },
    );
  }
}

class _ActivityStatCard extends StatelessWidget {
  const _ActivityStatCard({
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
    final isDark = AppTheme.isDark(context);

    return Container(
      padding: const EdgeInsets.all(16),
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
                  : (isDark ? Colors.white : AppTheme.darkText),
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

class _MiniBadge extends StatelessWidget {
  const _MiniBadge({required this.label, this.dark = false});

  final String label;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final isDark = AppTheme.isDark(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: dark ? AppTheme.darkNavy : AppTheme.subtleSurfaceColor(context),
        borderRadius: BorderRadius.circular(16),
        border: dark ? null : Border.all(color: AppTheme.borderColor(context)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: dark
              ? Colors.white
              : (isDark ? Colors.white : AppTheme.darkText),
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
