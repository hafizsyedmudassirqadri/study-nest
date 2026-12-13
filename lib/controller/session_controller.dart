import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:study_nest/model/session_model.dart';

class SessionController extends GetxController {
  late SharedPreferences prefs;

  List<SessionModel> sessions = [];

  Rx<DateTime> selectedDate = DateTime.now().obs;

  Rx<TimeOfDay> selectedTime = const TimeOfDay(hour: 17, minute: 0).obs;

  // Total sessions
  int get totalSessions => sessions.length;

  // Completed sessions
  int get doneSessions => sessions.where((session) => session.isDone).length;

  // Pending sessions
  int get pendingSessions =>
      sessions.where((session) => !session.isDone).length;

  // Completion rate
  int get completionRate {
    if (sessions.isEmpty) {
      return 0;
    }

    return ((doneSessions / totalSessions) * 100).round();
  }

  // Next session
  String get nextSession {
    final pending = sessions.where((session) => !session.isDone).toList();

    pending.sort((a, b) => a.date.compareTo(b.date));

    if (pending.isEmpty) {
      return 'No pending session';
    }

    return pending.first.title;
  }

  // Initialize SharedPreferences and load data
  Future<void> loadSessions() async {
    prefs = await SharedPreferences.getInstance();

    String? data = prefs.getString('study_sessions');

    if (data != null) {
      List decodedData = jsonDecode(data);

      sessions = decodedData
          .map((item) => SessionModel.fromJson(item))
          .toList();
    }

    update();
  }

  // Save sessions
  Future<void> saveSessions() async {
    String data = jsonEncode(
      sessions.map((session) => session.toJson()).toList(),
    );

    await prefs.setString('study_sessions', data);
  }

  // Reset date and time
  void resetForm() {
    selectedDate.value = DateTime.now();

    selectedTime.value = const TimeOfDay(hour: 17, minute: 0);
  }

  // Select date
  Future<void> pickDate(BuildContext context) async {
    DateTime? date = await showDatePicker(
      context: context,
      initialDate: selectedDate.value,
      firstDate: DateUtils.dateOnly(DateTime.now()),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      selectedDate.value = date;
    }
  }

  // Select time
  Future<void> pickTime(BuildContext context) async {
    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: selectedTime.value,
    );

    if (time != null) {
      selectedTime.value = time;
    }
  }

  // Format time without intl
  String formatTime(TimeOfDay time) {
    int hour = time.hourOfPeriod;

    if (hour == 0) {
      hour = 12;
    }

    String minute = time.minute.toString().padLeft(2, '0');

    String period = time.period == DayPeriod.am ? 'AM' : 'PM';

    return '$hour:$minute $period';
  }

  // Format date without intl
  String formatDate(DateTime date) {
    List<String> days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    List<String> months = [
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

    return '${days[date.weekday - 1]}, ${date.day} ${months[date.month - 1]}';
  }

  // Add session
  Future<bool> addSession(String title, String description) async {
    if (title.trim().isEmpty) {
      Get.snackbar('Required', 'Please enter a session title');

      return false;
    }

    DateTime scheduledDate = DateTime(
      selectedDate.value.year,
      selectedDate.value.month,
      selectedDate.value.day,
      selectedTime.value.hour,
      selectedTime.value.minute,
    );

    SessionModel session = SessionModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title.trim(),
      description: description.trim(),
      date: scheduledDate.toIso8601String(),
      time: formatTime(selectedTime.value),
      isDone: false,
    );

    sessions.add(session);

    await saveSessions();

    update();

    return true;
  }

  // Change session status
  Future<void> changeStatus(int index) async {
    sessions[index].isDone = !sessions[index].isDone;

    await saveSessions();

    update();
  }

  // Delete session
  Future<void> deleteSession(int index) async {
    sessions.removeAt(index);

    await saveSessions();

    update();
  }
}
