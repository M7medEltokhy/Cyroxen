import 'package:injectable/injectable.dart';

import '../../../../src/core/api/api_error.dart';
import '../../../../src/core/api/network_result.dart';
import '../../../../src/core/usecase/use_case.dart';
import '../entities/auth_user.dart';
import '../entities/restore_result.dart';
import '../repositories/auth_repository.dart';

/// Cold start: is the stored session still valid?
@injectable
class RestoreSessionUseCase implements UseCase<RestoreResult, NoParams> {
  const RestoreSessionUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<RestoreResult> call(NoParams params) async {
    if (!await _repository.hasStoredSession()) return const NoSession();

    final result = await _repository.getCurrentUser();
    switch (result) {
      case NetworkSuccess<AuthUser>(:final data):
        return SessionRestored(data);
      case NetworkFailure<AuthUser>(:final error):
        // A 401 that survived the refresh interceptor means one of two things:
        // the refresh was rejected (tokens were cleared) or it failed
        // transiently (tokens are still there). Only the first ends the session.
        final rejected =
            error.type == ApiErrorType.unauthorized &&
            !await _repository.hasStoredSession();
        return rejected ? const SessionRejected() : SessionUnavailable(error);
    }
  }
}
