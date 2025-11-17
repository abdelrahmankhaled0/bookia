abstract class AuthStates {}

class AuthInitialState extends AuthStates {}

class AuthLoadingLoginState extends AuthStates {}

class AuthSuccessLoginState extends AuthStates {}

class AuthErrorLoginState extends AuthStates {}

class AuthLoadingRegisterState extends AuthStates {}

class AuthSuccessRegisterState extends AuthStates {}

class AuthErrorRegisterState extends AuthStates {}
