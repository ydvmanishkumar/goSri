import 'package:flutter/material.dart';
import 'package:gosri/splashScreen/splash_screen.dart';
import 'package:gosri/auth/sign_in_screen.dart';
import 'package:gosri/mainSCreen/main_screen.dart';
import 'package:gosri/auth/sign_up_screen.dart';
import 'package:gosri/auth/otp_verification_screen.dart';
import 'package:gosri/auth/user_identity_form_screen.dart';
import 'package:gosri/documentUpload/upload_documents_screen.dart';
import 'package:gosri/documentUpload/upload_driving_license_screen.dart';
import 'package:gosri/documentUpload/upload_vehicle_rc_screen.dart';
import 'package:gosri/documentUpload/upload_insurance_screen.dart';
import 'package:gosri/documentUpload/upload_aadhar_screen.dart';
import 'package:gosri/documentStatus/approval_pending_screen.dart';
import 'package:gosri/documentStatus/approval_success_screen.dart';
import 'package:gosri/documentStatus/reupload_documents_screen.dart';
import 'package:gosri/homeScreen/passenger/passenger_home_screen.dart';
import 'package:gosri/homeScreen/driver_home_screen.dart';
import 'package:gosri/homeScreen/choose_role_screen.dart';
import 'package:gosri/driverRideHandling/successful_ride_screen.dart';
import 'package:gosri/driverRideHandling/start_ride_screen.dart';
import 'package:gosri/driverRideHandling/in_ride_screen.dart';
import 'package:gosri/driverRideHandling/pickup_screen.dart';
import 'package:gosri/driverRideHandling/ride_request_screen.dart';
import 'package:gosri/driverRideHandling/ride_otp_verification_screen.dart';
import 'package:gosri/paymentEarnings/bank_details_screen.dart';
import 'package:gosri/paymentEarnings/earnings_screen.dart';
import 'package:gosri/paymentEarnings/redeem_screen.dart';
import 'package:gosri/rideHistory/ride_history_screen.dart';
import 'package:gosri/rideHistory/ride_details_screen.dart';
import 'package:gosri/profile/driver_profile_screen.dart';
import 'package:gosri/profile/update_vehicle_info_screen.dart';
import 'package:gosri/settings/change_password_screen.dart';
import 'package:gosri/settings/language_preferences_screen.dart';
import 'support/contact_support_screen.dart';
import 'support/faq_screen.dart';
import 'support/policies_screen.dart';
import 'package:gosri/homeScreen/passenger/search_screen.dart';
import 'package:gosri/homeScreen/passenger/search_address_screen.dart';
import 'package:gosri/homeScreen/passenger/confirm_address_screen.dart';
import 'homeScreen/passenger/favourites_screen.dart';
import 'homeScreen/passenger/ride_history_screens.dart';
import 'homeScreen/passenger/profile_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MyApp(
      child: MaterialApp(
        title: 'Go Sri App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.yellow),
        ),
        home: const MySplashScreen(),
        debugShowCheckedModeBanner: false,
        routes: {
          '/mainScreen': (context) => const MainScreen(),
          '/signin': (context) => const SignInScreen(),
          '/signup': (context) => const SignUpScreen(),
          '/otp': (context) => const OTPVerificationScreen(),
          '/identity': (context) => const UserIdentityFormScreen(),
          '/upload_documents': (context) => const UploadDocumentsScreen(),
          '/uploadLicense': (context) => const UploadDrivingLicenseScreen(),
          '/uploadRC': (context) => const UploadVehicleRCScreen(),
          '/uploadInsurance': (context) => const UploadInsuranceScreen(),
          '/uploadAadhar': (context) => const UploadAadharScreen(),
          '/approval_pending': (context) => const ApprovalPendingScreen(),
          '/approval_success': (context) => const ApprovalSuccessScreen(),
          '/reupload_documents': (context) => const ReuploadDocumentsScreen(),
          '/home': (context) => const PassengerHomeScreen(),
          '/driver_home': (context) => const DriverHomeScreen(),
          '/choose_role': (context) => const ChooseRoleScreen(),
          '/ride_request': (context) => const RideRequestScreen(),
          '/pickup': (context) => const PickupScreen(),
          '/ride_otp_verification':
              (context) => const RideOtpVerificationScreen(),
          '/start_ride': (context) => const StartRideScreen(),
          '/in_ride': (context) => const InRideScreen(),
          '/successful_ride': (context) => const SuccessfulRideScreen(),
          '/earnings': (context) => const EarningsScreen(),
          '/redeem': (context) => const RedeemScreen(),
          '/bank_details': (context) => const BankDetailsScreen(),
          '/ride_history': (context) => const RideHistoryScreen(),
          '/ride_details': (context) => const RideDetailsScreen(),
          '/edit_Profile': (context) => const DriverProfileScreen(),
          '/update_vehicle': (context) => const UpdateVehicleInfoScreen(),
          '/change_password': (context) => const ChangePasswordScreen(),
          '/language_preferences':
              (context) => const LanguagePreferencesScreen(),
          '/contact-support': (context) => const ContactSupportScreen(),
          '/faq': (context) => const FAQScreen(),
          '/policies': (context) => const PoliciesScreen(),
          '/search': (context) => const SearchScreen(),
          '/searchAddress': (context) => const SearchAddressScreen(),
          '/confirmAddress': (context) => const ConfirmAddressScreen(),
          '/favorites': (context) => const FavoritesScreen(),
          '/history': (context) => const RideHistoryScreens(),
          '/profile': (context) => const ProfileScreen(),
        },
      ),
    ),
  );
}

class MyApp extends StatefulWidget {
  final Widget? child;
  MyApp({this.child});

  static void restartApp(BuildContext context) {
    context.findAncestorStateOfType<_MyAppState>()!.restartApp();
  }

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Key key = UniqueKey();
  void restartApp() {
    setState(() {
      key = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    return KeyedSubtree(key: key, child: widget.child!);
  }
}
