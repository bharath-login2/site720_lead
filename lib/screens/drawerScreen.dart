// // ignore_for_file: must_be_immutable, library_private_types_in_public_api

// import 'dart:async';
// import 'dart:io';
// import 'package:app_settings/app_settings.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_background_service/flutter_background_service.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:login2/hive/call_logs/call_logs_hive_functions.dart';
// import 'package:login2/main.dart';
// import 'package:login2/screens/leadManagement/webview.dart';
// import 'package:login2/service/backgroundService.dart';
// import 'package:lottie/lottie.dart';
// import 'package:package_info_plus/package_info_plus.dart';
// import 'package:workmanager/workmanager.dart';
// import '../../core/common.dart';
// import '../../models/commonsettingsModel.dart';
// import '../../screens/authentication/login.dart';
// import '../../screens/changePassword.dart';
// import '../../screens/homePage.dart';
// import '../../service/service.dart';
// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';

// import '../models/updateModel.dart';

// class DraweScreen extends StatefulWidget {
//   String token;

//   DraweScreen(this.token, {super.key});

//   @override
//   _DraweScreenState createState() => _DraweScreenState();
// }

// class _DraweScreenState extends State<DraweScreen> {
//   bool? result = true;
//   bool? result1 = true;
//   CommonSettingsModel? commmon;
//   String name = '';
//   String role = '';
//   String roleId = '';
//   bool isVisible = true;
//   final List<Color> _textColors = [
//     Colors.red,
//     Colors.green,
//     Colors.blue,
//     Colors.orange,
//     Colors.purple,
//   ];

//   // List supportNames = ["Pradeesh", "Swetha", "Abina", "Unnimaya", "Login2"];
//   // List supportPhone = [
//   //   "8086935814",
//   //   "9746981138",
//   //   "9567616533",
//   //   "9567256533",
//   //   "9061125533"
//   // ];
//   List supportNames = ["Swetha", "Sneha", "Unnimaya", "Login2"];
//   List supportPhone = ["9746981138", "9567616533", "9567256533", "9061125533"];
//   int _currentColorIndex = 0;
//   PackageInfo _packageInfo = PackageInfo(
//     appName: 'Unknown',
//     packageName: 'Unknown',
//     version: 'Unknown',
//     buildNumber: 'Unknown',
//     buildSignature: 'Unknown',
//   );
//   UpdateModel? updatedata;
//   final MethodChannel _channel = const MethodChannel(
//     'onreBootInitFunctionChannel',
//   );

//   @override
//   void initState() {
//     super.initState();
//     getData();
//     Timer.periodic(const Duration(milliseconds: 500), (timer) {
//       _currentColorIndex = (_currentColorIndex + 1) % _textColors.length;
//     });
//   }

//   getData() async {
//     name = await Common.getSharedPref("name");
//     role = await Common.getSharedPref("role");
//     roleId = await Common.getSharedPref("roleId");

//     setState(() {
//       result = result1;
//     });
//     final info = await PackageInfo.fromPlatform();
//     setState(() {
//       _packageInfo = info;
//     });
//     commmon = await HttpService.commonSettings();
//     if (commmon != null) {
//       updatedata = await HttpService.forceUpdate();
//       setState(() {});
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 60),
//       child: ClipRRect(
//         borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(50)),
//         child: SizedBox(
//           width: 250,
//           child: Drawer(
//             child: commmon != null
//                 ? Column(
//                     children: <Widget>[
//                       Container(
//                         decoration: const BoxDecoration(
//                           gradient: LinearGradient(
//                             begin: Alignment.topCenter,
//                             end: Alignment.bottomCenter,
//                             colors: [
//                               // Colors.purple,
//                               Color(0xFF406dbe),
//                               Colors.white,
//                               Color(0xFF406dbe),
//                             ],
//                           ),
//                         ),
//                         child: DrawerHeader(
//                           child: Center(
//                             child: Image.asset(
//                               'assets/main/logo.png',
//                               height: 130,
//                               fit: BoxFit.contain,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Expanded(
//                         child: Column(
//                           children: [
//                             const SizedBox(height: 10),
//                             ListTile(
//                               leading: SizedBox(
//                                 width: 25,
//                                 child: Center(
//                                   child: Image.asset(
//                                     'assets/icons/home.png',
//                                     height: 100,
//                                     fit: BoxFit.contain,
//                                   ),
//                                 ),
//                               ),
//                               title: const Text('Home'),
//                               onTap: () => {
//                                 Navigator.of(context).push(
//                                   MaterialPageRoute(
//                                     builder: (context) =>
//                                         HomePage(widget.token),
//                                   ),
//                                 ),
//                               },
//                             ),
//                             // ListTile(
//                             //   leading: SizedBox(
//                             //       width: 25,
//                             //       child: Center(
//                             //         child: Image.asset('assets/main/user.png',
//                             //             height: 120, fit: BoxFit.contain),
//                             //       )),
//                             //   title: const Text('Profile'),
//                             //   onTap: () => {
//                             //
//                             //   },
//                             // ),
//                             if (roleId == "2")
//                               ListTile(
//                                 leading: SizedBox(
//                                   width: 25,
//                                   child: Center(
//                                     child: Image.asset(
//                                       'assets/main/padlock.png',
//                                       height: 100,
//                                       fit: BoxFit.contain,
//                                     ),
//                                   ),
//                                 ),
//                                 title: const Text('Change Password'),
//                                 onTap: () => {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (context) =>
//                                           UserChangePassword(widget.token),
//                                     ),
//                                   ),
//                                 },
//                               ),
//                             ListTile(
//                               leading: SizedBox(
//                                 width: 25,
//                                 child: Center(
//                                   child: Image.asset(
//                                     'assets/main/insurance.png',
//                                     height: 100,
//                                     fit: BoxFit.contain,
//                                   ),
//                                 ),
//                               ),
//                               title: const Text('Privacy T&C'),
//                               onTap: () async => {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                     builder: (context) => const WebViewPage(
//                                       'Privacy T&C',
//                                       'https://login2.co.in/privacypolicy.html',
//                                     ),
//                                   ),
//                                 ),
//                               },
//                             ),
//                             ListTile(
//                               leading: SizedBox(
//                                 width: 25,
//                                 child: Center(
//                                   child: Image.asset(
//                                     'assets/icons/notification.png',
//                                     height: 100,
//                                     fit: BoxFit.contain,
//                                   ),
//                                 ),
//                               ),
//                               title: const Text('Notification Settings'),
//                               onTap: () {
//                                 AppSettings.openAppSettings(
//                                   type: AppSettingsType.notification,
//                                 );
//                               },
//                             ),
//                             // ListTile(
//                             //   leading: SizedBox(
//                             //       width: 25,
//                             //       child: Center(
//                             //         child: Image.asset(
//                             //             'assets/icons/facebook.png',
//                             //             height: 100,
//                             //             fit: BoxFit.contain),
//                             //       )),
//                             //   title: const Text('Facebook Settings'),
//                             //   onTap: () {
//                             //     Navigator.push(
//                             //       context,
//                             //       MaterialPageRoute(
//                             //           builder: (context) =>
//                             //               FacebookSettings(widget.token)),
//                             //     );
//                             //   },
//                             // ),
//                             ListTile(
//                               leading: SizedBox(
//                                 width: 25,
//                                 child: Center(
//                                   child: Image.asset(
//                                     'assets/icons/logout.png',
//                                     height: 100,
//                                     fit: BoxFit.contain,
//                                   ),
//                                 ),
//                               ),
//                               title: const Text('Logout'),
//                               //  onTap: () => logout(context),
//                               onTap: () async {
//                                 try {
//                                   final result =
//                                       await HttpService.getWorkStatus();
//                                   if (result != null &&
//                                       result.data.isNotEmpty) {
//                                     showDialog(
//                                       context: context,
//                                       builder: (context) => AlertDialog(
//                                         title: const Text('Logout Blocked'),
//                                         content: const Text(
//                                           'Work is in progress. Please close all work before logging out.',
//                                         ),
//                                         actions: [
//                                           TextButton(
//                                             onPressed: () =>
//                                                 Navigator.of(context).pop(),
//                                             child: const Text('OK'),
//                                           ),
//                                         ],
//                                       ),
//                                     );
//                                   } else {
//                                     logout(context);
//                                   }
//                                 } catch (e) {
//                                   print('Error checking work status: $e');
//                                   ScaffoldMessenger.of(context).showSnackBar(
//                                     const SnackBar(
//                                       content: Text(
//                                         'Failed to check work status',
//                                       ),
//                                     ),
//                                   );
//                                 }
//                               },
//                             ),
//                           ],
//                         ),
//                       ),
//                       Align(
//                         alignment: FractionalOffset.bottomCenter,
//                         child: Column(
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(
//                                 left: 20,
//                                 right: 20,
//                               ),
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text(
//                                     "Version : ${_packageInfo.version}",
//                                     style: TextStyle(
//                                       fontSize: 16,
//                                       color: Colors
//                                           .blue
//                                           .shade900, // Text color when visible
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             const SizedBox(height: 10),
//                             Divider(
//                               color: Colors.grey.shade300,
//                               thickness: 1.0,
//                             ),
//                             Padding(
//                               padding: const EdgeInsets.only(
//                                 left: 25,
//                                 right: 25,
//                                 bottom: 30,
//                                 top: 10,
//                               ),
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: <Widget>[
//                                   InkWell(
//                                     onTap: () async {
//                                       final whatsappLink =
//                                           "https://wa.me/${commmon!.data!.customerCareWhatsapp}";
//                                       await launch(whatsappLink);
//                                     },
//                                     child: Image.asset(
//                                       'assets/icons/whatsapp.png',
//                                       fit: BoxFit.contain,
//                                       width: 25,
//                                     ),
//                                   ),
//                                   InkWell(
//                                     onTap: () async {
//                                       showDialog(
//                                         context: context,
//                                         builder: (context) {
//                                           return AlertDialog(
//                                             title: Text(
//                                               "Login2 Support",
//                                               style: TextStyle(
//                                                 fontWeight: FontWeight.bold,
//                                                 color: Colors.blue.shade900,
//                                               ),
//                                             ),
//                                             content: SizedBox(
//                                               height:
//                                                   MediaQuery.of(
//                                                     context,
//                                                   ).size.height *
//                                                   .45,
//                                               width:
//                                                   MediaQuery.of(
//                                                     context,
//                                                   ).size.width *
//                                                   .7,
//                                               child: ListView.builder(
//                                                 itemCount: supportNames.length,
//                                                 itemBuilder: (context, index) {
//                                                   return ListTile(
//                                                     onTap: () {
//                                                       Common.dialPad(
//                                                         supportPhone[index],
//                                                       );
//                                                     },
//                                                     title: Text(
//                                                       supportNames[index],
//                                                       style: const TextStyle(
//                                                         fontWeight:
//                                                             FontWeight.bold,
//                                                       ),
//                                                     ),
//                                                     subtitle: Text(
//                                                       supportPhone[index],
//                                                       style: const TextStyle(
//                                                         fontWeight:
//                                                             FontWeight.normal,
//                                                       ),
//                                                     ),
//                                                   );
//                                                 },
//                                               ),
//                                             ),
//                                             actions: [
//                                               TextButton(
//                                                 onPressed: () {
//                                                   Navigator.pop(context);
//                                                 },
//                                                 child: const Text(
//                                                   "close",
//                                                   style: TextStyle(
//                                                     color: Colors.black,
//                                                   ),
//                                                 ),
//                                               ),
//                                             ],
//                                           );
//                                         },
//                                       );
//                                     },
//                                     child: Image.asset(
//                                       'assets/icons/telephone.png',
//                                       fit: BoxFit.contain,
//                                       width: 25,
//                                     ),
//                                   ),
//                                   InkWell(
//                                     onTap: () async {
//                                       final whatsappLink = commmon!
//                                           .data!
//                                           .supportUrl
//                                           .toString();
//                                       await launch(whatsappLink);
//                                     },
//                                     child: Image.asset(
//                                       'assets/icons/web.png',
//                                       fit: BoxFit.contain,
//                                       width: 25,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   )
//                 : Center(
//                     child: Lottie.asset(
//                       'assets/main/loading.json',
//                       fit: BoxFit.fill,
//                     ),
//                   ),
//           ),
//         ),
//       ),
//     );
//   }

//   _launchURL(String url) async {
//     launchUrl(Uri.parse(url));
//   }
// }

// const MethodChannel _channel = MethodChannel('onreBootInitFunctionChannel');

// void logout(BuildContext context) {
//   showDialog(
//     context: context,
//     builder: (BuildContext ctx) {
//       return AlertDialog(
//         title: const Text('Please Confirm'),
//         content: const Text('Are you sure to Logout?'),
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pop();
//             },
//             child: const Text('No'),
//           ),
//           TextButton(
//             onPressed: () async {
//               Navigator.of(context).pop();
//               final isWorkStarted = await Common.getSharedPref(
//                 "is_work_started",
//               );
//               if (isWorkStarted == "true") {
//                 final now = DateTime.now();
//                 // final response = await HttpService.stopWork(now);
//                 // if (response != null && response.status == true) {
//                 //   await Common.saveSharedPref("is_work_started", "false");
//                 //   debugPrint("Work stopped on logout at $now");
//                 // } else {
//                 //   debugPrint("Failed to stop work during logout");
//                 try {
//                   final position = await Geolocator.getCurrentPosition(
//                     desiredAccuracy: LocationAccuracy.high,
//                   );

//                   final response = await HttpService.stopWork(
//                     now,
//                     latitude: position.latitude,
//                     longitude: position.longitude,
//                   );

//                   if (response != null && response.status == true) {
//                     await Common.saveSharedPref("is_work_started", "false");
//                     debugPrint("Work stopped on logout at $now");
//                   } else {
//                     debugPrint("Failed to stop work during logout");
//                   }
//                 } catch (e) {
//                   debugPrint("Error getting location or stopping work: $e");
//                 }
//                 // }
//               }

//               // Common.clearSharedPref();
//               await Common.clearSharedPref(
//                 excludeKeys: [
//                   'callTypes',
//                   'callLogsStartingTime',
//                   'callLogPermission',
//                 ],
//               );
//               HiveUtil.clearAllCallLogs();
//               final permission = await Common.getSharedPref(
//                 "callLogPermission",
//               );
//               debugPrint("callLogPermission after logout: $permission");
//               Navigator.of(context).pushAndRemoveUntil(
//                 MaterialPageRoute(builder: (context) => const Login()),
//                 (Route<dynamic> route) => false,
//               );
//               if (Platform.isAndroid) {
//                 _channel.setMethodCallHandler((call) async {
//                   if (call.method == 'setAsBackgroundService') {
//                     initService();
//                     FlutterBackgroundService().invoke('setAsBackground');
//                   }
//                 });
//                 Workmanager().initialize(
//                   callbackDispatcher,
//                   isInDebugMode: true,
//                 );
//               }
//             },
//             child: const Text('Yes'),
//           ),
//         ],
//       );
//     },
//   );
// }

///above code is old

// ignore_for_file: must_be_immutable, library_private_types_in_public_api

import 'dart:async';
import 'dart:io';
import 'package:app_settings/app_settings.dart';
import 'package:flutter/services.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:geolocator/geolocator.dart';
import 'package:login2/core/theme/app_colors.dart';
import 'package:login2/hive/call_logs/call_logs_hive_functions.dart';
import 'package:login2/main.dart';
import 'package:login2/screens/leadManagement/webview.dart';
import 'package:login2/service/backgroundService.dart';
import 'package:lottie/lottie.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:workmanager/workmanager.dart';
import '../../core/common.dart';
import '../../models/commonsettingsModel.dart';
import '../../screens/authentication/login.dart';
import '../../screens/changePassword.dart';
import '../../screens/homePage.dart';
import '../../service/service.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/updateModel.dart';

class DraweScreen extends StatefulWidget {
  String token;

  DraweScreen(this.token, {super.key});

  @override
  _DraweScreenState createState() => _DraweScreenState();
}

class _DraweScreenState extends State<DraweScreen> {
  bool? result = true;
  bool? result1 = true;
  CommonSettingsModel? commmon;
  String name = '';
  String role = '';
  String roleId = '';
  bool isVisible = true;
  final List<Color> _textColors = [
    AppColors.error,
    AppColors.success,
    AppColors.primaryColor,
    AppColors.warning,
    AppColors.secondaryColor,
  ];

  // List supportNames = ["Pradeesh", "Swetha", "Abina", "Unnimaya", "Login2"];
  // List supportPhone = [
  //   "8086935814",
  //   "9746981138",
  //   "9567616533",
  //   "9567256533",
  //   "9061125533"
  // ];
  List supportNames = ["Swetha", "Sneha", "Unnimaya", "Login2"];
  List supportPhone = ["9746981138", "9567616533", "9567256533", "9061125533"];
  int _currentColorIndex = 0;
  PackageInfo _packageInfo = PackageInfo(
    appName: 'Unknown',
    packageName: 'Unknown',
    version: 'Unknown',
    buildNumber: 'Unknown',
    buildSignature: 'Unknown',
  );
  UpdateModel? updatedata;
  final MethodChannel _channel = const MethodChannel(
    'onreBootInitFunctionChannel',
  );

  @override
  void initState() {
    super.initState();
    getData();
    Timer.periodic(const Duration(milliseconds: 500), (timer) {
      _currentColorIndex = (_currentColorIndex + 1) % _textColors.length;
    });
  }

  getData() async {
    name = await Common.getSharedPref("name");
    role = await Common.getSharedPref("role");
    roleId = await Common.getSharedPref("roleId");

    setState(() {
      result = result1;
    });
    final info = await PackageInfo.fromPlatform();
    setState(() {
      _packageInfo = info;
    });
    commmon = await HttpService.commonSettings();
    if (commmon != null) {
      updatedata = await HttpService.forceUpdate();
      setState(() {});
    }
  }

  Widget _buildDrawerTile({
    required String assetPath,
    required String title,
    required VoidCallback onTap,
    bool isDestructive = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      child: InkWell(
        borderRadius: BorderRadius.circular(11),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: isDestructive
                ? AppColors.error.withValues(alpha: 0.06)
                : AppColors.screenBg,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: isDestructive
                      ? AppColors.error.withValues(alpha: 0.12)
                      : AppColors.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Image.asset(
                    assetPath,
                    width: 18,
                    height: 18,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: isDestructive
                        ? AppColors.error
                        : AppColors.onSurface,
                  ),
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: isDestructive
                    ? AppColors.error.withValues(alpha: 0.8)
                    : AppColors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 60),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(24)),
        child: SizedBox(
          width: 264,
          child: Drawer(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            child: commmon != null
                ? Column(
                    children: <Widget>[
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.only(
                          top: MediaQuery.of(context).padding.top + 14,
                          bottom: 16,
                          left: 14,
                          right: 14,
                        ),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              AppColors.primaryDark,
                              AppColors.primaryColor,
                              AppColors.primaryDark.withValues(alpha: 0.88),
                            ],
                          ),
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Image.asset(
                                'assets/main/logo.png',
                                height: 76,
                                fit: BoxFit.contain,
                              ),
                            ),
                            if (name.isNotEmpty || role.isNotEmpty) ...[
                              const SizedBox(height: 10),
                              Text(
                                name.isNotEmpty ? name : 'User',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              if (role.isNotEmpty) ...[
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.16),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    role,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ],
                        ),
                      ),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.only(top: 10, bottom: 8),
                          child: Column(
                            children: [
                              _buildDrawerTile(
                                assetPath: 'assets/icons/home.png',
                                title: 'Home',
                                onTap: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          HomePage(widget.token),
                                    ),
                                  );
                                },
                              ),
                              // ListTile(
                              //   leading: SizedBox(
                              //       width: 25,
                              //       child: Center(
                              //         child: Image.asset('assets/main/user.png',
                              //             height: 120, fit: BoxFit.contain),
                              //       )),
                              //   title: const Text('Profile'),
                              //   onTap: () => {
                              //
                              //   },
                              // ),
                              if (roleId == "2")
                                _buildDrawerTile(
                                  assetPath: 'assets/main/padlock.png',
                                  title: 'Change Password',
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            UserChangePassword(widget.token),
                                      ),
                                    );
                                  },
                                ),
                              _buildDrawerTile(
                                assetPath: 'assets/main/insurance.png',
                                title: 'Privacy T&C',
                                onTap: () async {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const WebViewPage(
                                        'Privacy T&C',
                                        'https://login2.co.in/privacypolicy.html',
                                      ),
                                    ),
                                  );
                                },
                              ),
                              _buildDrawerTile(
                                assetPath: 'assets/icons/notification.png',
                                title: 'Notification Settings',
                                onTap: () {
                                  AppSettings.openAppSettings(
                                    type: AppSettingsType.notification,
                                  );
                                },
                              ),
                              // ListTile(
                              //   leading: SizedBox(
                              //       width: 25,
                              //       child: Center(
                              //         child: Image.asset(
                              //             'assets/icons/facebook.png',
                              //             height: 100,
                              //             fit: BoxFit.contain),
                              //       )),
                              //   title: const Text('Facebook Settings'),
                              //   onTap: () {
                              //     Navigator.push(
                              //       context,
                              //       MaterialPageRoute(
                              //           builder: (context) =>
                              //               FacebookSettings(widget.token)),
                              //     );
                              //   },
                              // ),
                              _buildDrawerTile(
                                assetPath: 'assets/icons/logout.png',
                                title: 'Logout',
                                isDestructive: true,
                                //  onTap: () => logout(context),
                                onTap: () async {
                                  try {
                                    final result =
                                        await HttpService.getWorkStatus();
                                    if (result != null &&
                                        result.data.isNotEmpty) {
                                      showDialog(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                          ),
                                          title: const Text(
                                            'Logout Blocked',
                                            style: TextStyle(
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          content: const Text(
                                            'Work is in progress. Please close all work before logging out.',
                                          ),
                                          actions: [
                                            ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    AppColors.buttonPrimaryBg,
                                                foregroundColor:
                                                    AppColors.buttonPrimaryFg,
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                              ),
                                              onPressed: () =>
                                                  Navigator.of(context).pop(),
                                              child: const Text('OK'),
                                            ),
                                          ],
                                        ),
                                      );
                                    } else {
                                      logout(context);
                                    }
                                  } catch (e) {
                                    print('Error checking work status: $e');
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'Failed to check work status',
                                        ),
                                      ),
                                    );
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                      Align(
                        alignment: FractionalOffset.bottomCenter,
                        child: Container(
                          color: Colors.white,
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                ),
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 7,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryContainer
                                        .withValues(alpha: 0.6),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    "Version : ${_packageInfo.version}",
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primaryDark,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Divider(
                                height: 1,
                                color: AppColors.outlineVariant,
                                thickness: 1.0,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 20,
                                  right: 20,
                                  bottom: 24,
                                  top: 10,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: <Widget>[
                                    InkWell(
                                      borderRadius: BorderRadius.circular(10),
                                      onTap: () async {
                                        final whatsappLink =
                                            "https://wa.me/${commmon!.data!.customerCareWhatsapp}";
                                        await launch(whatsappLink);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: AppColors.screenBg,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        child: Image.asset(
                                          'assets/icons/whatsapp.png',
                                          fit: BoxFit.contain,
                                          width: 22,
                                          height: 22,
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      borderRadius: BorderRadius.circular(10),
                                      onTap: () async {
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return AlertDialog(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                              ),
                                              title: const Text(
                                                "Login2 Support",
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w700,
                                                  color: AppColors.primaryDark,
                                                ),
                                              ),
                                              content: SizedBox(
                                                height:
                                                    MediaQuery.of(
                                                      context,
                                                    ).size.height *
                                                    .45,
                                                width:
                                                    MediaQuery.of(
                                                      context,
                                                    ).size.width *
                                                    .7,
                                                child: ListView.separated(
                                                  itemCount:
                                                      supportNames.length,
                                                  separatorBuilder: (_, __) =>
                                                      const Divider(
                                                        height: 1,
                                                        color: AppColors
                                                            .outlineVariant,
                                                      ),
                                                  itemBuilder: (context, index) {
                                                    return ListTile(
                                                      onTap: () {
                                                        Common.dialPad(
                                                          supportPhone[index],
                                                        );
                                                      },
                                                      leading: Container(
                                                        width: 34,
                                                        height: 34,
                                                        decoration: BoxDecoration(
                                                          color: AppColors
                                                              .primaryContainer,
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                8,
                                                              ),
                                                        ),
                                                        child: const Icon(
                                                          Icons.call,
                                                          size: 17,
                                                          color: AppColors
                                                              .primaryColor,
                                                        ),
                                                      ),
                                                      title: Text(
                                                        supportNames[index],
                                                        style: const TextStyle(
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          color: AppColors
                                                              .onSurface,
                                                        ),
                                                      ),
                                                      subtitle: Text(
                                                        supportPhone[index],
                                                        style: const TextStyle(
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          color: AppColors
                                                              .onSurfaceVariant,
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                              actions: [
                                                ElevatedButton(
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor: AppColors
                                                        .buttonPrimaryBg,
                                                    foregroundColor: AppColors
                                                        .buttonPrimaryFg,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                    ),
                                                  ),
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                  },
                                                  child: const Text("close"),
                                                ),
                                              ],
                                            );
                                          },
                                        );
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: AppColors.screenBg,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        child: Image.asset(
                                          'assets/icons/telephone.png',
                                          fit: BoxFit.contain,
                                          width: 22,
                                          height: 22,
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      borderRadius: BorderRadius.circular(10),
                                      onTap: () async {
                                        final whatsappLink = commmon!
                                            .data!
                                            .supportUrl
                                            .toString();
                                        await launch(whatsappLink);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          color: AppColors.screenBg,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        child: Image.asset(
                                          'assets/icons/web.png',
                                          fit: BoxFit.contain,
                                          width: 22,
                                          height: 22,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                : Center(
                    child: Lottie.asset(
                      'assets/main/loading.json',
                      fit: BoxFit.fill,
                    ),
                  ),
          ),
        ),
      ),
    );
  }

  _launchURL(String url) async {
    launchUrl(Uri.parse(url));
  }
}

const MethodChannel _channel = MethodChannel('onreBootInitFunctionChannel');

void logout(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext ctx) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Please Confirm',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        content: const Text('Are you sure to Logout?'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            child: const Text(
              'No',
              style: TextStyle(color: AppColors.onSurfaceVariant),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () async {
              Navigator.of(context).pop();
              final isWorkStarted = await Common.getSharedPref(
                "is_work_started",
              );
              if (isWorkStarted == "true") {
                final now = DateTime.now();
                // final response = await HttpService.stopWork(now);
                // if (response != null && response.status == true) {
                //   await Common.saveSharedPref("is_work_started", "false");
                //   debugPrint("Work stopped on logout at $now");
                // } else {
                //   debugPrint("Failed to stop work during logout");
                try {
                  final position = await Geolocator.getCurrentPosition(
                    desiredAccuracy: LocationAccuracy.high,
                  );

                  final response = await HttpService.stopWork(
                    now,
                    latitude: position.latitude,
                    longitude: position.longitude,
                  );

                  if (response != null && response.status == true) {
                    await Common.saveSharedPref("is_work_started", "false");
                    debugPrint("Work stopped on logout at $now");
                  } else {
                    debugPrint("Failed to stop work during logout");
                  }
                } catch (e) {
                  debugPrint("Error getting location or stopping work: $e");
                }
                // }
              }

              // Common.clearSharedPref();
              await Common.clearSharedPref(
                excludeKeys: [
                  'callTypes',
                  'callLogsStartingTime',
                  'callLogPermission',
                ],
              );
              HiveUtil.clearAllCallLogs();
              final permission = await Common.getSharedPref(
                "callLogPermission",
              );
              debugPrint("callLogPermission after logout: $permission");
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const Login()),
                (Route<dynamic> route) => false,
              );
              if (Platform.isAndroid) {
                _channel.setMethodCallHandler((call) async {
                  if (call.method == 'setAsBackgroundService') {
                    initService();
                    FlutterBackgroundService().invoke('setAsBackground');
                  }
                });
                Workmanager().initialize(
                  callbackDispatcher,
                  isInDebugMode: true,
                );
              }
            },
            child: const Text('Yes'),
          ),
        ],
      );
    },
  );
}
