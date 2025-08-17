import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:joy_bor/features/home/data/repository/home_repository_impl.dart';
import 'package:joy_bor/features/home/presentation/cubits/categories_cubit/categories_cubit.dart';
import 'core/services/bloc_observer.dart';
import 'firebase_options.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:joy_bor/core/constants/app_colors.dart';
import 'package:joy_bor/core/di/di.dart';
import 'package:joy_bor/core/services/local_storage.dart';
import 'package:joy_bor/features/splash/presentation/cubit/splash_cubit.dart';

import 'core/router/app_routes.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final firebaseApp = await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FirebaseFirestore firestore = FirebaseFirestore.instanceFor(app: firebaseApp);
  configureDependencies();
  await StorageRepository.init();
  Bloc.observer = AppBlocObserver();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(414, 896),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => getIt<SplashCubit>()..init()),
            BlocProvider(create: (context) => getIt<CategoriesCubit>()),
          ],
          child: MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: 'Flutter Demo',
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              scaffoldBackgroundColor: AppColors.cx000206,
              fontFamily: GoogleFonts.sora().fontFamily,
            ),
            routerConfig: AppRoutes.router,
          ),
        );
      },
    );
  }
}
