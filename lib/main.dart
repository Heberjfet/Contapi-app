import 'package:flutter/material.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/constants/app_theme.dart';
import 'data/services/database_service.dart';
import 'presentation/viewmodels/app_viewmodel.dart';
import 'presentation/screens/main_shell.dart';
import 'presentation/screens/onboarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es_ES');
  final prefs = await SharedPreferences.getInstance();
  final showOnboarding = prefs.getBool('onboarding_completed') ?? true;
  runApp(ContapiApp(showOnboarding: showOnboarding));
}

class ContapiApp extends StatelessWidget {
  final bool showOnboarding;

  const ContapiApp({super.key, required this.showOnboarding});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AppViewModel(DatabaseService())..initialize(),
      child: MaterialApp(
        title: 'CONTAPI',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: AppStartup(showOnboarding: showOnboarding),
      ),
    );
  }
}

class AppStartup extends StatelessWidget {
  final bool showOnboarding;

  const AppStartup({super.key, required this.showOnboarding});

  @override
  Widget build(BuildContext context) {
    if (showOnboarding) {
      return OnboardingScreen(
        onComplete: () async {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setBool('onboarding_completed', false);
          if (context.mounted) {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_) => const MainShell()),
            );
          }
        },
      );
    }
    return const MainShell();
  }
}
