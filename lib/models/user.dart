class User {
  final String firstname;
  final String lastname;
  final String email;
  final String password;
  final String passwordConfirm;

  User({
    required this.firstname,
    required this.lastname,
    required this.email,
    required this.password,
    required this.passwordConfirm,
  });

  Map<String, dynamic> toJson() {
    return {
      'Firstname': firstname,
      'Lastname': lastname,
      'email': email,
      'password': password,
      'passwordConfirm': passwordConfirm,
    };
  }
}

class User2 {
  final String email;
  final String password;

  User2({required this.email, required this.password});

  Map<String, dynamic> toJson() => {
        'email': email,
        'password': password,
      };
}

