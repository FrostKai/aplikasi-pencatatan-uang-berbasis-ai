import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:noma/core/database/app_database.dart';
import 'package:noma/features/chatbot/data/chatbot_repository.dart';

void main() {
  test('getRecentMessages returns latest messages chronologically', () async {
    final db = AppDatabase.forTesting(NativeDatabase.memory());
    final repo = ChatbotRepository(db);

    try {
      final base = DateTime.now()
          .subtract(const Duration(minutes: 20))
          .millisecondsSinceEpoch;

      for (var i = 0; i < 10; i++) {
        await repo.addMessage(
          ChatMessagesCompanion.insert(
            role: i.isEven ? 'user' : 'assistant',
            content: 'message $i',
            createdAt: base + i,
          ),
        );
      }

      final messages = await repo.getRecentMessages(limit: 8);

      expect(messages.map((m) => m.content), [
        'message 2',
        'message 3',
        'message 4',
        'message 5',
        'message 6',
        'message 7',
        'message 8',
        'message 9',
      ]);
    } finally {
      await db.close();
    }
  });
}
