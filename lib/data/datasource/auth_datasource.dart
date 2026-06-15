import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRemoteDatasource {

  AuthRemoteDatasource(
    this.client,
  );

  final SupabaseClient client;


  Future<AuthResponse> signIn(
    String email,
    String password,
  ) {

    return client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }


  Future<AuthResponse> signUp(
    String email,
    String password,
  ) {

    return client.auth.signUp(
      email: email,
      password: password,
    );
  }


  Future<void> signOut() {

    return client.auth.signOut();
  }


  User? getCurrentUser() {

    return client.auth.currentUser;
  }


  Stream<AuthState> authState() {

    return client.auth.onAuthStateChange;
  }

}