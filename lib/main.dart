import 'package:flutter/material.dart';
import 'package:pocketo/pages/login.dart';
import 'package:pocketo/providers/auth_provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'pages/pages.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://drvwupimbierorvbjycp.supabase.co',
    anonKey: 'sb_publishable_sVaDiS6Ce16tx_ByXuGbjA_Ec8foGbC',
  );
  runApp(const ProviderScope(child: PocketoApp()));
}

class PocketoApp extends ConsumerStatefulWidget {
  const PocketoApp({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _PocketoAppState();
}

class _PocketoAppState extends ConsumerState<PocketoApp> {
  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: authState.when(
        data: (user) {
          if (user != null) {
            return const HomePage();
          } else {
            return const LoginPage();
          }
        },
        loading: () {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        },

        error: (error, stack) {
          debugPrint(error.toString());
        },
      ),
    );
  }
}
