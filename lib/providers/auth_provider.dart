import 'package:pocketo/services/auth_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_provider.g.dart';

@riverpod
AuthService authService(ref) {
  return AuthService();
}

@riverpod
Stream<User?> auth(ref) {
  final authService = ref.watch(authServiceProvider);

  return authService.authStateChanges();
}
