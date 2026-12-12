import 'package:flutter_test/flutter_test.dart';
import 'package:lto_exam_coach/services/notification_service.dart';

void main() {
  group('Reminder follows the user\'s study time', () {
    test('first open sets the usual time', () {
      expect(NotificationService.learnUsualMinute(null, DateTime(2026, 1, 1, 10, 30)),
          10 * 60 + 30);
    });

    test('late-night and early opens are clamped to 8 AM - 9 PM', () {
      expect(NotificationService.learnUsualMinute(null, DateTime(2026, 1, 1, 1, 0)),
          8 * 60);
      expect(NotificationService.learnUsualMinute(null, DateTime(2026, 1, 1, 23, 45)),
          21 * 60);
    });

    test('later opens move the usual time gradually', () {
      final next = NotificationService.learnUsualMinute(
          9 * 60, DateTime(2026, 1, 1, 12, 0));
      expect(next, 10 * 60); // (2 * 540 + 720) / 3
    });

    test('messages exist in both languages and vary by day', () {
      for (final fil in [false, true]) {
        final titles = {
          for (var d = 1; d <= NotificationService.reminderDays; d++)
            NotificationService.reminderMessage(d, fil).$1
        };
        expect(titles.length, NotificationService.reminderDays);
      }
      expect(NotificationService.reminderMessage(1, true).$1,
          isNot(NotificationService.reminderMessage(1, false).$1));
    });
  });
}
