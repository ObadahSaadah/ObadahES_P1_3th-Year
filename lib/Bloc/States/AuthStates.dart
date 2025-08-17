class AuthenticationState {
  final String token;
  final bool isLoggedIn;

  AuthenticationState({
    this.token =
        'eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYXBpL2xvZ2luIiwiaWF0IjoxNzU1MDg4MTI5LCJleHAiOjE3NTUwOTg5MjksIm5iZiI6MTc1NTA4ODEyOSwianRpIjoiN0hKanlIaDBRektFTlZUVCIsInN1YiI6IjciLCJwcnYiOiIyM2JkNWM4OTQ5ZjYwMGFkYjM5ZTcwMWM0MDA4NzJkYjdhNTk3NmY3In0.Dp6I0woRwLnL2FuO6nrr58L3DVNSzgCf1u8ZYhS2YGM',
    this.isLoggedIn = false,
  });
}
