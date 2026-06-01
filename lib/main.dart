import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipty/core/config/env_config.dart';
import 'package:receipty/core/router/app_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{

  WidgetsFlutterBinding.ensureInitialized();

await dotenv.load(
  fileName: ".env",
);


await Supabase.initialize(

  url:
      EnvConfig.supabaseUrl,

  anonKey:
      EnvConfig.supabaseAnonKey,
);

  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Receipty',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Manrope',
      ),
            routerConfig: AppRouter.router,
    );
  }
}