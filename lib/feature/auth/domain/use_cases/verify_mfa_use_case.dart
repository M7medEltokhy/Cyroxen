import 'package:injectable/injectable.dart';

import '../../../../src/core/api/network_result.dart';
import '../../../../src/core/usecase/use_case.dart';
import '../entities/auth_result.dart';
import '../repositories/auth_repository.dart';

typedef MfaCodeParams = ({String ticket, String code});

@injectable
class VerifyMfaUseCase
    implements UseCase<NetworkResult<AuthResult>, MfaCodeParams> {
  const VerifyMfaUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<NetworkResult<AuthResult>> call(MfaCodeParams params) =>
      _repository.verifyMfa(ticket: params.ticket, code: params.code);
}
