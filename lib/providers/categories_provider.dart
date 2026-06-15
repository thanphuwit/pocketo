import 'package:pocketo/data/repositories/categories_repository.dart';
import 'package:pocketo/domain/entities/categories.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'categories_provider.g.dart';

@riverpod
CategoriesRepository categoriesRepository(ref) {
  return CategoriesRepository(Supabase.instance.client);
}

@riverpod
Future<List<Categories>> categories(Ref ref) async {
  return ref.watch(categoriesRepositoryProvider).getCategories();
}

@riverpod
Future<Map<String, Categories>> categoryMap(Ref ref) async {
  final categories = await ref.watch(categoriesProvider.future);

  return {for (final c in categories) c.id.toString(): c};
}

