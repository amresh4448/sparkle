
abstract class AuthRepository {


  Future<void> createAccount({
    required String email,
    required String password,
    required String fullName,
    required DateTime dateOfBirth,
    required String bloodGroup,
    required String allergies,
  });

    Future<void> login({
    required String email,
    required String password,
  });
}

