import 'package:expense_tracker/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DatePickerField extends StatefulWidget {
  const DatePickerField({super.key, this.label = 'Date', this.onChanged});

  final String label;
  final ValueChanged<DateTime>? onChanged;

  @override
  State<DatePickerField> createState() => _DatePickerFieldState();
}

class _DatePickerFieldState extends State<DatePickerField> {
  final TextEditingController _controller = TextEditingController();

  DateTime? _selectedDate;
  String? _errorText;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Validate manually entered date
  void _validateDate(String value) {
    if (value.isEmpty) {
      setState(() => _errorText = 'Please enter a date');
      return;
    }

    final date = DateTime.tryParse(value);

    if (date == null ||
        date.year.toString().padLeft(4, '0') != value.split('-')[0] ||
        date.month.toString().padLeft(2, '0') != value.split('-')[1] ||
        date.day.toString().padLeft(2, '0') != value.split('-')[2]) {
      setState(() {
        _errorText = 'Invalid date. Use YYYY-MM-DD';
        _selectedDate = null;
      });
      return;
    }

    if (date.year < 2020 || date.year > 2035) {
      setState(() {
        _errorText = 'Date must be between 2020 and 2035';
        _selectedDate = null;
      });
      return;
    }

    setState(() {
      _errorText = null;
      _selectedDate = date;
    });

    widget.onChanged?.call(date);
  }

  // Open calendar
  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );

    if (picked != null) {
      final formatted =
          '${picked.year.toString().padLeft(4, '0')}-'
          '${picked.month.toString().padLeft(2, '0')}-'
          '${picked.day.toString().padLeft(2, '0')}';

      setState(() {
        _controller.text = formatted;
        _selectedDate = picked;
        _errorText = null;
      });

      widget.onChanged?.call(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: _controller,
        keyboardType: TextInputType.datetime,
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'[0-9-]')),
          LengthLimitingTextInputFormatter(10),
        ],
        onChanged: _validateDate,
        decoration: InputDecoration(
          labelText: widget.label,
          hintText: 'YYYY-MM-DD',
          errorText: _errorText,
          suffixIcon: IconButton(
            onPressed: _pickDate,
            icon: const Icon(Icons.calendar_today_outlined),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.primary),
          ),
        ),
      ),
    );
  }
}
