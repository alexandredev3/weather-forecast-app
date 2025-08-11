import 'package:equatable/equatable.dart';

class SessionEntity extends Equatable {
  final String id;
  final String userId;
  final String accessToken;
  final DateTime expiredAt;

  const SessionEntity({
    required this.id,
    required this.userId,
    required this.accessToken,
    required this.expiredAt,
  });

  @override
  List<Object?> get props => [id, userId, accessToken, expiredAt];
}
