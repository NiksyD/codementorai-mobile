import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;
import '../domain/user_model.dart';
import 'auth_repository.dart';

class SupabaseAuthRepository implements AuthRepository {
  const SupabaseAuthRepository({this.client});

  final supabase.SupabaseClient? client;

  supabase.SupabaseClient get _supabase =>
      client ?? supabase.Supabase.instance.client;

  @override
  Future<User?> getCurrentUser() async {
    final supabase.User? user = _supabase.auth.currentUser;
    if (user == null) return null;
    return User(
      id: user.id,
      email: user.email ?? '',
      name: user.userMetadata?['full_name'] as String?,
    );
  }

  @override
  Future<User> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    final supabase.AuthResponse response = await _supabase.auth
        .signInWithPassword(email: email, password: password);

    final supabase.User? user = response.user;
    if (user == null) {
      throw Exception('Sign in failed: No user returned');
    }

    return User(
      id: user.id,
      email: user.email ?? '',
      name: user.userMetadata?['full_name'] as String?,
    );
  }

  @override
  Future<User> signUpWithEmailAndPassword({
    required String email,
    required String password,
    String? fullName,
    String? firstName,
    String? middleInitial,
    String? lastName,
    String? suffix,
  }) async {
    final supabase.AuthResponse response = await _supabase.auth.signUp(
      email: email,
      password: password,
      data: <String, dynamic>{
        'full_name': ?fullName,
        'first_name': ?firstName,
        'middle_initial': ?middleInitial,
        'last_name': ?lastName,
        'suffix': ?suffix,
      },
    );

    final supabase.User? user = response.user;
    if (user == null) {
      throw Exception('Registration failed: No user returned');
    }

    return User(
      id: user.id,
      email: user.email ?? '',
      name: user.userMetadata?['full_name'] as String?,
    );
  }

  @override
  Future<void> signInWithGoogle() async {
    await _supabase.auth.signInWithOAuth(
      supabase.OAuthProvider.google,
      redirectTo: kIsWeb ? null : 'codementorai://login-callback',
      authScreenLaunchMode: supabase.LaunchMode.externalApplication,
    );
  }

  @override
  Future<void> signInWithGithub() async {
    await _supabase.auth.signInWithOAuth(
      supabase.OAuthProvider.github,
      redirectTo: kIsWeb ? null : 'codementorai://login-callback',
      authScreenLaunchMode: supabase.LaunchMode.externalApplication,
    );
  }

  @override
  Future<void> resetPasswordForEmail({required String email}) async {
    await _supabase.auth.resetPasswordForEmail(
      email,
      redirectTo: kIsWeb ? null : 'codementorai://login-callback',
    );
  }

  @override
  Future<void> updatePassword({required String newPassword}) async {
    await _supabase.auth.updateUser(
      supabase.UserAttributes(password: newPassword),
    );
  }

  @override
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }
}
