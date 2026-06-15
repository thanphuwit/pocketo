import 'package:pocketo/domain/entities/categories.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


class CategoriesRepository {
  CategoriesRepository(this.client);

  final SupabaseClient client;

  Future<List<Categories>> getCategories() async {
    final response = await client.from('categories').select();

    return response.map((json) => Categories.fromJson(json)).toList();
  }
}
