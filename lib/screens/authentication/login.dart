// import 'dart:developer';
// import 'dart:io';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_background_service/flutter_background_service.dart';
// import 'package:login2/hive/call_logs/call_logs_hive_functions.dart';
// import 'package:login2/main.dart';
// import 'package:login2/models/userPermissionModel.dart';
// import 'package:login2/screens/authentication/forgot_password.dart';
// import 'package:login2/service/backgroundService.dart';
// import 'package:lottie/lottie.dart';
// import 'package:workmanager/workmanager.dart';
// import '../../core/common.dart';
// import '../../models/loginModel.dart';
// import '../../models/updateModel.dart';
// import '../../screens/leadManagement/dashboard.dart';
// import '../../service/service.dart';
// import '../../widgets/colors.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import '../../widgets/size_config.dart';

// class Login extends StatefulWidget {
//   const Login({super.key});

//   @override
//   State<Login> createState() => _LoginState();
// }

// class _LoginState extends State<Login> {
//   TextEditingController username = TextEditingController();
//   TextEditingController password = TextEditingController();
//   String? firebaseToken;
//   bool _loading = false;
//   bool timeOut = false;
//   bool obSecure = true;
//   bool? result = true;
//   UpdateModel? updatedata;
//   bool serverChoose = false;
//   String selectedUrl = "";
//   final MethodChannel _channel =
//       const MethodChannel('onreBootInitFunctionChannel');
//   final GlobalKey popupMenuKey = GlobalKey();

//   handleAsync() async {
//     try {
//       await FirebaseMessaging.instance.requestPermission(
//         alert: true,
//         announcement: false,
//         badge: true,
//         carPlay: false,
//         criticalAlert: false,
//         provisional: false,
//         sound: true,
//       );
//       firebaseToken = await FirebaseMessaging.instance.getToken();
//       if (kDebugMode) {
//         print("Firebase token : $firebaseToken");
//       }
//     } catch (error, stackTrace) {
//       firebaseToken = '';
//       log("Error while get FCM", error: error, stackTrace: stackTrace);
//     }
//   }

//   getData() async {
//     setState(() {
//       timeOut = false;
//     });
//     try {
//       final connectivityResult = await (Connectivity().checkConnectivity());
//       if (connectivityResult == ConnectivityResult.mobile ||
//           connectivityResult == ConnectivityResult.wifi) {
//         result = true;
//       } else {
//         result = false;
//       }
//       updatedata = await HttpService.forceUpdate();
//       setState(() {
//         if (updatedata!.data!.server!.length == 1) {
//           Common.saveSharedPref(
//               "url", updatedata!.data!.server![0].url.toString());
//           serverChoose = true;
//         }
//       });
//     } catch (e) {
//       setState(() {
//         timeOut = true;
//         _loading = false;
//       });
//     }
//   }

//   login() async {
//     try {
//       final connectivityResult = await (Connectivity().checkConnectivity());
//       if (connectivityResult == ConnectivityResult.mobile ||
//           connectivityResult == ConnectivityResult.wifi) {
//         if (username.text.isEmpty) {
//           Common.toastMessaage('Username cannot be empty', Colors.red);
//         } else if (password.text.isEmpty) {
//           Common.toastMessaage('Password cannot be empty', Colors.red);
//         }
//         //  else if (serverChoose == false) {
//         //   Common.toastMessaage('Choose a Server', Colors.red);
//         //   openPopupMenu();
//         // }
//         else {
//           setState(() {
//             _loading = true;
//           });

//           LoginModel? object = await HttpService.login(
//               username.text, password.text, firebaseToken!);
//           if (object!.status == true) {
//             Common.saveSharedPref(
//                 "accountName", object.data!.accountName.toString());
//             Common.saveSharedPref(
//                 "accountId", object.data!.accountId.toString());
//             UserPermissionModel object1 =
//                 await HttpService.userPermissionCheck(object.data!.token);
//             if (object1.status == true) {
//               Common.saveSharedPref("isVisible", 'true');
//               Common.saveSharedPref(
//                   "accPermission", object1.data!.readAccount.toString());
//               Common.saveSharedPref(
//                   "renewalPermission", object1.data!.readRenewal.toString());
//               Common.saveSharedPref(
//                   "createLeadPermission", object1.data!.createLead.toString());
//               Common.saveSharedPref(
//                   "viewLeadPermission", object1.data!.viewLead.toString());
//                   Common.saveSharedPref(
//                   "addWorkPermission", object1.data!.addWorks.toString());
//                   Common.saveSharedPref(
//                   "viewAllWorkPermission", object1.data!.viewAllWorks.toString());
//                   Common.saveSharedPref(
//                   "viewWorkReportPermission", object1.data!.viewWorkReport.toString());
//                   Common.saveSharedPref(
//                   "startAndStopWorkPermission", object1.data!.startAndStopWork.toString());
//                      Common.saveSharedPref(
//                   "adminCheckPermission", object1.data!.adminCheck.toString());
//                      Common.saveSharedPref(
//                   "multipleUsers", object1.data!.multipleUsers.toString());
//                    Common.saveSharedPref(
//                   "multipleWorks", object1.data!.multipleWorks.toString());
//                    Common.saveSharedPref(
//                   "hasPhonecallAccess", object1.data!.hasPhonecallAccess.toString());
//               Common.saveSharedPref(
//                   "updateLeadPermission", object1.data!.updateLead.toString());
//               Common.saveSharedPref(
//                   "deleteLeadPermission", object1.data!.deleteLead.toString());
//               Common.saveSharedPref("phoneCallLogPermission",
//                   object1.data!.phoneCallLog.toString());
//               Common.saveSharedPref("accessCallHistoryPermission",
//                   object1.data!.accessCallHistory.toString());
//               Common.saveSharedPref("viewLeadCategoryPermission",
//                   object1.data!.viewLeadCategory.toString());
//               Common.saveSharedPref(
//                   "cloudCallPermission", object1.data!.cloudCall.toString());
//               Common.saveSharedPref("createLeadCategory",
//                   object1.data!.createLeadCategory.toString());
//               Common.saveSharedPref("updateLeadCategory",
//                   object1.data!.updateLeadCategory.toString());
//               Common.saveSharedPref("deleteLeadCategory",
//                   object1.data!.deleteLeadCategory.toString());
//               Common.saveSharedPref("accessCallRecordingPermission",
//                   object1.data!.accessCallRecording.toString());
//               Common.saveSharedPref("createStaffPermission",
//                   object1.data!.createStaff.toString());
//               Common.saveSharedPref(
//                   "viewStaffPermission", object1.data!.viewStaff.toString());
//               Common.saveSharedPref("updateStaffPermission",
//                   object1.data!.updateStaff.toString());
//               Common.saveSharedPref("deleteStaffPermission",
//                   object1.data!.deleteStaff.toString());
//               Common.saveSharedPref("viewStaffReportPermission",
//                   object1.data!.viewStaffReport.toString());
//               Common.saveSharedPref("createStaffDesignationPermission",
//                   object1.data!.viewStaffReport.toString());
//               Common.saveSharedPref("viewStaffDesignationPermission",
//                   object1.data!.viewStaffDesignation.toString());
//               Common.saveSharedPref("updateStaffDesignationPermission",
//                   object1.data!.updateStaffDesignation.toString());
//               Common.saveSharedPref("deleteStaffDesignationPermission",
//                   object1.data!.deleteStaffDesignation.toString());
//               Common.saveSharedPref("updateStaffPasswordPermission",
//                   object1.data!.updateStaffPassword.toString());
//               Common.saveSharedPref("officialWhatsApp",
//                   object1.data!.whatsappOfficial.toString());
//               Common.saveSharedPref("unofficialWhatsApp",
//                   object1.data!.whatsappUnofficial.toString());
//               Common.saveSharedPref(
//                   "transferLeads", object1.data!.transferLead.toString());
//               Common.saveSharedPref(
//                   "uploadCallLog", object1.data!.uploadCallLog.toString());
//             }
//             Common.saveSharedPref("sound", 'slow_spring_board');
//             Common.saveSharedPref("token", object.data!.token.toString());
//             Common.saveSharedPref(
//                 "name", object.data!.name.toString().toUpperCase());
//             Common.saveSharedPref("userId", object.data!.userId.toString());
//             Common.saveSharedPref("role", object.data!.role.toString());
//             Common.saveSharedPref("roleId", object.data!.roleId.toString());
//             Common.saveSharedPref(
//                 "multiBranch", object.data!.isMultiBranch.toString());
//           // Common.saveSharedPref("callLogPermission", 'false');
//           //  Common.saveSharedPref(
//           //  "callLogPermission", 'true');

//             if (object.status == true) {
//               if (mounted) {
//                 Navigator.of(context).push(
//                   MaterialPageRoute(
//                       builder: (context) =>
//                           Dashboard(object.data!.token.toString())),
//                 );
//               }
//             } else {}

//             Common.toastMessaage(object.message, Colors.green);
//           } else {
//             setState(() {
//               _loading = false;
//               Common.toastMessaage(object.message, Colors.red);
//             });
//           }
//         }
//       } else {
//         setState(() {
//           _loading = false;
//           ScaffoldMessenger.of(context).showSnackBar(
//             const SnackBar(
//               content: Text('No Network Found..Try Again Later..'),
//               backgroundColor: Colors.redAccent,
//               elevation: 10,
//               behavior: SnackBarBehavior.floating,
//               margin: EdgeInsets.all(10),
//             ),
//           );
//         });
//       }
//       if (Platform.isAndroid) {
//         _channel.setMethodCallHandler((call) async {
//           if (call.method == 'setAsBackgroundService') {
//             initService();
//             FlutterBackgroundService().invoke('setAsBackground');
//           }
//         });
//         Workmanager().initialize(callbackDispatcher, isInDebugMode: true);
//       }
//     } catch (e) {
//       setState(() {
//         timeOut = true;
//       });
//     }
//     setState(() {
//       _loading = false;
//     });
//   }

//   void openPopupMenu() {
//     final dynamic popupMenuState = popupMenuKey.currentState;
//     popupMenuState?.showButtonMenu();
//   }

//   @override
//   void initState() {
//     super.initState();
//     handleAsync();
//     getData();
//     HiveUtil.clearAllCallLogs();
//   }

//   @override
//   Widget build(BuildContext context) {
//     SizeConfig().init(context);
//     return result == true && timeOut == false
//         ? Scaffold(
//             backgroundColor: Colors.white,
//             body: updatedata != null
//                 ? SingleChildScrollView(
//                     child: Container(
//                       width: double.infinity,
//                       decoration: const BoxDecoration(
//                           gradient: LinearGradient(
//                               begin: Alignment.topCenter,
//                               end: Alignment.bottomCenter,
//                               colors: [
//                             // Colors.purple,
//                             Colors.white,
//                             Colors.white,
//                           ])),
//                       child: Column(
//                         children: [
//                           // Container(
//                           //   margin: const EdgeInsets.only(top: 50, right: 20),
//                           //   child: Align(
//                           //     alignment: Alignment.topRight,
//                           //     child: updatedata!.data!.server!.length > 1
//                           //         ? PopupMenuButton(
//                           //             key: popupMenuKey,
//                           //             child: const Icon(
//                           //                 Icons.miscellaneous_services),
//                           //             itemBuilder: (context) {
//                           //               return updatedata!.data!.server!
//                           //                   .map((data) {
//                           //                 return PopupMenuItem<String>(
//                           //                   value: data.url,
//                           //                   child: Row(
//                           //                     mainAxisAlignment:
//                           //                         MainAxisAlignment
//                           //                             .spaceBetween,
//                           //                     children: [
//                           //                       Text(data.name.toString()),
//                           //                       if (selectedUrl == data.url)
//                           //                         const Icon(
//                           //                           Icons.check_circle,
//                           //                           color: Colors.green,
//                           //                           size: 20,
//                           //                         )
//                           //                     ],
//                           //                   ),
//                           //                 );
//                           //               }).toList();
//                           //             },
//                           //             onSelected: (value) {
//                           //               Common.saveSharedPref("url", value);
//                           //               selectedUrl = value;
//                           //               serverChoose = true;
//                           //               setState(() {});
//                           //             })
//                           //         : const SizedBox(),
//                           //   ),
//                           // ),
//                           const SizedBox(
//                             height: 50,
//                           ),
//                           SizedBox(
//                               width: MediaQuery.of(context).size.width * 0.8,
//                               child: Center(
//                                 child: Lottie.asset(
//                                   'assets/main/splash.json',
//                                   fit: BoxFit.fill,
//                                 ),
//                               )),
//                           Container(
//                               width: double.infinity,
//                               decoration: const BoxDecoration(
//                                   color: Colors.white,
//                                   borderRadius: BorderRadius.only(
//                                       topLeft: Radius.circular(50),
//                                       topRight: Radius.circular(50))),
//                               margin: const EdgeInsets.only(top: 60),
//                               child: Column(
//                                 children: [
//                                   const Text("Login",
//                                       style: TextStyle(
//                                         fontSize: 28,
//                                         fontWeight: FontWeight.w700,
//                                       )),
//                                   const SizedBox(
//                                     height: 5,
//                                   ),
//                                   const Text("Enter your login details",
//                                       style: TextStyle(
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.w700,
//                                       )),
//                                   const SizedBox(
//                                     height: 30,
//                                   ),
//                                   SizedBox(
//                                     width:
//                                         MediaQuery.of(context).size.width * 0.9,
//                                     child: TextFormField(
//                                       controller: username,
//                                       decoration: const InputDecoration(
//                                         hintText: 'Enter Username',
//                                         contentPadding: EdgeInsets.all(10),
//                                         border: OutlineInputBorder(),
//                                       ),
//                                     ),
//                                   ),
//                                   const SizedBox(
//                                     height: 25,
//                                   ),
//                                   SizedBox(
//                                     width:
//                                         MediaQuery.of(context).size.width * 0.9,
//                                     child: TextFormField(
//                                       obscureText: obSecure,
//                                       controller: password,
//                                       decoration: InputDecoration(
//                                         hintText: 'Enter Password',
//                                         suffixIcon: IconButton(
//                                           onPressed: () {
//                                             setState(() {
//                                               obSecure = !obSecure;
//                                             });
//                                           },
//                                           icon: Icon(
//                                             obSecure == true
//                                                 ? Icons.remove_red_eye_outlined
//                                                 : Icons.visibility_off,
//                                             color: const Color(0xFF454B60),
//                                             size: 22,
//                                           ),
//                                         ),
//                                         contentPadding:
//                                             const EdgeInsets.all(10),
//                                         border: const OutlineInputBorder(),
//                                       ),
//                                     ),
//                                   ),
//                                   const SizedBox(
//                                     height: 25,
//                                   ),
//                                   // Container(
//                                   //     width: double.infinity,
//                                   //     height: 60,
//                                   //     margin: const EdgeInsets.symmetric(
//                                   //         horizontal: 20, vertical: 20),
//                                   //     padding: const EdgeInsets.symmetric(
//                                   //         horizontal: 15, vertical: 5),
//                                   //     decoration: BoxDecoration(
//                                   //         border: Border.all(color: Colors.white, width: 0),
//                                   //         boxShadow: const [
//                                   //           BoxShadow(
//                                   //               color: Colors.grey,
//                                   //               blurRadius: 5,
//                                   //               offset: Offset(1, 1)),
//                                   //         ],
//                                   //         color: Colors.white,
//                                   //         borderRadius:
//                                   //             const BorderRadius.all(Radius.circular(10))),
//                                   //     child: Row(
//                                   //       mainAxisAlignment: MainAxisAlignment.start,
//                                   //       children: [
//                                   //         const Icon(Icons.email_outlined),
//                                   //         Expanded(
//                                   //           child: Container(
//                                   //             margin: const EdgeInsets.only(left: 10),
//                                   //             child: TextFormField(
//                                   //               maxLines: 1,
//                                   //               controller: username,
//                                   //               decoration: const InputDecoration(
//                                   //                 hintText: "Username",
//                                   //                 border: InputBorder.none,
//                                   //               ),
//                                   //             ),
//                                   //           ),
//                                   //         ),
//                                   //       ],
//                                   //     )),
//                                   // Container(
//                                   //     width: double.infinity,
//                                   //     height: 60,
//                                   //     margin: const EdgeInsets.symmetric(
//                                   //         horizontal: 20, vertical: 20),
//                                   //     padding: const EdgeInsets.symmetric(
//                                   //         horizontal: 15, vertical: 5),
//                                   //     decoration: BoxDecoration(
//                                   //         border: Border.all(color: Colors.white, width: 0),
//                                   //         boxShadow: const [
//                                   //           BoxShadow(
//                                   //               color: Colors.grey,
//                                   //               blurRadius: 5,
//                                   //               offset: Offset(1, 1)),
//                                   //         ],
//                                   //         color: Colors.white,
//                                   //         borderRadius:
//                                   //             const BorderRadius.all(Radius.circular(10))),
//                                   //     child: Row(
//                                   //       mainAxisAlignment: MainAxisAlignment.start,
//                                   //       children: [
//                                   //         const Icon(Icons.password_outlined),
//                                   //         Expanded(
//                                   //           child: Container(
//                                   //             margin: const EdgeInsets.only(left: 10),
//                                   //             child: TextFormField(
//                                   //               maxLines: 1,
//                                   //               obscureText: true,
//                                   //               controller: password,
//                                   //               decoration: const InputDecoration(
//                                   //                 hintText: "Password",
//                                   //                 border: InputBorder.none,
//                                   //               ),
//                                   //             ),
//                                   //           ),
//                                   //         ),
//                                   //       ],
//                                   //     )),
//                                     //  Container(
//                                     //         child: Align(
//                                     //           child: updatedata!.data!.server!
//                                     //                       .length >
//                                     //                   1
//                                     //               ? PopupMenuButton(
//                                     //                   key: popupMenuKey,
//                                     //                   child: const Text(
//                                     //                     "Select Server",
//                                     //                     style: TextStyle(
//                                     //                       fontWeight:
//                                     //                           FontWeight.bold,
//                                     //                       color: Colors.blue,
//                                     //                     ),
//                                     //                   ),
//                                     //                   itemBuilder: (context) {
//                                     //                     return updatedata!
//                                     //                         .data!.server!
//                                     //                         .map((data) {
//                                     //                       return PopupMenuItem<
//                                     //                           String>(
//                                     //                         value: data.url,
//                                     //                         child: Row(
//                                     //                           mainAxisAlignment:
//                                     //                               MainAxisAlignment
//                                     //                                   .spaceBetween,
//                                     //                           children: [
//                                     //                             Text(data.name
//                                     //                                 .toString()),
//                                     //                             if (selectedUrl ==
//                                     //                                 data.url)
//                                     //                               const Icon(
//                                     //                                 Icons
//                                     //                                     .check_circle,
//                                     //                                 color: Colors
//                                     //                                     .green,
//                                     //                                 size: 20,
//                                     //                               )
//                                     //                           ],
//                                     //                         ),
//                                     //                       );
//                                     //                     }).toList();
//                                     //                   },
//                                     //                   onSelected: (value) {
//                                     //                     Common.saveSharedPref(
//                                     //                         "url", value);
//                                     //                     selectedUrl = value;
//                                     //                     serverChoose = true;
//                                     //                     setState(() {});
//                                     //                   },
//                                     //                 )
//                                     //               : const SizedBox(),
//                                     //         ),
//                                     //       ),
//                                        const SizedBox(
//                                     height: 10,
//                                   ),
//                                   InkWell(
//                                     onTap: () async {
//                                       FocusScope.of(context).unfocus();
//                                       login();
//                                     },
//                                     child: Container(
//                                       width: MediaQuery.of(context).size.width *
//                                           0.9,
//                                       height: 45,
//                                       decoration: BoxDecoration(
//                                           borderRadius:
//                                               BorderRadius.circular(5),
//                                           color: Colors.black),
//                                       child: Center(
//                                         child: _loading == true
//                                             ? const Center(
//                                                 child:
//                                                     CircularProgressIndicator(
//                                                   color: Colors.white,
//                                                 ),
//                                               )
//                                             : const Text("Login",
//                                                 style: TextStyle(
//                                                     fontSize: 20,
//                                                     fontWeight: FontWeight.w700,
//                                                     color: Colors.white)),
//                                       ),
//                                     ),
//                                   ),
//                                   const SizedBox(
//                                     height: 30,
//                                   ),
//                                   InkWell(
//                                     onTap: () {
//                                       if (serverChoose == true) {
//                                         Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                               builder: (context) =>
//                                                   const ForgotPassword()),
//                                         );
//                                       } else {
//                                         Common.toastMessaage(
//                                             'Choose a server', Colors.red);
//                                         openPopupMenu();
//                                       }
//                                     },
//                                     child: Container(
//                                       alignment: Alignment.center,
//                                       child: Text(
//                                         "Forgot Password?",
//                                         style: TextStyle(
//                                             color: textColor,
//                                             fontWeight: FontWeight.bold),
//                                       ),
//                                       // child: Column(
//                                       //   crossAxisAlignment:
//                                       //       CrossAxisAlignment.start,
//                                       //   children: [
//                                       //     Container(
//                                       //       alignment: Alignment.center,
//                                       //       child: Text(
//                                       //         "Forgot Password?",
//                                       //         style: TextStyle(
//                                       //           color: textColor,
//                                       //           fontWeight: FontWeight.bold,
//                                       //         ),
//                                       //       ),
//                                       //     ),
//                                       //     Container(
//                                       //       child: Align(
//                                       //         child: updatedata!.data!.server!
//                                       //                     .length >
//                                       //                 1
//                                       //             ? PopupMenuButton(
//                                       //                 key: popupMenuKey,
//                                       //                 child: Text(
//                                       //                   "Select Server",
//                                       //                   style: TextStyle(
//                                       //                     fontWeight:
//                                       //                         FontWeight.bold,
//                                       //                     color: Colors.blue,
//                                       //                   ),
//                                       //                 ),
//                                       //                 itemBuilder: (context) {
//                                       //                   return updatedata!
//                                       //                       .data!.server!
//                                       //                       .map((data) {
//                                       //                     return PopupMenuItem<
//                                       //                         String>(
//                                       //                       value: data.url,
//                                       //                       child: Row(
//                                       //                         mainAxisAlignment:
//                                       //                             MainAxisAlignment
//                                       //                                 .spaceBetween,
//                                       //                         children: [
//                                       //                           Text(data.name
//                                       //                               .toString()),
//                                       //                           if (selectedUrl ==
//                                       //                               data.url)
//                                       //                             const Icon(
//                                       //                               Icons
//                                       //                                   .check_circle,
//                                       //                               color: Colors
//                                       //                                   .green,
//                                       //                               size: 20,
//                                       //                             )
//                                       //                         ],
//                                       //                       ),
//                                       //                     );
//                                       //                   }).toList();
//                                       //                 },
//                                       //                 onSelected: (value) {
//                                       //                   Common.saveSharedPref(
//                                       //                       "url", value);
//                                       //                   selectedUrl = value;
//                                       //                   serverChoose = true;
//                                       //                   setState(() {});
//                                       //                 },
//                                       //               )
//                                       //             : const SizedBox(),
//                                       //       ),
//                                       //     ),
//                                       //   ],
//                                       // ),
//                                     ),
//                                   ),
//                                   const SizedBox(
//                                     height: 20,
//                                   ),
//                                   // ElevatedButton(
//                                   //   onPressed: () async {
//                                   //     Navigator.of(context).pushAndRemoveUntil(
//                                   //         MaterialPageRoute(
//                                   //             builder: (context) => CreditHomePageView()),
//                                   //             (Route<dynamic> route) => false);
//                                   //
//                                   //     // Navigator.of(context).pushAndRemoveUntil(
//                                   //     //     MaterialPageRoute(builder: (context) => Dashboard()),
//                                   //     //         (Route<dynamic> route) => false);
//                                   //   },
//                                   //   style: ElevatedButton.styleFrom(
//                                   //       onPrimary: Colors.orangeAccent,
//                                   //       shadowColor: Colors.orange,
//                                   //       elevation: 15,
//                                   //       padding: EdgeInsets.zero,
//                                   //       shape: RoundedRectangleBorder(
//                                   //           borderRadius: BorderRadius.circular(15))),
//                                   //   child: Ink(
//                                   //     decoration: BoxDecoration(
//                                   //         gradient: const LinearGradient(colors: [
//                                   //           Colors.orangeAccent,
//                                   //           Colors.orange
//                                   //         ]),
//                                   //         borderRadius: BorderRadius.circular(15)),
//                                   //     child: Container(
//                                   //       width: 200,
//                                   //       height: 50,
//                                   //       alignment: Alignment.center,
//                                   //       child: _loading == true
//                                   //           ? Center(
//                                   //         child: CircularProgressIndicator(
//                                   //           color: Colors.white,
//                                   //         ),
//                                   //       )
//                                   //           : const Text(
//                                   //         'credit',
//                                   //         style: TextStyle(
//                                   //           fontSize: 20,
//                                   //           color: Colors.white,
//                                   //         ),
//                                   //       ),
//                                   //     ),
//                                   //   ),
//                                   // ),
//                                   // const SizedBox(
//                                   //   height: 20,
//                                   // ),
//                                   // ElevatedButton(
//                                   //   onPressed: () async {
//                                   //     Navigator.of(context).pushAndRemoveUntil(
//                                   //         MaterialPageRoute(
//                                   //             builder: (context) => InsuranceHomePageView()),
//                                   //             (Route<dynamic> route) => false);
//                                   //
//                                   //     // Navigator.of(context).pushAndRemoveUntil(
//                                   //     //     MaterialPageRoute(builder: (context) => Dashboard()),
//                                   //     //         (Route<dynamic> route) => false);
//                                   //   },
//                                   //   style: ElevatedButton.styleFrom(
//                                   //       onPrimary: Colors.orangeAccent,
//                                   //       shadowColor: Colors.orange,
//                                   //       elevation: 15,
//                                   //       padding: EdgeInsets.zero,
//                                   //       shape: RoundedRectangleBorder(
//                                   //           borderRadius: BorderRadius.circular(15))),
//                                   //   child: Ink(
//                                   //     decoration: BoxDecoration(
//                                   //         gradient: const LinearGradient(colors: [
//                                   //           Colors.orangeAccent,
//                                   //           Colors.orange
//                                   //         ]),
//                                   //         borderRadius: BorderRadius.circular(15)),
//                                   //     child: Container(
//                                   //       width: 200,
//                                   //       height: 50,
//                                   //       alignment: Alignment.center,
//                                   //       child: _loading == true
//                                   //           ? Center(
//                                   //         child: CircularProgressIndicator(
//                                   //           color: Colors.white,
//                                   //         ),
//                                   //       )
//                                   //           : const Text(
//                                   //         'Insurance',
//                                   //         style: TextStyle(
//                                   //           fontSize: 20,
//                                   //           color: Colors.white,
//                                   //         ),
//                                   //       ),
//                                   //     ),
//                                   //   ),
//                                   // ),
//                                   // const SizedBox(
//                                   //   height: 20,
//                                   // ),
//                                   // ElevatedButton(
//                                   //   onPressed: () async {
//                                   //     Navigator.of(context).pushAndRemoveUntil(
//                                   //         MaterialPageRoute(
//                                   //             builder: (context) => ReminderManagementHomePageView()),
//                                   //             (Route<dynamic> route) => false);
//                                   //
//                                   //     // Navigator.of(context).pushAndRemoveUntil(
//                                   //     //     MaterialPageRoute(builder: (context) => Dashboard()),
//                                   //     //         (Route<dynamic> route) => false);
//                                   //   },
//                                   //   style: ElevatedButton.styleFrom(
//                                   //       onPrimary: Colors.orangeAccent,
//                                   //       shadowColor: Colors.orange,
//                                   //       elevation: 15,
//                                   //       padding: EdgeInsets.zero,
//                                   //       shape: RoundedRectangleBorder(
//                                   //           borderRadius: BorderRadius.circular(15))),
//                                   //   child: Ink(
//                                   //     decoration: BoxDecoration(
//                                   //         gradient: const LinearGradient(colors: [
//                                   //           Colors.orangeAccent,
//                                   //           Colors.orange
//                                   //         ]),
//                                   //         borderRadius: BorderRadius.circular(15)),
//                                   //     child: Container(
//                                   //       width: 200,
//                                   //       height: 50,
//                                   //       alignment: Alignment.center,
//                                   //       child: _loading == true
//                                   //           ? Center(
//                                   //         child: CircularProgressIndicator(
//                                   //           color: Colors.white,
//                                   //         ),
//                                   //       )
//                                   //           : const Text(
//                                   //         'Reminder System',
//                                   //         style: TextStyle(
//                                   //           fontSize: 20,
//                                   //           color: Colors.white,
//                                   //         ),
//                                   //       ),
//                                   //     ),
//                                   //   ),
//                                   // ),
//                                   // const SizedBox(
//                                   //   height: 20,
//                                   // ),
//                                   // Padding(
//                                   //   padding: EdgeInsets.fromLTRB(
//                                   //       SizeConfig.screenWidth!/20.55,
//                                   //       SizeConfig.screenHeight!/136.6,
//                                   //       SizeConfig.screenWidth!/20.55,
//                                   //       0
//                                   //   ),
//                                   //   child: Row(
//                                   //     mainAxisAlignment: MainAxisAlignment.center,
//                                   //     children: [
//                                   //       Text("Don't have an account?", style: TextStyle(color: texthint),),
//                                   //       GestureDetector(
//                                   //         onTap: (){
//                                   //           // Navigator.push(context, MaterialPageRoute(builder: (context) => Register()));
//                                   //         },
//                                   //         child: Text(
//                                   //           "Register",
//                                   //           style: TextStyle(
//                                   //               color: buttonColor,
//                                   //               fontWeight: FontWeight.w600,
//                                   //               fontSize: SizeConfig.screenHeight!/45.54          /// 15
//                                   //           ),
//                                   //         ),
//                                   //       )
//                                   //     ],
//                                   //   ),
//                                   // ),
//                                   // const SizedBox(
//                                   //   height: 10,
//                                   // ),
//                                 ],
//                               ))
//                         ],
//                       ),
//                     ),
//                   )
//                 : const SizedBox())
//         : Scaffold(
//             backgroundColor: Colors.white,
//             body: SizedBox(
//               width: MediaQuery.of(context).size.width * 1,
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Container(
//                     width: 300,
//                     height: 300,
//                     decoration: const BoxDecoration(
//                       image: DecorationImage(
//                         image: AssetImage('assets/icons/noNetwork.jpg'),
//                         fit: BoxFit.cover,
//                       ),
//                     ),
//                   ),
//                   Text(
//                     timeOut == true
//                         ? "There seems to be a temporary issue !, \n Please retry to continue"
//                         : 'No Network Found !',
//                     textAlign: TextAlign.center,
//                     style: const TextStyle(
//                         fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(
//                     height: 15,
//                   ),
//                   InkWell(
//                     onTap: () {
//                       getData();
//                     },
//                     child: SizedBox(
//                       width: 120,
//                       height: 35,
//                       child: Padding(
//                         padding: const EdgeInsets.all(1.5),
//                         child: Container(
//                           decoration: BoxDecoration(
//                             color: Colors.grey.shade400,
//                             borderRadius: BorderRadius.circular(5),
//                           ),
//                           child: const Center(
//                             child: Text(
//                               'Try Again',
//                               style: TextStyle(
//                                   color: Colors.black,
//                                   fontSize: 13,
//                                   fontWeight: FontWeight.bold),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ));
//   }
//   // Future<dynamic> staffDialog(BuildContext context) {
//   //   return showDialog(
//   //     context: context,
//   //     builder: (context) {
//   //       return StatefulBuilder(builder: (context, setState) {
//   //         return AlertDialog(
//   //             title: const Center(child: Text("Choose Server")),
//   //             content: SizedBox(
//   //               height: updatedata!.data!.server!.length * 50,
//   //               width: MediaQuery.of(context).size.width * .2,
//   //               child: ListView.builder(
//   //                 itemCount: updatedata!.data!.server!.length,
//   //                 physics: const ScrollPhysics(),
//   //                 shrinkWrap: true,
//   //                 itemBuilder: (context, index) {
//   //                   return ListTile(
//   //                       onTap: () {
//   //                         Common.saveSharedPref(
//   //                             "url", updatedata!.data!.server![index].url!);
//   //                         serverChoose = true;
//   //                         setState(() {});
//   //                         if (context.mounted) {
//   //                           Navigator.pop(context);
//   //                         }
//   //                       },
//   //                       title: Text(updatedata!.data!.server![index].name!));
//   //                 },
//   //               ),
//   //             ));
//   //       });
//   //     },
//   //   );
//   // }
// }

// extension StringExtension on String {
//   String capitalize() {
//     return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
//   }
// }
///above old
import 'dart:developer';
import 'dart:io';
import 'dart:math' hide log;
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:login2/hive/call_logs/call_logs_hive_functions.dart';
import 'package:login2/main.dart';
import 'package:login2/models/userPermissionModel.dart';
import 'package:login2/screens/authentication/forgot_password.dart';
import 'package:login2/service/backgroundService.dart';
import 'package:lottie/lottie.dart';
import 'package:workmanager/workmanager.dart';
import 'package:login2/core/theme/app_colors.dart';
import '../../core/common.dart';
import '../../models/loginModel.dart';
import '../../models/updateModel.dart';
import '../../screens/leadManagement/dashboard.dart';
import '../../service/service.dart';
import '../../widgets/colors.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import '../../widgets/size_config.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> with TickerProviderStateMixin {
  // Animation controllers
  late AnimationController _fadeController;
  late AnimationController _pulseController;
  late AnimationController _floatController;

  // Animations
  late Animation<double> _fadeAnimation;
  late Animation<double> _pulseAnimation;
  late Animation<double> _floatAnimation;

  // Maroon theme (from AppColors)
  static const Color primaryMaroon = AppColors.primaryColor;
  static const Color lightMaroon = AppColors.secondaryColor;
  static const Color gradientStart = AppColors.primaryLight;
  static const Color gradientEnd = AppColors.primaryColor;

  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();
  String? firebaseToken;
  bool _loading = false;
  bool timeOut = false;
  bool obSecure = true;
  bool? result = true;
  UpdateModel? updatedata;
  bool serverChoose = false;
  String selectedUrl = "";
  final MethodChannel _channel = const MethodChannel(
    'onreBootInitFunctionChannel',
  );
  final GlobalKey popupMenuKey = GlobalKey();
  // Path of the client logo shown in the login header
  static const String clientLogoAsset = 'assets/main/logo.png';

  handleAsync() async {
    try {
      await FirebaseMessaging.instance.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );
      firebaseToken = await FirebaseMessaging.instance.getToken();
      if (kDebugMode) {
        print("Firebase token : $firebaseToken");
      }
    } catch (error, stackTrace) {
      firebaseToken = '';
      log("Error while get FCM", error: error, stackTrace: stackTrace);
    }
  }

  getData() async {
    setState(() {
      timeOut = false;
    });
    try {
      final connectivityResult = await (Connectivity().checkConnectivity());
      if (connectivityResult == ConnectivityResult.mobile ||
          connectivityResult == ConnectivityResult.wifi) {
        result = true;
      } else {
        result = false;
      }
      updatedata = await HttpService.forceUpdate();
      setState(() {
        if (updatedata!.data!.server!.length == 1) {
          Common.saveSharedPref(
            "url",
            updatedata!.data!.server![0].url.toString(),
          );
          serverChoose = true;
        }
      });
    } catch (e) {
      setState(() {
        timeOut = true;
        _loading = false;
      });
    }
  }

  login() async {
    try {
      final connectivityResult = await (Connectivity().checkConnectivity());
      if (connectivityResult == ConnectivityResult.mobile ||
          connectivityResult == ConnectivityResult.wifi) {
        if (username.text.isEmpty) {
          Common.toastMessaage('Username cannot be empty', Colors.red);
        } else if (password.text.isEmpty) {
          Common.toastMessaage('Password cannot be empty', Colors.red);
        }
        //  else if (serverChoose == false) {
        //   Common.toastMessaage('Choose a Server', Colors.red);
        //   openPopupMenu();
        // }
        else {
          setState(() {
            _loading = true;
          });

          LoginModel? object = await HttpService.login(
            username.text,
            password.text,
            firebaseToken!,
          );
          if (object!.status == true) {
            Common.saveSharedPref(
              "accountName",
              object.data!.accountName.toString(),
            );
            Common.saveSharedPref(
              "accountId",
              object.data!.accountId.toString(),
            );
            UserPermissionModel object1 = await HttpService.userPermissionCheck(
              object.data!.token,
            );
            if (object1.status == true) {
              Common.saveSharedPref("isVisible", 'true');
              Common.saveSharedPref(
                "accPermission",
                object1.data!.readAccount.toString(),
              );
              Common.saveSharedPref(
                "renewalPermission",
                object1.data!.readRenewal.toString(),
              );
              Common.saveSharedPref(
                "createLeadPermission",
                object1.data!.createLead.toString(),
              );
              Common.saveSharedPref(
                "viewLeadPermission",
                object1.data!.viewLead.toString(),
              );
              Common.saveSharedPref(
                "addWorkPermission",
                object1.data!.addWorks.toString(),
              );
              Common.saveSharedPref(
                "viewAllWorkPermission",
                object1.data!.viewAllWorks.toString(),
              );
              Common.saveSharedPref(
                "viewWorkReportPermission",
                object1.data!.viewWorkReport.toString(),
              );
              Common.saveSharedPref(
                "startAndStopWorkPermission",
                object1.data!.startAndStopWork.toString(),
              );
              Common.saveSharedPref(
                "adminCheckPermission",
                object1.data!.adminCheck.toString(),
              );
              Common.saveSharedPref(
                "multipleUsers",
                object1.data!.multipleUsers.toString(),
              );
              Common.saveSharedPref(
                "multipleWorks",
                object1.data!.multipleWorks.toString(),
              );
              Common.saveSharedPref(
                "hasPhonecallAccess",
                object1.data!.hasPhonecallAccess.toString(),
              );
              Common.saveSharedPref(
                "updateLeadPermission",
                object1.data!.updateLead.toString(),
              );
              Common.saveSharedPref(
                "deleteLeadPermission",
                object1.data!.deleteLead.toString(),
              );
              Common.saveSharedPref(
                "phoneCallLogPermission",
                object1.data!.phoneCallLog.toString(),
              );
              Common.saveSharedPref(
                "accessCallHistoryPermission",
                object1.data!.accessCallHistory.toString(),
              );
              Common.saveSharedPref(
                "viewLeadCategoryPermission",
                object1.data!.viewLeadCategory.toString(),
              );
              Common.saveSharedPref(
                "cloudCallPermission",
                object1.data!.cloudCall.toString(),
              );
              Common.saveSharedPref(
                "createLeadCategory",
                object1.data!.createLeadCategory.toString(),
              );
              Common.saveSharedPref(
                "updateLeadCategory",
                object1.data!.updateLeadCategory.toString(),
              );
              Common.saveSharedPref(
                "deleteLeadCategory",
                object1.data!.deleteLeadCategory.toString(),
              );
              Common.saveSharedPref(
                "accessCallRecordingPermission",
                object1.data!.accessCallRecording.toString(),
              );
              Common.saveSharedPref(
                "createStaffPermission",
                object1.data!.createStaff.toString(),
              );
              Common.saveSharedPref(
                "viewStaffPermission",
                object1.data!.viewStaff.toString(),
              );
              Common.saveSharedPref(
                "updateStaffPermission",
                object1.data!.updateStaff.toString(),
              );
              Common.saveSharedPref(
                "deleteStaffPermission",
                object1.data!.deleteStaff.toString(),
              );
              Common.saveSharedPref(
                "viewStaffReportPermission",
                object1.data!.viewStaffReport.toString(),
              );
              Common.saveSharedPref(
                "createStaffDesignationPermission",
                object1.data!.viewStaffReport.toString(),
              );
              Common.saveSharedPref(
                "viewStaffDesignationPermission",
                object1.data!.viewStaffDesignation.toString(),
              );
              Common.saveSharedPref(
                "updateStaffDesignationPermission",
                object1.data!.updateStaffDesignation.toString(),
              );
              Common.saveSharedPref(
                "deleteStaffDesignationPermission",
                object1.data!.deleteStaffDesignation.toString(),
              );
              Common.saveSharedPref(
                "updateStaffPasswordPermission",
                object1.data!.updateStaffPassword.toString(),
              );
              Common.saveSharedPref(
                "officialWhatsApp",
                object1.data!.whatsappOfficial.toString(),
              );
              Common.saveSharedPref(
                "unofficialWhatsApp",
                object1.data!.whatsappUnofficial.toString(),
              );
              Common.saveSharedPref(
                "transferLeads",
                object1.data!.transferLead.toString(),
              );
              Common.saveSharedPref(
                "uploadCallLog",
                object1.data!.uploadCallLog.toString(),
              );
            }
            Common.saveSharedPref("sound", 'slow_spring_board');
            Common.saveSharedPref("token", object.data!.token.toString());
            Common.saveSharedPref(
              "name",
              object.data!.name.toString().toUpperCase(),
            );
            Common.saveSharedPref("userId", object.data!.userId.toString());
            Common.saveSharedPref("role", object.data!.role.toString());
            Common.saveSharedPref("roleId", object.data!.roleId.toString());
            Common.saveSharedPref(
              "multiBranch",
              object.data!.isMultiBranch.toString(),
            );
            // Common.saveSharedPref("callLogPermission", 'false');
            //  Common.saveSharedPref(
            //  "callLogPermission", 'true');

            if (object.status == true) {
              if (mounted) {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) =>
                        Dashboard(object.data!.token.toString()),
                  ),
                );
              }
            } else {}

            Common.toastMessaage(object.message, Colors.green);
          } else {
            setState(() {
              _loading = false;
              Common.toastMessaage(object.message, Colors.red);
            });
          }
        }
      } else {
        setState(() {
          _loading = false;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('No Network Found..Try Again Later..'),
              backgroundColor: Colors.redAccent,
              elevation: 10,
              behavior: SnackBarBehavior.floating,
              margin: EdgeInsets.all(10),
            ),
          );
        });
      }
      if (Platform.isAndroid) {
        _channel.setMethodCallHandler((call) async {
          if (call.method == 'setAsBackgroundService') {
            initService();
            FlutterBackgroundService().invoke('setAsBackground');
          }
        });
        Workmanager().initialize(callbackDispatcher, isInDebugMode: true);
      }
    } catch (e) {
      setState(() {
        timeOut = true;
      });
    }
    setState(() {
      _loading = false;
    });
  }

  void openPopupMenu() {
    final dynamic popupMenuState = popupMenuKey.currentState;
    popupMenuState?.showButtonMenu();
  }

  void _initAnimations() {
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    )..repeat(reverse: true);

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );

    _pulseAnimation = Tween<double>(begin: 0.98, end: 1.02).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _floatAnimation = Tween<double>(begin: -5, end: 5).animate(
      CurvedAnimation(parent: _floatController, curve: Curves.easeInOut),
    );

    _fadeController.forward();
  }

  @override
  void initState() {
    super.initState();
    _initAnimations();
    handleAsync();
    getData();
    HiveUtil.clearAllCallLogs();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _pulseController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  // ── UI helpers (maroon theme) ─────────────────────────────────
  OutlineInputBorder _fieldBorder(Color color, {double width = 1.5}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color, width: width),
    );
  }

  BoxDecoration _fieldShadowBox() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: AppColors.primaryColor.withOpacity(0.08),
          blurRadius: 20,
          offset: const Offset(0, 5),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    return result == true && timeOut == false
        ? Scaffold(
            backgroundColor: AppColors.screenBg,
            body: updatedata != null
                ? SafeArea(
                    child: Stack(
                      children: [
                        // Page background
                        Positioned.fill(
                          child: DecoratedBox(
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  // Colors.purple,
                                  AppColors.screenBg,
                                  AppColors.screenBg,
                                ],
                              ),
                            ),
                          ),
                        ),

                        // Wave background
                        Positioned.fill(
                          child: CustomPaint(painter: MaroonWavePainter()),
                        ),

                        // Floating circle
                        Positioned(
                          top: -50,
                          right: -30,
                          child: TweenAnimationBuilder(
                            tween: Tween<double>(begin: 0, end: 1),
                            duration: const Duration(seconds: 3),
                            curve: Curves.easeInOut,
                            builder: (context, double value, child) {
                              return Transform.translate(
                                offset: Offset(0, sin(value * pi * 2) * 10),
                                child: Container(
                                  width: 200,
                                  height: 200,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: lightMaroon.withOpacity(0.15),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        SingleChildScrollView(
                          physics: const BouncingScrollPhysics(),
                          child: Container(
                            width: double.infinity,
                            color: Colors.transparent,
                            child: Column(
                              children: [
                                // Container(
                                //   margin: const EdgeInsets.only(top: 50, right: 20),
                                //   child: Align(
                                //     alignment: Alignment.topRight,
                                //     child: updatedata!.data!.server!.length > 1
                                //         ? PopupMenuButton(
                                //             key: popupMenuKey,
                                //             child: const Icon(
                                //                 Icons.miscellaneous_services),
                                //             itemBuilder: (context) {
                                //               return updatedata!.data!.server!
                                //                   .map((data) {
                                //                 return PopupMenuItem<String>(
                                //                   value: data.url,
                                //                   child: Row(
                                //                     mainAxisAlignment:
                                //                         MainAxisAlignment
                                //                             .spaceBetween,
                                //                     children: [
                                //                       Text(data.name.toString()),
                                //                       if (selectedUrl == data.url)
                                //                         const Icon(
                                //                           Icons.check_circle,
                                //                           color: Colors.green,
                                //                           size: 20,
                                //                         )
                                //                     ],
                                //                   ),
                                //                 );
                                //               }).toList();
                                //             },
                                //             onSelected: (value) {
                                //               Common.saveSharedPref("url", value);
                                //               selectedUrl = value;
                                //               serverChoose = true;
                                //               setState(() {});
                                //             })
                                //         : const SizedBox(),
                                //   ),
                                // ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 24,
                                  ),
                                  child: Column(
                                    children: [
                                      const SizedBox(height: 20),

                                      // Floating logo (client logo slot):
                                      // put the logo at clientLogoAsset and
                                      // register it in pubspec.yaml.
                                      FadeTransition(
                                        opacity: _fadeAnimation,
                                        child: AnimatedBuilder(
                                          animation: _floatAnimation,
                                          builder: (context, child) {
                                            return Transform.translate(
                                              offset: Offset(
                                                0,
                                                _floatAnimation.value,
                                              ),
                                              child: ScaleTransition(
                                                scale: _pulseAnimation,
                                                child: Container(
                                                  padding: const EdgeInsets.all(
                                                    15,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: Colors.white,
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: primaryMaroon
                                                            .withOpacity(0.25),
                                                        blurRadius: 30,
                                                        offset: const Offset(
                                                          0,
                                                          15,
                                                        ),
                                                        spreadRadius: 8,
                                                      ),
                                                      BoxShadow(
                                                        color: lightMaroon
                                                            .withOpacity(0.15),
                                                        blurRadius: 50,
                                                        offset: const Offset(
                                                          0,
                                                          20,
                                                        ),
                                                        spreadRadius: 10,
                                                      ),
                                                    ],
                                                  ),
                                                  child: SizedBox(
                                                    width: 100,
                                                    height: 100,
                                                    child: Image.asset(
                                                      clientLogoAsset,
                                                      fit: BoxFit.contain,
                                                      alignment:
                                                          Alignment.center,
                                                      errorBuilder: (context, error, stackTrace) {
                                                        return Container(
                                                          width: 100,
                                                          height: 100,
                                                          decoration: BoxDecoration(
                                                            gradient: LinearGradient(
                                                              begin: Alignment
                                                                  .topLeft,
                                                              end: Alignment
                                                                  .bottomRight,
                                                              colors: [
                                                                gradientStart,
                                                                gradientEnd,
                                                              ],
                                                            ),
                                                            shape:
                                                                BoxShape.circle,
                                                          ),
                                                          child: const Center(
                                                            child: Text(
                                                              "Logo",
                                                              style: TextStyle(
                                                                color: Colors
                                                                    .white,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                              ),
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),

                                      const SizedBox(height: 10),

                                      // Welcome text
                                      const Text(
                                        "Welcome Back",
                                        style: TextStyle(
                                          fontSize: 28,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primaryColor,
                                          letterSpacing: -0.5,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      const Text(
                                        "Sign in to access your account",
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w400,
                                          color: AppColors.onSurfaceVariant,
                                        ),
                                      ),

                                      const SizedBox(height: 40),

                                      // Username field
                                      Container(
                                        decoration: _fieldShadowBox(),
                                        child: TextFormField(
                                          controller: username,
                                          cursorColor: AppColors.primaryColor,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            color: AppColors.onSurface,
                                          ),
                                          decoration: InputDecoration(
                                            hintText: 'Enter your username',
                                            hintStyle: const TextStyle(
                                              color: AppColors.disabledFg,
                                            ),
                                            prefixIcon: const Icon(
                                              Icons.person_outline_rounded,
                                              color: AppColors.primaryColor,
                                              size: 22,
                                            ),
                                            filled: true,
                                            fillColor: Colors.white,
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide.none,
                                            ),
                                            enabledBorder: _fieldBorder(
                                              AppColors.outline,
                                            ),
                                            focusedBorder: _fieldBorder(
                                              AppColors.primaryColor,
                                              width: 2,
                                            ),
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                  horizontal: 20,
                                                  vertical: 16,
                                                ),
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 18),

                                      // Password field
                                      Container(
                                        decoration: _fieldShadowBox(),
                                        child: TextFormField(
                                          obscureText: obSecure,
                                          controller: password,
                                          cursorColor: AppColors.primaryColor,
                                          style: const TextStyle(
                                            fontSize: 16,
                                            color: AppColors.onSurface,
                                          ),
                                          decoration: InputDecoration(
                                            hintText: 'Enter your password',
                                            hintStyle: const TextStyle(
                                              color: AppColors.disabledFg,
                                            ),
                                            prefixIcon: const Icon(
                                              Icons.lock_outline_rounded,
                                              color: AppColors.primaryColor,
                                              size: 22,
                                            ),
                                            suffixIcon: IconButton(
                                              onPressed: () {
                                                setState(() {
                                                  obSecure = !obSecure;
                                                });
                                              },
                                              icon: Icon(
                                                obSecure == true
                                                    ? Icons.visibility_outlined
                                                    : Icons
                                                          .visibility_off_outlined,
                                                color:
                                                    AppColors.onSurfaceVariant,
                                                size: 22,
                                              ),
                                            ),
                                            filled: true,
                                            fillColor: Colors.white,
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide.none,
                                            ),
                                            enabledBorder: _fieldBorder(
                                              AppColors.outline,
                                            ),
                                            focusedBorder: _fieldBorder(
                                              AppColors.primaryColor,
                                              width: 2,
                                            ),
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                  horizontal: 20,
                                                  vertical: 16,
                                                ),
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 25),
                                      // Container(
                                      //     width: double.infinity,
                                      //     height: 60,
                                      //     margin: const EdgeInsets.symmetric(
                                      //         horizontal: 20, vertical: 20),
                                      //     padding: const EdgeInsets.symmetric(
                                      //         horizontal: 15, vertical: 5),
                                      //     decoration: BoxDecoration(
                                      //         border: Border.all(color: Colors.white, width: 0),
                                      //         boxShadow: const [
                                      //           BoxShadow(
                                      //               color: Colors.grey,
                                      //               blurRadius: 5,
                                      //               offset: Offset(1, 1)),
                                      //         ],
                                      //         color: Colors.white,
                                      //         borderRadius:
                                      //             const BorderRadius.all(Radius.circular(10))),
                                      //     child: Row(
                                      //       mainAxisAlignment: MainAxisAlignment.start,
                                      //       children: [
                                      //         const Icon(Icons.email_outlined),
                                      //         Expanded(
                                      //           child: Container(
                                      //             margin: const EdgeInsets.only(left: 10),
                                      //             child: TextFormField(
                                      //               maxLines: 1,
                                      //               controller: username,
                                      //               decoration: const InputDecoration(
                                      //                 hintText: "Username",
                                      //                 border: InputBorder.none,
                                      //               ),
                                      //             ),
                                      //           ),
                                      //         ),
                                      //       ],
                                      //     )),
                                      // Container(
                                      //     width: double.infinity,
                                      //     height: 60,
                                      //     margin: const EdgeInsets.symmetric(
                                      //         horizontal: 20, vertical: 20),
                                      //     padding: const EdgeInsets.symmetric(
                                      //         horizontal: 15, vertical: 5),
                                      //     decoration: BoxDecoration(
                                      //         border: Border.all(color: Colors.white, width: 0),
                                      //         boxShadow: const [
                                      //           BoxShadow(
                                      //               color: Colors.grey,
                                      //               blurRadius: 5,
                                      //               offset: Offset(1, 1)),
                                      //         ],
                                      //         color: Colors.white,
                                      //         borderRadius:
                                      //             const BorderRadius.all(Radius.circular(10))),
                                      //     child: Row(
                                      //       mainAxisAlignment: MainAxisAlignment.start,
                                      //       children: [
                                      //         const Icon(Icons.password_outlined),
                                      //         Expanded(
                                      //           child: Container(
                                      //             margin: const EdgeInsets.only(left: 10),
                                      //             child: TextFormField(
                                      //               maxLines: 1,
                                      //               obscureText: true,
                                      //               controller: password,
                                      //               decoration: const InputDecoration(
                                      //                 hintText: "Password",
                                      //                 border: InputBorder.none,
                                      //               ),
                                      //             ),
                                      //           ),
                                      //         ),
                                      //       ],
                                      //     )),
                                      //  Container(
                                      //         child: Align(
                                      //           child: updatedata!.data!.server!
                                      //                       .length >
                                      //                   1
                                      //               ? PopupMenuButton(
                                      //                   key: popupMenuKey,
                                      //                   child: const Text(
                                      //                     "Select Server",
                                      //                     style: TextStyle(
                                      //                       fontWeight:
                                      //                           FontWeight.bold,
                                      //                       color: Colors.blue,
                                      //                     ),
                                      //                   ),
                                      //                   itemBuilder: (context) {
                                      //                     return updatedata!
                                      //                         .data!.server!
                                      //                         .map((data) {
                                      //                       return PopupMenuItem<
                                      //                           String>(
                                      //                         value: data.url,
                                      //                         child: Row(
                                      //                           mainAxisAlignment:
                                      //                               MainAxisAlignment
                                      //                                   .spaceBetween,
                                      //                           children: [
                                      //                             Text(data.name
                                      //                                 .toString()),
                                      //                             if (selectedUrl ==
                                      //                                 data.url)
                                      //                               const Icon(
                                      //                                 Icons
                                      //                                     .check_circle,
                                      //                                 color: Colors
                                      //                                     .green,
                                      //                                 size: 20,
                                      //                               )
                                      //                           ],
                                      //                         ),
                                      //                       );
                                      //                     }).toList();
                                      //                   },
                                      //                   onSelected: (value) {
                                      //                     Common.saveSharedPref(
                                      //                         "url", value);
                                      //                     selectedUrl = value;
                                      //                     serverChoose = true;
                                      //                     setState(() {});
                                      //                   },
                                      //                 )
                                      //               : const SizedBox(),
                                      //         ),
                                      //       ),
                                      const SizedBox(height: 10),

                                      // Login button
                                      InkWell(
                                        onTap: () async {
                                          FocusScope.of(context).unfocus();
                                          login();
                                        },
                                        child: Container(
                                          width: double.infinity,
                                          height: 55,
                                          decoration: BoxDecoration(
                                            gradient: AppColors.primaryGradient,
                                            borderRadius: BorderRadius.circular(
                                              16,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: AppColors.primaryColor
                                                    .withOpacity(0.35),
                                                blurRadius: 20,
                                                offset: const Offset(0, 8),
                                              ),
                                            ],
                                          ),
                                          child: Center(
                                            child: _loading == true
                                                ? const SizedBox(
                                                    height: 30,
                                                    width: 30,
                                                    child: CircularProgressIndicator(
                                                      strokeWidth: 3,
                                                      valueColor:
                                                          AlwaysStoppedAnimation<
                                                            Color
                                                          >(Colors.white),
                                                    ),
                                                  )
                                                : const Text(
                                                    "Login",
                                                    style: TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: Colors.white,
                                                      letterSpacing: 0.5,
                                                    ),
                                                  ),
                                          ),
                                        ),
                                      ),

                                      const SizedBox(height: 24),
                                      // InkWell(
                                      //   // onTap: () {
                                      //   //   if (serverChoose == true) {
                                      //   //     Navigator.push(
                                      //   //       context,
                                      //   //       MaterialPageRoute(
                                      //   //         builder: (context) =>
                                      //   //             const ForgotPassword(),
                                      //   //       ),
                                      //   //     );
                                      //   //   } else {
                                      //   //     Common.toastMessaage(
                                      //   //       'Choose a server',
                                      //   //       Colors.red,
                                      //   //     );
                                      //   //     openPopupMenu();
                                      //   //   }
                                      //   // },
                                      //   onTap: () {
                                      //     Navigator.push(
                                      //       context,
                                      //       MaterialPageRoute(
                                      //         builder: (context) =>
                                      //             const ForgotPassword(),
                                      //       ),
                                      //     );
                                      //   },
                                      //   child: Container(
                                      //     alignment: Alignment.center,
                                      //     padding: const EdgeInsets.symmetric(
                                      //       vertical: 4,
                                      //       horizontal: 8,
                                      //     ),
                                      //     child: const Text(
                                      //       "Forgot Password?",
                                      //       style: TextStyle(
                                      //         color: AppColors.primaryColor,
                                      //         fontWeight: FontWeight.w600,
                                      //         fontSize: 15,
                                      //       ),
                                      //     ),
                                      //     // child: Column(
                                      //     //   crossAxisAlignment:
                                      //     //       CrossAxisAlignment.start,
                                      //     //   children: [
                                      //     //     Container(
                                      //     //       alignment: Alignment.center,
                                      //     //       child: Text(
                                      //     //         "Forgot Password?",
                                      //     //         style: TextStyle(
                                      //     //           color: textColor,
                                      //     //           fontWeight: FontWeight.bold,
                                      //     //         ),
                                      //     //       ),
                                      //     //     ),
                                      //     //     Container(
                                      //     //       child: Align(
                                      //     //         child: updatedata!.data!.server!
                                      //     //                     .length >
                                      //     //                 1
                                      //     //             ? PopupMenuButton(
                                      //     //                 key: popupMenuKey,
                                      //     //                 child: Text(
                                      //     //                   "Select Server",
                                      //     //                   style: TextStyle(
                                      //     //                     fontWeight:
                                      //     //                         FontWeight.bold,
                                      //     //                     color: Colors.blue,
                                      //     //                   ),
                                      //     //                 ),
                                      //     //                 itemBuilder: (context) {
                                      //     //                   return updatedata!
                                      //     //                       .data!.server!
                                      //     //                       .map((data) {
                                      //     //                     return PopupMenuItem<
                                      //     //                         String>(
                                      //     //                       value: data.url,
                                      //     //                       child: Row(
                                      //     //                         mainAxisAlignment:
                                      //     //                             MainAxisAlignment
                                      //     //                                 .spaceBetween,
                                      //     //                         children: [
                                      //     //                           Text(data.name
                                      //     //                               .toString()),
                                      //     //                           if (selectedUrl ==
                                      //     //                               data.url)
                                      //     //                             const Icon(
                                      //     //                               Icons
                                      //     //                                   .check_circle,
                                      //     //                               color: Colors
                                      //     //                                   .green,
                                      //     //                               size: 20,
                                      //     //                             )
                                      //     //                         ],
                                      //     //                       ),
                                      //     //                     );
                                      //     //                   }).toList();
                                      //     //                 },
                                      //     //                 onSelected: (value) {
                                      //     //                   Common.saveSharedPref(
                                      //     //                       "url", value);
                                      //     //                   selectedUrl = value;
                                      //     //                   serverChoose = true;
                                      //     //                   setState(() {});
                                      //     //                 },
                                      //     //               )
                                      //     //             : const SizedBox(),
                                      //     //       ),
                                      //     //     ),
                                      //     //   ],
                                      //     // ),
                                      //   ),
                                      // ),
                                      const SizedBox(height: 20),
                                      // ElevatedButton(
                                      //   onPressed: () async {
                                      //     Navigator.of(context).pushAndRemoveUntil(
                                      //         MaterialPageRoute(
                                      //             builder: (context) => CreditHomePageView()),
                                      //             (Route<dynamic> route) => false);
                                      //
                                      //     // Navigator.of(context).pushAndRemoveUntil(
                                      //     //     MaterialPageRoute(builder: (context) => Dashboard()),
                                      //     //         (Route<dynamic> route) => false);
                                      //   },
                                      //   style: ElevatedButton.styleFrom(
                                      //       onPrimary: Colors.orangeAccent,
                                      //       shadowColor: Colors.orange,
                                      //       elevation: 15,
                                      //       padding: EdgeInsets.zero,
                                      //       shape: RoundedRectangleBorder(
                                      //           borderRadius: BorderRadius.circular(15))),
                                      //   child: Ink(
                                      //     decoration: BoxDecoration(
                                      //         gradient: const LinearGradient(colors: [
                                      //           Colors.orangeAccent,
                                      //           Colors.orange
                                      //         ]),
                                      //         borderRadius: BorderRadius.circular(15)),
                                      //     child: Container(
                                      //       width: 200,
                                      //       height: 50,
                                      //       alignment: Alignment.center,
                                      //       child: _loading == true
                                      //           ? Center(
                                      //         child: CircularProgressIndicator(
                                      //           color: Colors.white,
                                      //         ),
                                      //       )
                                      //           : const Text(
                                      //         'credit',
                                      //         style: TextStyle(
                                      //           fontSize: 20,
                                      //           color: Colors.white,
                                      //         ),
                                      //       ),
                                      //     ),
                                      //   ),
                                      // ),
                                      // const SizedBox(
                                      //   height: 20,
                                      // ),
                                      // ElevatedButton(
                                      //   onPressed: () async {
                                      //     Navigator.of(context).pushAndRemoveUntil(
                                      //         MaterialPageRoute(
                                      //             builder: (context) => InsuranceHomePageView()),
                                      //             (Route<dynamic> route) => false);
                                      //
                                      //     // Navigator.of(context).pushAndRemoveUntil(
                                      //     //     MaterialPageRoute(builder: (context) => Dashboard()),
                                      //     //         (Route<dynamic> route) => false);
                                      //   },
                                      //   style: ElevatedButton.styleFrom(
                                      //       onPrimary: Colors.orangeAccent,
                                      //       shadowColor: Colors.orange,
                                      //       elevation: 15,
                                      //       padding: EdgeInsets.zero,
                                      //       shape: RoundedRectangleBorder(
                                      //           borderRadius: BorderRadius.circular(15))),
                                      //   child: Ink(
                                      //     decoration: BoxDecoration(
                                      //         gradient: const LinearGradient(colors: [
                                      //           Colors.orangeAccent,
                                      //           Colors.orange
                                      //         ]),
                                      //         borderRadius: BorderRadius.circular(15)),
                                      //     child: Container(
                                      //       width: 200,
                                      //       height: 50,
                                      //       alignment: Alignment.center,
                                      //       child: _loading == true
                                      //           ? Center(
                                      //         child: CircularProgressIndicator(
                                      //           color: Colors.white,
                                      //         ),
                                      //       )
                                      //           : const Text(
                                      //         'Insurance',
                                      //         style: TextStyle(
                                      //           fontSize: 20,
                                      //           color: Colors.white,
                                      //         ),
                                      //       ),
                                      //     ),
                                      //   ),
                                      // ),
                                      // const SizedBox(
                                      //   height: 20,
                                      // ),
                                      // ElevatedButton(
                                      //   onPressed: () async {
                                      //     Navigator.of(context).pushAndRemoveUntil(
                                      //         MaterialPageRoute(
                                      //             builder: (context) => ReminderManagementHomePageView()),
                                      //             (Route<dynamic> route) => false);
                                      //
                                      //     // Navigator.of(context).pushAndRemoveUntil(
                                      //     //     MaterialPageRoute(builder: (context) => Dashboard()),
                                      //     //         (Route<dynamic> route) => false);
                                      //   },
                                      //   style: ElevatedButton.styleFrom(
                                      //       onPrimary: Colors.orangeAccent,
                                      //       shadowColor: Colors.orange,
                                      //       elevation: 15,
                                      //       padding: EdgeInsets.zero,
                                      //       shape: RoundedRectangleBorder(
                                      //           borderRadius: BorderRadius.circular(15))),
                                      //   child: Ink(
                                      //     decoration: BoxDecoration(
                                      //         gradient: const LinearGradient(colors: [
                                      //           Colors.orangeAccent,
                                      //           Colors.orange
                                      //         ]),
                                      //         borderRadius: BorderRadius.circular(15)),
                                      //     child: Container(
                                      //       width: 200,
                                      //       height: 50,
                                      //       alignment: Alignment.center,
                                      //       child: _loading == true
                                      //           ? Center(
                                      //         child: CircularProgressIndicator(
                                      //           color: Colors.white,
                                      //         ),
                                      //       )
                                      //           : const Text(
                                      //         'Reminder System',
                                      //         style: TextStyle(
                                      //           fontSize: 20,
                                      //           color: Colors.white,
                                      //         ),
                                      //       ),
                                      //     ),
                                      //   ),
                                      // ),
                                      // const SizedBox(
                                      //   height: 20,
                                      // ),
                                      // Padding(
                                      //   padding: EdgeInsets.fromLTRB(
                                      //       SizeConfig.screenWidth!/20.55,
                                      //       SizeConfig.screenHeight!/136.6,
                                      //       SizeConfig.screenWidth!/20.55,
                                      //       0
                                      //   ),
                                      //   child: Row(
                                      //     mainAxisAlignment: MainAxisAlignment.center,
                                      //     children: [
                                      //       Text("Don't have an account?", style: TextStyle(color: texthint),),
                                      //       GestureDetector(
                                      //         onTap: (){
                                      //           // Navigator.push(context, MaterialPageRoute(builder: (context) => Register()));
                                      //         },
                                      //         child: Text(
                                      //           "Register",
                                      //           style: TextStyle(
                                      //               color: buttonColor,
                                      //               fontWeight: FontWeight.w600,
                                      //               fontSize: SizeConfig.screenHeight!/45.54          /// 15
                                      //           ),
                                      //         ),
                                      //       )
                                      //     ],
                                      //   ),
                                      // ),
                                      // const SizedBox(
                                      //   height: 10,
                                      // ),
                                      const SizedBox(height: 30),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : const SizedBox(),
          )
        : Scaffold(
            backgroundColor: AppColors.screenBg,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 220,
                      height: 220,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primaryContainer,
                      ),
                      child: Icon(
                        timeOut == true
                            ? Icons.timer_off_rounded
                            : Icons.wifi_off_rounded,
                        size: 80,
                        color: AppColors.secondaryColor,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      timeOut == true
                          ? "Connection Timeout"
                          : "No Internet Connection",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      timeOut == true
                          ? "Unable to reach the server. Please try again."
                          : "Please check your internet connection and try again.",
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 15,
                        color: AppColors.onSurfaceVariant,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 32),
                    InkWell(
                      onTap: () {
                        getData();
                      },
                      child: Container(
                        width: 160,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.buttonPrimaryBg,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryColor.withOpacity(0.3),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Text(
                            'Try Again',
                            style: TextStyle(
                              color: AppColors.buttonPrimaryFg,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
  }

  // Future<dynamic> staffDialog(BuildContext context) {
  //   return showDialog(
  //     context: context,
  //     builder: (context) {
  //       return StatefulBuilder(builder: (context, setState) {
  //         return AlertDialog(
  //             title: const Center(child: Text("Choose Server")),
  //             content: SizedBox(
  //               height: updatedata!.data!.server!.length * 50,
  //               width: MediaQuery.of(context).size.width * .2,
  //               child: ListView.builder(
  //                 itemCount: updatedata!.data!.server!.length,
  //                 physics: const ScrollPhysics(),
  //                 shrinkWrap: true,
  //                 itemBuilder: (context, index) {
  //                   return ListTile(
  //                       onTap: () {
  //                         Common.saveSharedPref(
  //                             "url", updatedata!.data!.server![index].url!);
  //                         serverChoose = true;
  //                         setState(() {});
  //                         if (context.mounted) {
  //                           Navigator.pop(context);
  //                         }
  //                       },
  //                       title: Text(updatedata!.data!.server![index].name!));
  //                 },
  //               ),
  //             ));
  //       });
  //     },
  //   );
  // }
}

// Custom painter for maroon wave background
class MaroonWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primaryContainer.withOpacity(0.8)
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(0, size.height * 0.3)
      ..quadraticBezierTo(
        size.width * 0.25,
        size.height * 0.2,
        size.width * 0.5,
        size.height * 0.3,
      )
      ..quadraticBezierTo(
        size.width * 0.75,
        size.height * 0.4,
        size.width,
        size.height * 0.25,
      )
      ..lineTo(size.width, 0)
      ..lineTo(0, 0)
      ..close();

    canvas.drawPath(path, paint);

    // Draw second wave with lighter maroon
    final paint2 = Paint()
      ..color = AppColors.secondaryContainer.withOpacity(0.6)
      ..style = PaintingStyle.fill;

    final path2 = Path()
      ..moveTo(0, size.height * 0.4)
      ..quadraticBezierTo(
        size.width * 0.3,
        size.height * 0.25,
        size.width * 0.6,
        size.height * 0.4,
      )
      ..quadraticBezierTo(
        size.width * 0.8,
        size.height * 0.5,
        size.width,
        size.height * 0.35,
      )
      ..lineTo(size.width, 0)
      ..lineTo(0, 0)
      ..close();

    canvas.drawPath(path2, paint2);

    // Add maroon dots for decoration
    final dotPaint = Paint()
      ..color = AppColors.primaryLight.withOpacity(0.1)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(size.width * 0.8, size.height * 0.7),
      30,
      dotPaint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.1, size.height * 0.8),
      50,
      dotPaint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.9, size.height * 0.2),
      20,
      dotPaint,
    );

    // Add sparkles
    final sparklePaint = Paint()
      ..color = AppColors.secondaryColor.withOpacity(0.25)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 5; i++) {
      double x = size.width * (0.1 + i * 0.2);
      double y = size.height * (0.1 + sin(i * 1.5) * 0.1);
      canvas.drawCircle(Offset(x, y), 3, sparklePaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1).toLowerCase()}";
  }
}
