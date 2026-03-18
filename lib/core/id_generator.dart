import 'package:uuid/uuid.dart';

class IdGenerator {
  static final _uuid = Uuid();

  static String generateChatId() => _uuid.v4();
  static String generateMessageId() => _uuid.v4();
}
