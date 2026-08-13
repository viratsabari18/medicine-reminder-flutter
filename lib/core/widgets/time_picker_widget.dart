import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:medicine_reminder/core/constants/date_constants.dart';

class TimePickerWidget extends StatefulWidget {
  final TimeOfDay? initialTime;
  final String label;
  final String? hint;
  final Function(TimeOfDay)? onTimeSelected;
  final bool required;
  final String? errorText;
  final bool showSeconds;

  const TimePickerWidget({
    super.key,
    this.initialTime,
    required this.label,
    this.hint,
    this.onTimeSelected,
    this.required = false,
    this.errorText,
    this.showSeconds = false,
  });

  @override
  State<TimePickerWidget> createState() => _TimePickerWidgetState();
}

class _TimePickerWidgetState extends State<TimePickerWidget> {
  TimeOfDay? _selectedTime;
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _selectedTime = widget.initialTime;
    _updateController();
  }

  @override
  void didUpdateWidget(TimePickerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialTime != oldWidget.initialTime) {
      _selectedTime = widget.initialTime;
      _updateController();
    }
  }

  void _updateController() {
    if (_selectedTime != null) {
      final now = DateTime.now();
      final dateTime = DateTime(
        now.year,
        now.month,
        now.day,
        _selectedTime!.hour,
        _selectedTime!.minute,
      );
      _controller.text = DateFormat(DateConstants.timeFormat).format(dateTime);
    } else {
      _controller.text = '';
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Theme.of(context).primaryColor,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            timePickerTheme: TimePickerThemeData(
              backgroundColor: Theme.of(context).cardColor,
              hourMinuteTextColor: Theme.of(context).textTheme.bodyLarge?.color,
              dayPeriodTextColor: Theme.of(context).textTheme.bodyLarge?.color,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
        _updateController();
      });
      if (widget.onTimeSelected != null) {
        widget.onTimeSelected!(picked);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () => _selectTime(context),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.light
                  ? Colors.grey[50]
                  : Colors.grey[800],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: widget.errorText != null
                    ? Theme.of(context).colorScheme.error
                    : Theme.of(context).dividerColor,
                width: widget.errorText != null ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.access_time,
                  size: 20,
                  color: Theme.of(context).hintColor,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    _selectedTime != null
                        ? _selectedTime!.format(context)
                        : widget.hint ?? 'Select time',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: _selectedTime != null
                              ? null
                              : Theme.of(context).hintColor,
                        ),
                  ),
                ),
                Icon(
                  Icons.arrow_drop_down,
                  color: Theme.of(context).hintColor,
                ),
              ],
            ),
          ),
        ),
        if (widget.errorText != null) ...[
          const SizedBox(height: 4),
          Text(
            widget.errorText!,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.error,
                ),
          ),
        ],
        if (widget.required) ...[
          const SizedBox(height: 4),
          Text(
            'Required',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).hintColor,
                ),
          ),
        ],
      ],
    );
  }
}

class TimeRangePickerWidget extends StatefulWidget {
  final TimeOfDay? startTime;
  final TimeOfDay? endTime;
  final String label;
  final Function(TimeOfDay start, TimeOfDay end)? onTimeRangeSelected;

  const TimeRangePickerWidget({
    super.key,
    this.startTime,
    this.endTime,
    required this.label,
    this.onTimeRangeSelected,
  });

  @override
  State<TimeRangePickerWidget> createState() => _TimeRangePickerWidgetState();
}

class _TimeRangePickerWidgetState extends State<TimeRangePickerWidget> {
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;

  @override
  void initState() {
    super.initState();
    _startTime = widget.startTime;
    _endTime = widget.endTime;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TimePickerWidget(
                label: 'Start',
                initialTime: _startTime,
                onTimeSelected: (time) {
                  setState(() {
                    _startTime = time;
                  });
                  _notifyRangeSelected();
                },
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: TimePickerWidget(
                label: 'End',
                initialTime: _endTime,
                onTimeSelected: (time) {
                  setState(() {
                    _endTime = time;
                  });
                  _notifyRangeSelected();
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _notifyRangeSelected() {
    if (_startTime != null && _endTime != null && widget.onTimeRangeSelected != null) {
      widget.onTimeRangeSelected!(_startTime!, _endTime!);
    }
  }
}