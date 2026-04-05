import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fruits_hub_dashboard/core/services/custom_bloc_observer.dart';
import 'package:fruits_hub_dashboard/core/services/get_it.dart';
import 'package:fruits_hub_dashboard/core/services/supabase_storage_services.dart';
import 'package:fruits_hub_dashboard/features/auth/presentation/views/signin_view.dart';
import 'package:fruits_hub_dashboard/features/home/presentation/views/home_view.dart';
import 'package:fruits_hub_dashboard/firebase_options.dart';
import 'package:google_fonts/google_fonts.dart';
import 'core/helper_functions/on_generate_route.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/services/firebase_services.dart';
import 'core/services/shared_preference_singleton.dart';
import 'core/utils/app_colors.dart';

bool isUserLoggedIn = false;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  Pref.init();
  setupGetIt();
  await SupabaseStorageServices.initSupabase();
  await SupabaseStorageServices.createBucket('fruits_images');
  Bloc.observer = CustomBlocObserver();
  isUserLoggedIn = await FirebaseServices.isLoggedIn();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primaryColor,
          ),
          textTheme: GoogleFonts.cairoTextTheme(
            Theme.of(context).textTheme,
          )),
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [
        const Locale('ar'),
      ],
      locale: Locale('ar'),
      initialRoute: isUserLoggedIn ? HomeView.routeName : LoginView.routeName,
      onGenerateRoute: onGenerateRoute,
    );
  }
}
