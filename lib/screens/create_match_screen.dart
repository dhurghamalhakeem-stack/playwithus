import 'package:flutter/material.dart';

import '../data/dummy_locations.dart';
import '../models/match_request.dart';
import '../utils/theme.dart';

class CreateMatchScreen extends StatefulWidget {
  const CreateMatchScreen({super.key, required this.onCreateMatch});

  final ValueChanged<MatchRequest> onCreateMatch;

  @override
  State<CreateMatchScreen> createState() => _CreateMatchScreenState();
}

class _CreateMatchScreenState extends State<CreateMatchScreen> {
  static const List<String> _availableLocations = [
    'Istanbul',
    'Ankara',
    'Izmir',
    'Baghdad',
    'Basra',
    'Erbil',
    'Berlin',
    'Munich',
  ];

  final _formKey = GlobalKey<FormState>();
  final _teamNameController = TextEditingController();
  final _fieldNameController = TextEditingController();
  final _locationController = TextEditingController();
  final _dateController = TextEditingController();
  final _timeController = TextEditingController();
  final _notesController = TextEditingController();

  String _matchType = '5v5';
  int _missingPlayers = 1;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String? _selectedLocation;

  @override
  void dispose() {
    _teamNameController.dispose();
    _fieldNameController.dispose();
    _locationController.dispose();
    _dateController.dispose();
    _timeController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _submitForm() {
    final formState = _formKey.currentState;
    if (formState == null || !formState.validate()) {
      return;
    }

    final match = MatchRequest(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      teamName: _teamNameController.text.trim(),
      fieldName: _fieldNameController.text.trim(),
      location: _locationController.text.trim(),
      date: _dateController.text.trim(),
      time: _timeController.text.trim(),
      matchType: _matchType,
      notes: _notesController.text.trim().isEmpty
          ? 'No extra notes added.'
          : _notesController.text.trim(),
      totalNeeded: _missingPlayers,
      joinedPlayers: 0,
      isCreatedByUser: true,
      isJoinedByUser: false,
    );

    widget.onCreateMatch(match);
    formState.reset();
    _teamNameController.clear();
    _fieldNameController.clear();
    _locationController.clear();
    _dateController.clear();
    _timeController.clear();
    _notesController.clear();
    setState(() {
      _matchType = '5v5';
      _missingPlayers = 1;
      _selectedDate = null;
      _selectedTime = null;
      _selectedLocation = null;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Match request published successfully.'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppTheme.primaryGreen,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  String? _requiredField(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
    );

    if (pickedDate == null) {
      return;
    }

    setState(() {
      _selectedDate = pickedDate;
      _dateController.text = _formatDate(pickedDate);
    });
  }

  Future<void> _pickTime() async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );

    if (pickedTime == null) {
      return;
    }

    setState(() {
      _selectedTime = pickedTime;
      _timeController.text = _formatTime(pickedTime);
    });
  }

  String _formatDate(DateTime date) {
    const monthNames = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    return '${date.day} ${monthNames[date.month - 1]} ${date.year}';
  }

  String _formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final suffix = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $suffix';
  }

  @override
  Widget build(BuildContext context) {
    final locations = <String>{
      ...dummyLocations,
      ..._availableLocations,
    }.toList()..sort();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 120),
        child: Form(
          key: _formKey,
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
                      Color(0xFF17324B),
                      AppTheme.primaryGreen,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(34),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.add_chart_rounded,
                            color: AppTheme.accentYellow,
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white12,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Text(
                            'MATCH CREATOR',
                            style: Theme.of(context).textTheme.bodyMedium
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Text(
                      'Build a new squad request in one screen.',
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(color: Colors.white, fontSize: 28),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'This layout is organized like a publishing dashboard: who is playing, where the match happens, and how many players are still needed.',
                      style: Theme.of(
                        context,
                      ).textTheme.bodyLarge?.copyWith(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              _CreatePanel(
                title: 'Club',
                icon: Icons.shield_rounded,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _teamNameController,
                      validator: (value) => _requiredField(value, 'Team name'),
                      decoration: const InputDecoration(
                        labelText: 'Team name',
                        hintText: 'Example: PlayJoin United',
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _fieldNameController,
                      validator: (value) => _requiredField(value, 'Field name'),
                      decoration: const InputDecoration(
                        labelText: 'Field name',
                        hintText: 'Example: City Arena',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _CreatePanel(
                title: 'Kickoff',
                icon: Icons.schedule_rounded,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _dateController,
                      validator: (value) => _requiredField(value, 'Date'),
                      readOnly: true,
                      onTap: _pickDate,
                      decoration: const InputDecoration(
                        labelText: 'Date',
                        hintText: 'Select match date',
                        prefixIcon: Icon(Icons.event_rounded),
                        suffixIcon: Icon(Icons.calendar_month_rounded),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextFormField(
                      controller: _timeController,
                      validator: (value) => _requiredField(value, 'Time'),
                      readOnly: true,
                      onTap: _pickTime,
                      decoration: const InputDecoration(
                        labelText: 'Time',
                        hintText: 'Select kickoff time',
                        prefixIcon: Icon(Icons.access_time_filled_rounded),
                        suffixIcon: Icon(Icons.schedule_rounded),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _CreatePanel(
                title: 'Venue & Setup',
                icon: Icons.stadium_rounded,
                child: Column(
                  children: [
                    DropdownButtonFormField<String>(
                      initialValue: _selectedLocation,
                      validator: (value) => _requiredField(value, 'Location'),
                      decoration: const InputDecoration(
                        labelText: 'City / Location',
                        hintText: 'Choose a location',
                        prefixIcon: Icon(Icons.location_on_rounded),
                      ),
                      items: locations
                          .map(
                            (location) => DropdownMenuItem<String>(
                              value: location,
                              child: Text(location),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedLocation = value;
                          _locationController.text = value ?? '';
                        });
                      },
                    ),
                    const SizedBox(height: 14),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final useVerticalLayout = constraints.maxWidth < 430;

                        final matchTypeField = DropdownButtonFormField<String>(
                          initialValue: _matchType,
                          decoration: const InputDecoration(
                            labelText: 'Match type',
                            prefixIcon: Icon(Icons.sports_football_rounded),
                          ),
                          items: const [
                            DropdownMenuItem(value: '5v5', child: Text('5v5')),
                            DropdownMenuItem(value: '7v7', child: Text('7v7')),
                            DropdownMenuItem(
                              value: 'Friendly Match',
                              child: Text('Friendly Match'),
                            ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              _matchType = value ?? '5v5';
                            });
                          },
                        );

                        final missingPlayersField =
                            DropdownButtonFormField<int>(
                              initialValue: _missingPlayers,
                              decoration: const InputDecoration(
                                labelText: 'Missing players',
                                prefixIcon: Icon(Icons.groups_2_rounded),
                              ),
                              items: List.generate(
                                8,
                                (index) => DropdownMenuItem(
                                  value: index + 1,
                                  child: Text('${index + 1} players'),
                                ),
                              ),
                              onChanged: (value) {
                                setState(() {
                                  _missingPlayers = value ?? 1;
                                });
                              },
                            );

                        if (useVerticalLayout) {
                          return Column(
                            children: [
                              matchTypeField,
                              const SizedBox(height: 14),
                              missingPlayersField,
                            ],
                          );
                        }

                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: matchTypeField),
                            const SizedBox(width: 12),
                            Expanded(child: missingPlayersField),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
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
                child: Row(
                  children: [
                    Expanded(
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final useVerticalLayout = constraints.maxWidth < 430;

                          final previewItems = [
                            Expanded(
                              child: _PreviewPill(
                                label: 'Format',
                                value: _matchType,
                                icon: Icons.sports_football_rounded,
                              ),
                            ),
                            Expanded(
                              child: _PreviewPill(
                                label: 'Need',
                                value: '$_missingPlayers players',
                                icon: Icons.groups_2_rounded,
                                highlighted: true,
                              ),
                            ),
                          ];

                          if (useVerticalLayout) {
                            return Column(
                              children: [
                                _PreviewPill(
                                  label: 'Format',
                                  value: _matchType,
                                  icon: Icons.sports_football_rounded,
                                ),
                                const SizedBox(height: 12),
                                _PreviewPill(
                                  label: 'Need',
                                  value: '$_missingPlayers players',
                                  icon: Icons.groups_2_rounded,
                                  highlighted: true,
                                ),
                              ],
                            );
                          }

                          return Row(
                            children: [
                              previewItems.first,
                              const SizedBox(width: 12),
                              previewItems.last,
                            ],
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _CreatePanel(
                title: 'Notes',
                icon: Icons.edit_note_rounded,
                child: TextFormField(
                  controller: _notesController,
                  minLines: 3,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    labelText: 'Notes (optional)',
                    hintText:
                        'Mention jersey color, team level, arrival time, or anything players should know.',
                  ),
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _submitForm,
                  icon: const Icon(Icons.rocket_launch_rounded),
                  label: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 18),
                    child: Text('Publish Match Request'),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTheme.isDark(context)
                        ? AppTheme.primaryGreen
                        : AppTheme.darkNavy,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CreatePanel extends StatelessWidget {
  const _CreatePanel({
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

class _PreviewPill extends StatelessWidget {
  const _PreviewPill({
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
    final isDark = AppTheme.isDark(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: highlighted
            ? AppTheme.accentYellow
            : AppTheme.elevatedSurfaceColor(context),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: highlighted
              ? Colors.transparent
              : AppTheme.borderColor(context),
        ),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: highlighted ? AppTheme.darkNavy : AppTheme.primaryGreen,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: highlighted
                        ? AppTheme.darkNavy
                        : AppTheme.mutedTextColor(context),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: highlighted
                        ? AppTheme.darkNavy
                        : (isDark ? Colors.white : AppTheme.darkText),
                    fontWeight: FontWeight.w900,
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
