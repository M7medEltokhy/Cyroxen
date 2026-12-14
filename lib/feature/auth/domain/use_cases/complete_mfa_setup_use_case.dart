import 'package:injectable/injectable.dart';

import '../../../../src/core/api/network_result.dart';
import '../../../../src/core/usecase/use_case.dart';
import '../entities/auth_result.dart';
import '../repositories/auth_repository.dart';
import 'verify_mfa_use_case.dart';

@injectable
class CompleteMfaSetupUseCase
    implements UseCase<NetworkResult<AuthResult>, MfaCodeParams> {
  const CompleteMfaSetupUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<NetworkResult<AuthResult>> call(MfaCodeParams params) =>
      _repository.completeMfaSetup(ticket: params.ticket, code: params.code);
}
