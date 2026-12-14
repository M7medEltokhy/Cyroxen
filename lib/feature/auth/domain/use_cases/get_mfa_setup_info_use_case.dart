import 'package:injectable/injectable.dart';

import '../../../../src/core/api/network_result.dart';
import '../../../../src/core/usecase/use_case.dart';
import '../entities/mfa_setup_info.dart';
import '../repositories/auth_repository.dart';

@injectable
class GetMfaSetupInfoUseCase
    implements UseCase<NetworkResult<MfaSetupInfo>, String> {
  const GetMfaSetupInfoUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<NetworkResult<MfaSetupInfo>> call(String ticket) =>
      _repository.getMfaSetupInfo(ticket);
}
