import 'package:flutter/material.dart';

import '../models/match_request.dart';
import '../utils/theme.dart';
import '../widgets/custom_search_bar.dart';
import '../widgets/filter_chip.dart';
import '../widgets/match_card.dart';

enum MatchFilter {
  openMatches('Open Matches'),
  today('Today'),
  needOne('Need 1 Player'),
  needTwoPlus('Need 2+ Players');

  const MatchFilter(this.label);

  final String label;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.matches,
    required this.onMatchTap,
  });

  final List<MatchRequest> matches;
  final ValueChanged<MatchRequest> onMatchTap;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final Set<MatchFilter> _selectedFilters = {MatchFilter.openMatches};
  String _searchQuery = '';

  List<MatchRequest> get _visibleMatches {
    return widget.matches.where((match) {
      final query = _searchQuery.trim().toLowerCase();
      final matchesQuery =
          query.isEmpty ||
          match.teamName.toLowerCase().contains(query) ||
          match.fieldName.toLowerCase().contains(query) ||
          match.location.toLowerCase().contains(query);

      final matchesFilters = _selectedFilters.every((filter) {
        switch (filter) {
          case MatchFilter.openMatches:
            return match.isOpen;
          case MatchFilter.today:
            return match.date.toLowerCase() == 'today';
          case MatchFilter.needOne:
            return match.remainingSlots == 1;
          case MatchFilter.needTwoPlus:
            return match.remainingSlots >= 2;
        }
      });

      return matchesQuery && matchesFilters;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final visibleMatches = _visibleMatches;
    final openCount = widget.matches.where((match) => match.isOpen).length;
    final joinedCount = widget.matches
        .where((match) => match.isJoinedByUser)
        .length;
    final urgentMatches = widget.matches
        .where((match) => match.isOpen && match.remainingSlots == 1)
        .length;
    final featuredMatch = widget.matches.firstWhere(
      (match) => match.isOpen,
      orElse: () => widget.matches.first,
    );

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppTheme.darkNavy,
                          Color(0xFF102A44),
                          AppTheme.primaryGreen,
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.all(Radius.circular(36)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Icon(
                                Icons.sports_soccer_rounded,
                                color: Colors.white,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.accentYellow,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Text(
                                '$openCount live',
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      color: AppTheme.darkNavy,
                                      fontWeight: FontWeight.w900,
                                    ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 22),
                        Text(
                          'PLAYJOIN MATCHDAY',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: Colors.white70,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.2,
                              ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Find a team,\nfill a squad,\nplay tonight.',
                          style: Theme.of(context).textTheme.headlineLarge
                              ?.copyWith(color: Colors.white, height: 1.05),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Modern football meetup flow for teams missing players and solo players looking for the next game.',
                          style: Theme.of(context).textTheme.bodyLarge
                              ?.copyWith(color: Colors.white70, height: 1.5),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: _HeroCounter(
                                label: 'Urgent',
                                value: '$urgentMatches',
                                icon: Icons.flash_on_rounded,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _HeroCounter(
                                label: 'Joined',
                                value: '$joinedCount',
                                icon: Icons.sports_handball_rounded,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _HeroCounter(
                                label: 'Open',
                                value: '$openCount',
                                icon: Icons.stadium_rounded,
                                highlighted: true,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  _SearchArena(
                    searchQuery: _searchQuery,
                    selectedFilters: _selectedFilters,
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                    onToggleFilter: (filter) {
                      setState(() {
                        if (_selectedFilters.contains(filter)) {
                          _selectedFilters.remove(filter);
                        } else {
                          _selectedFilters.add(filter);
                        }
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final useColumn = constraints.maxWidth < 360;
                  if (useColumn) {
                    return Column(
                      children: [
                        _FeaturedFixture(
                          match: featuredMatch,
                          onTap: () => widget.onMatchTap(featuredMatch),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _VerticalStatCard(
                                title: 'Need 1 player',
                                value:
                                    '${widget.matches.where((match) => match.remainingSlots == 1 && match.isOpen).length}',
                                icon: Icons.flash_on_rounded,
                                color: AppTheme.accentYellow,
                                darkText: true,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _VerticalStatCard(
                                title: '2+ slots',
                                value:
                                    '${widget.matches.where((match) => match.remainingSlots >= 2 && match.isOpen).length}',
                                icon: Icons.groups_2_rounded,
                                color: AppTheme.darkNavy,
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  }

                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 7,
                        child: _FeaturedFixture(
                          match: featuredMatch,
                          onTap: () => widget.onMatchTap(featuredMatch),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 5,
                        child: Column(
                          children: [
                            _VerticalStatCard(
                              title: 'Need 1 player',
                              value:
                                  '${widget.matches.where((match) => match.remainingSlots == 1 && match.isOpen).length}',
                              icon: Icons.flash_on_rounded,
                              color: AppTheme.accentYellow,
                              darkText: true,
                            ),
                            const SizedBox(height: 12),
                            _VerticalStatCard(
                              title: '2+ slots',
                              value:
                                  '${widget.matches.where((match) => match.remainingSlots >= 2 && match.isOpen).length}',
                              icon: Icons.groups_2_rounded,
                              color: AppTheme.darkNavy,
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Live squad board',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Fixture-style requests with booked fields and open slots.',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: AppTheme.mutedTextColor(context),
                              ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceColor(context),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppTheme.borderColor(context)),
                    ),
                    child: Text(
                      '${visibleMatches.length} shown',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 14)),
          if (visibleMatches.isEmpty)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: _EmptyMatchesState(searchQuery: _searchQuery),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 120),
              sliver: SliverList.separated(
                itemCount: visibleMatches.length,
                itemBuilder: (context, index) {
                  final match = visibleMatches[index];
                  return MatchCard(
                    match: match,
                    onTap: () => widget.onMatchTap(match),
                  );
                },
                separatorBuilder: (_, __) => const SizedBox(height: 14),
              ),
            ),
        ],
      ),
    );
  }
}

class _SearchArena extends StatelessWidget {
  const _SearchArena({
    required this.searchQuery,
    required this.selectedFilters,
    required this.onChanged,
    required this.onToggleFilter,
  });

  final String searchQuery;
  final Set<MatchFilter> selectedFilters;
  final ValueChanged<String> onChanged;
  final ValueChanged<MatchFilter> onToggleFilter;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor(context),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppTheme.borderColor(context)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.softShadowColor(context),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppTheme.darkNavy,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.manage_search_rounded,
                  color: AppTheme.accentYellow,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Search Arena',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Look up teams, fields, and city fixtures',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.mutedTextColor(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          CustomSearchBar(onChanged: onChanged),
          const SizedBox(height: 12),
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: MatchFilter.values.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final filter = MatchFilter.values[index];
                final isSelected = selectedFilters.contains(filter);
                return PlayJoinFilterChip(
                  label: filter.label,
                  isSelected: isSelected,
                  onSelected: (_) => onToggleFilter(filter),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _FeaturedFixture extends StatelessWidget {
  const _FeaturedFixture({required this.match, required this.onTap});

  final MatchRequest match;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppTheme.darkNavy, Color(0xFF14344D)],
          ),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Featured Fixture',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white70,
                fontWeight: FontWeight.w800,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              match.teamName,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 8),
            Text(
              '${match.fieldName} • ${match.location}',
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                _FeaturedTag(
                  icon: Icons.schedule_rounded,
                  label: '${match.date} ${match.time}',
                ),
                _FeaturedTag(
                  icon: Icons.sports_football_rounded,
                  label: match.matchType,
                ),
                _FeaturedTag(
                  icon: Icons.groups_2_rounded,
                  label: '${match.remainingSlots} players needed',
                  highlighted: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FeaturedTag extends StatelessWidget {
  const _FeaturedTag({
    required this.icon,
    required this.label,
    this.highlighted = false,
  });

  final IconData icon;
  final String label;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: highlighted ? AppTheme.accentYellow : Colors.white12,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 18,
            color: highlighted ? AppTheme.darkNavy : Colors.white,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: highlighted ? AppTheme.darkNavy : Colors.white,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _VerticalStatCard extends StatelessWidget {
  const _VerticalStatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.darkText = false,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final bool darkText;

  @override
  Widget build(BuildContext context) {
    final textColor = darkText ? AppTheme.darkNavy : Colors.white;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: textColor),
          const SizedBox(height: 14),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroCounter extends StatelessWidget {
  const _HeroCounter({
    required this.label,
    required this.value,
    required this.icon,
    this.highlighted = false,
  });

  final String label;
  final String value;
  final IconData icon;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final background = highlighted
        ? AppTheme.accentYellow
        : Colors.white.withValues(alpha: 0.12);
    final textColor = highlighted ? AppTheme.darkNavy : Colors.white;

    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: textColor),
          const SizedBox(height: 10),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyMatchesState extends StatelessWidget {
  const _EmptyMatchesState({required this.searchQuery});

  final String searchQuery;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: AppTheme.darkNavy,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.stadium_rounded,
            size: 46,
            color: AppTheme.accentYellow,
          ),
          const SizedBox(height: 12),
          Text(
            'No live fixtures matched',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            searchQuery.isEmpty
                ? 'Try switching your football filters to discover more available squads.'
                : 'No result matched "$searchQuery". Try another team, venue, or city.',
            textAlign: TextAlign.center,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
