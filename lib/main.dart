import 'package:app_supermercado/config/injection/injection.dart';
import 'package:app_supermercado/config/routes/app_router.dart';
import 'package:app_supermercado/core/theme/app_theme.dart';
import 'package:app_supermercado/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:app_supermercado/features/cart/presentation/bloc/cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<CartCubit>.value(value: sl<CartCubit>()),
        BlocProvider<AuthCubit>.value(value: sl<AuthCubit>()),
      ],
      child: MaterialApp.router(
        title: 'My Supermarket',
        theme: AppTheme.light,
        routerConfig: createAppRouter(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
