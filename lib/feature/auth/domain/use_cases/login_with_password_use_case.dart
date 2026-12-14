import 'package:injectable/injectable.dart';

import '../../../../src/core/api/network_result.dart';
import '../../../../src/core/usecase/use_case.dart';
import '../entities/auth_result.dart';
import '../repositories/auth_repository.dart';

typedef PasswordCredentials = ({String identifier, String password});

@injectable
class LoginWithPasswordUseCase
    implements UseCase<NetworkResult<AuthResult>, PasswordCredentials> {
  const LoginWithPasswordUseCase(this._repository);

  final AuthRepository _repository;

  @override
  Future<NetworkResult<AuthResult>> call(PasswordCredentials params) =>
      _repository.loginWithPassword(
        identifier: params.identifier,
        password: params.password,
      );
}
