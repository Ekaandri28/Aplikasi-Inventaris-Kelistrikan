import 'package:flutter/material.dart';

class FormulirPeminjamanPickerService {
  static Future<DateTime?> pilihTanggal({
    required BuildContext context,
    required DateTime initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
    required String helpText,
  }) {
    return showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      helpText: helpText,
      cancelText: 'Batal',
      confirmText: 'Pilih',
    );
  }

  static Future<TimeOfDay?> pilihWaktu({
    required BuildContext context,
    required TimeOfDay initialTime,
    required String helpText,
  }) {
    return showTimePicker(
      context: context,
      initialTime: initialTime,
      helpText: helpText,
      cancelText: 'Batal',
      confirmText: 'Pilih',
    );
  }
}
