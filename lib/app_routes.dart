import 'package:get/get.dart';
import 'package:zartek/views/checkout_view.dart';
import 'package:zartek/views/home_view.dart';
import 'package:zartek/views/login_view.dart';
import 'package:zartek/views/otp_view.dart';
import 'package:zartek/views/phone_login_view.dart';
import 'package:zartek/views/splash_view.dart';

class AppRoutes {
  static const splash = '/';
static const login = '/login';
static const home = '/home';
static const checkout = '/checkout';
static const phone = '/phone';
static const otp = '/otp';


static final pages = [
GetPage(name: splash, page: () => SplashView()),
GetPage(name: login, page: () => LoginView()),
GetPage(name: home, page: () => HomeView()),
GetPage(name: checkout, page: () => CheckoutView()),
GetPage(name: phone, page: () => PhoneLoginView()),
GetPage(name: otp, page: () => OtpView()),
];
}