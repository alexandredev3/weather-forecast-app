import 'package:weatherforecast/domain/entities/session_entity.dart';

class SessionModel extends SessionEntity {
  const SessionModel({
    required super.id,
    required super.userId,
    required super.accessToken,
    required super.expiredAt,
  });
}
