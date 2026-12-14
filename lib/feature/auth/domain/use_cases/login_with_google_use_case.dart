import 'package:injectable/injectable.dart';

import '../../../../src/core/api/network_result.dart';
import '../../../../src/core/usecase/use_case.dart';
import '../entities/auth_result.dart';
import '../repositories/auth_repository.dart';

@injectable
class LoginWithGoogleUseCase
    implements UseCase<NetworkResult<AuthResult>, String> {
  const LoginWithGoogleUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<NetworkResult<AuthResult>> call(String idToken) =>
      _repository.loginWithGoogle(idToken);
}
