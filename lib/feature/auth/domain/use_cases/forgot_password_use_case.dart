import 'package:injectable/injectable.dart';

import '../../../../src/core/api/network_result.dart';
import '../../../../src/core/usecase/use_case.dart';
import '../repositories/auth_repository.dart';

@injectable
class ForgotPasswordUseCase implements UseCase<NetworkResult<void>, String> {
  const ForgotPasswordUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<NetworkResult<void>> call(String email) =>
      _repository.forgotPassword(email);
}
