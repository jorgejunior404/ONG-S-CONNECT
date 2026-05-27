// lib/shared/services/supabase_service.dart
// Serviço central de acesso ao Supabase (Auth + Database + Storage)

import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/constants/app_constants.dart';
import '../models/animal_model.dart';
import '../models/user_profile_model.dart';

class SupabaseService {
  SupabaseService._();
  static final SupabaseService instance = SupabaseService._();

  // Acesso rápido ao client
  SupabaseClient get client => Supabase.instance.client;

  // ── Inicialização ─────────────────────────────────────────────────────────
  static Future<void> initialize() async {
    await Supabase.initialize(
      url:    AppConstants.supabaseUrl,
      anonKey: AppConstants.supabaseAnonKey,
    );
  }

  // =========================================================================
  // AUTH
  // =========================================================================

  User? get currentUser => client.auth.currentUser;
  bool  get isLoggedIn  => currentUser != null;

  Stream<AuthState> get authStream => client.auth.onAuthStateChange;

  /// Login com email e senha
  Future<AuthResponse> signInWithEmail({
    required String email,
    required String password,
  }) async {
    return client.auth.signInWithPassword(email: email, password: password);
  }

  /// Cadastro com email, senha e nome
  Future<AuthResponse> signUpWithEmail({
    required String email,
    required String password,
    required String fullName,
  }) async {
    final response = await client.auth.signUp(
      email:    email,
      password: password,
      data: {'full_name': fullName},
    );
    // Cria o perfil do usuário após o cadastro
    if (response.user != null) {
      await _createUserProfile(response.user!, fullName);
    }
    return response;
  }

  /// Logout
  Future<void> signOut() => client.auth.signOut();

  /// Recuperação de senha
  Future<void> resetPassword(String email) =>
      client.auth.resetPasswordForEmail(email);

  // ── Criação automática de perfil ──────────────────────────────────────────
  Future<void> _createUserProfile(User user, String fullName) async {
    await client.from(AppConstants.tableProfiles).upsert({
      'id':         user.id,
      'full_name':  fullName,
      'role':       'donor',
      'created_at': DateTime.now().toIso8601String(),
    });
  }

  // =========================================================================
  // PERFIL DO USUÁRIO
  // =========================================================================

  /// Busca o perfil do usuário logado
  Future<UserProfileModel?> getUserProfile() async {
    if (!isLoggedIn) return null;
    final data = await client
        .from(AppConstants.tableProfiles)
        .select()
        .eq('id', currentUser!.id)
        .maybeSingle();
    return data != null ? UserProfileModel.fromJson(data) : null;
  }

  /// Atualiza dados do perfil
  Future<void> updateProfile(UserProfileModel profile) async {
    await client
        .from(AppConstants.tableProfiles)
        .update(profile.toJson())
        .eq('id', profile.id);
  }

  // =========================================================================
  // ANIMAIS
  // =========================================================================

  /// Lista animais com paginação e filtros opcionais
  Future<List<AnimalModel>> getAnimals({
    int page         = 0,
    String? species,            // null = todos
    String? status,             // null = todos
    String? searchQuery,
  }) async {
    var query = client
        .from(AppConstants.tableAnimals)
        .select('*, ngos(name)')
        .order('created_at', ascending: false)
        .range(
          page * AppConstants.pageSize,
          (page + 1) * AppConstants.pageSize - 1,
        );

    if (species != null && species != 'Todos') {
      query = query.ilike('species', species);
    }
    if (status != null) {
      query = query.eq('status', status);
    }
    if (searchQuery != null && searchQuery.isNotEmpty) {
      query = query.ilike('name', '%$searchQuery%');
    }

    final List<dynamic> data = await query;
    return data.map((e) => AnimalModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  /// Busca um animal pelo ID
  Future<AnimalModel?> getAnimalById(String id) async {
    final data = await client
        .from(AppConstants.tableAnimals)
        .select()
        .eq('id', id)
        .maybeSingle();
    return data != null ? AnimalModel.fromJson(data) : null;
  }

  // =========================================================================
  // URL PÚBLICA DE IMAGEM (Storage)
  // =========================================================================

  /// Gera URL pública para imagem de animal
  String getAnimalImageUrl(String path) =>
      client.storage.from(AppConstants.bucketAnimals).getPublicUrl(path);

  /// Gera URL pública para avatar
  String getAvatarUrl(String path) =>
      client.storage.from(AppConstants.bucketAvatars).getPublicUrl(path);
}
