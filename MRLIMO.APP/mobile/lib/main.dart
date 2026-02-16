import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/services/supabase_service.dart';
import 'core/theme/URBONT_colors.dart';
import 'navigation/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Supabase
  await SupabaseService.initialize();
  
  runApp(
    const ProviderScope(
      child: URBONTApp(),
    ),
  );
}

class URBONTApp extends ConsumerWidget {
  const URBONTApp({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    
    return MaterialApp.router(
      title: 'Mr&Ms Limo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: URBONTColors.primary,
        scaffoldBackgroundColor: URBONTColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: URBONTColors.primary,
          primary: URBONTColors.primary,
          secondary: URBONTColors.accent,
        ),
        useMaterial3: true,
      ),
      routerConfig: router,
    );
  }
}

