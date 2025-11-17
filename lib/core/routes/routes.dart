import 'package:bookia/features/auth/presentations/cubit/auth_cubit.dart';
import 'package:bookia/features/auth/presentations/screens/forget_password_screen.dart';
import 'package:bookia/features/auth/presentations/screens/login_screen.dart';
import 'package:bookia/features/auth/presentations/screens/o_t_p_screen.dart';
import 'package:bookia/features/auth/presentations/screens/register_screen.dart';
import 'package:bookia/features/auth/presentations/screens/welcome_screen.dart';
import 'package:bookia/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:bookia/features/home/data/models/response/all_products_response/product.dart';
import 'package:bookia/features/home/presentation/cubit/home_cubit.dart';
import 'package:bookia/features/home/presentation/screens/layout_screen.dart';
import 'package:bookia/features/home/presentation/screens/details_screen.dart';
import 'package:bookia/features/cart/presentation/screens/place_order_screen.dart';
import 'package:bookia/features/splash/splash_screen.dart';
import 'package:bookia/features/wish_list/presentation/screens/wishlist_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRoutes {
  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String register = '/register';
  static const String layout = '/layout';
  static const String forgetPassword = '/forgetPassword';
  static const String otp = '/otp';
  static const String details = '/details';
  static const String wishList = '/wishList';
  static const String placeOrder = '/placeOrder';

  static final routes = GoRouter(
    routes: [
      GoRoute(path: splash, builder: (context, state) => SplashScreen()),
      GoRoute(path: welcome, builder: (context, state) => WelcomeScreen()),
      GoRoute(path: wishList, builder: (context, state) => WishListScreen()),
      GoRoute(
        path: placeOrder,
        builder: (context, state) => BlocProvider(
          create: (context) => CartCubit(),
          child: PlaceOrderScreen(total: state.extra as String),
        ),
      ),
      GoRoute(
        path: forgetPassword,
        builder: (context, state) => ForgetPasswordScreen(),
      ),
      GoRoute(
        path: login,
        builder: (context, state) => BlocProvider(
          create: (context) => AuthCubit(),
          child: LoginScreen(),
        ),
      ),
      GoRoute(
        path: register,
        builder: (context, state) => BlocProvider(
          create: (context) => AuthCubit(),
          child: RegisterScreen(),
        ),
      ),
      GoRoute(path: layout, builder: (context, state) => LayoutScreen()),
      GoRoute(path: otp, builder: (context, state) => OTPScreen()),
      GoRoute(
        path: details,
        builder: (context, state) => BlocProvider(
          create: (context) => HomeCubit(),
          child: DetailsScreen(allProduct: state.extra as AllProduct),
        ),
      ),
    ],
  );
}
