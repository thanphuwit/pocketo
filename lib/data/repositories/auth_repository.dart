import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepository {

  final SupabaseClient client;

  AuthRepository(this.client);

  Future<void> signIn(
    String email,
    String password,
  ) async {

    await client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signUp(
    String email,
    String password,
  ) async {

    await client.auth.signUp(
      email: email,
      password: password,
    );
  }

  Future<void> signOut() async {

    await client.auth.signOut();

  }

  User? get currentUser {

    return client.auth.currentUser;

  }

}