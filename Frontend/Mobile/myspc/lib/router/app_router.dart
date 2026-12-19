import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../core/constants/app_constants.dart';
import '../injection.dart';
import '../presentation/auth/bloc/signup_bloc.dart';
import '../presentation/auth/bloc/login_bloc.dart';
import '../presentation/auth/pages/signup/signup_page.dart';
import '../presentation/auth/pages/login/login_page.dart';
import '../presentation/auth/pages/login/login_verify_page.dart';
import '../presentation/home/bloc/home_bloc.dart';
import '../presentation/home/pages/home_page.dart';
import '../presentation/friends/bloc/send_friend_request_bloc.dart';
import '../presentation/friends/pages/send_friend_request_page.dart';

final appRouter = GoRouter(
  initialLocation: AppConstants.signupRoute,
  routes: [
    GoRoute(
      path: AppConstants.signupRoute,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<SignupBloc>(),
        child: const SignupPage(),
      ),
    ),
    GoRoute(
      path: AppConstants.loginRoute,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<LoginBloc>(),
        child: const LoginPage(),
      ),
    ),
    GoRoute(
      path: AppConstants.loginVerifyRoute,
      builder: (context, state) => BlocProvider(
        create: (_) => getIt<LoginBloc>(),
        child: LoginVerifyPage(
          email: state.uri.queryParameters['email'] ?? '',
        ),
      ),
    ),
    GoRoute(
      path: AppConstants.homeRoute,
      builder: (context, state) => BlocProvider(
        create: (_) => HomeBloc(),
        child: const HomePage(),
      ),
    ),
    GoRoute(
      path: AppConstants.sendFriendRequestRoute,
      builder: (context, state) => BlocProvider(
        create: (_) => SendFriendRequestBloc(),
        child: const SendFriendRequestPage(),
      ),
    ),
  ],
);
