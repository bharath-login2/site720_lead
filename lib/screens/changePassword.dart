// import 'package:login2/screens/authentication/login.dart';
// import '../../core/common.dart';
// import '../../models/userChangePassword.dart';
// import '../../service/service.dart';
// import 'package:flutter/material.dart';
// import '../models/removeUserModel.dart';
// import '../widgets/inputTextFeildWidget.dart';
// import 'package:login2/core/theme/app_colors.dart';

// class UserChangePassword extends StatefulWidget {
//   String? token;
//   UserChangePassword(this.token, {super.key});

//   @override
//   _UserChangePasswordState createState() => _UserChangePasswordState();
// }

// class _UserChangePasswordState extends State<UserChangePassword> {
//   TextEditingController newPassword = TextEditingController();
//   TextEditingController confirmPass = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey.shade200,
//       appBar: PreferredSize(
//         preferredSize: Size.fromHeight(
//           MediaQuery.of(context).size.height * 0.08,
//         ),
//         child: Container(
//           padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
//           decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
//           child: Padding(
//             padding: const EdgeInsets.only(
//               left: 10.0,
//               top: 10.0,
//               bottom: 10.0,
//               right: 10,
//             ),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     InkWell(
//                       onTap: () {
//                         Navigator.pop(context);
//                       },
//                       child: Container(
//                         height: 25,
//                         width: 25,
//                         decoration: BoxDecoration(
//                           border: Border.all(color: Colors.white),
//                           shape: BoxShape.circle,
//                         ),
//                         child: const Icon(
//                           Icons.arrow_back_ios_outlined,
//                           color: Colors.white,
//                           size: 16,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(width: 25),
//                     const Text(
//                       'Change Password',
//                       style: TextStyle(color: Colors.white, fontSize: 18),
//                     ),
//                   ],
//                 ),
//                 PopupMenuButton(
//                   child: const Padding(
//                     padding: EdgeInsets.all(8.0),
//                     child: Icon(Icons.more_vert, color: Colors.white),
//                   ),
//                   itemBuilder: (context) {
//                     return [
//                       const PopupMenuItem<int>(
//                         value: 0,
//                         child: Row(children: [Text('Remove User')]),
//                       ),
//                     ];
//                   },
//                   onSelected: (value) {
//                     if (value == 0) {}
//                     showDialog(
//                       context: context,
//                       builder: (BuildContext ctx) {
//                         return AlertDialog(
//                           title: const Text('Please Confirm'),
//                           content: const Text('Are you sure to Remove?'),
//                           actions: [
//                             TextButton(
//                               onPressed: () {
//                                 Navigator.of(context).pop();
//                               },
//                               child: const Text('No'),
//                             ),
//                             TextButton(
//                               onPressed: () async {
//                                 RemoveUserModel object =
//                                     await HttpService.removeUser(widget.token);
//                                 if (object.data == true) {
//                                   Common.clearSharedPref();
//                                   Navigator.of(context).pushAndRemoveUntil(
//                                     MaterialPageRoute(
//                                       builder: (context) => const Login(),
//                                     ),
//                                     (Route<dynamic> route) => false,
//                                   );
//                                 }
//                               },
//                               child: const Text('Yes'),
//                             ),
//                           ],
//                         );
//                       },
//                     );
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           children: [
//             const SizedBox(height: 20),
//             Padding(
//               padding: const EdgeInsets.only(left: 15, right: 15),
//               child: InputTextField(
//                 hintText: 'New Password',
//                 hintTextColor: Colors.white,
//                 backgroundColor: Colors.white,
//                 controller: newPassword,
//                 width: 1,
//                 iconData: Icons.lock,
//                 obscureText: true,
//               ),
//             ),
//             const SizedBox(height: 20),
//             Padding(
//               padding: const EdgeInsets.only(left: 15, right: 15),
//               child: InputTextField(
//                 hintText: 'Confirm Password',
//                 hintTextColor: Colors.white,
//                 backgroundColor: Colors.white,
//                 controller: confirmPass,
//                 width: 1,
//                 iconData: Icons.lock,
//                 obscureText: true,
//               ),
//             ),
//             // Padding(
//             //   padding: const EdgeInsets.only(left: 20, right: 20,top: 10),
//             //   child: TextFormField(
//             //     controller: newPassword,
//             //     obscureText: true,
//             //     style: const TextStyle(
//             //       color: Colors.black,
//             //     ),
//             //     validator: (value) {
//             //       if (value!.isEmpty) return "New Password";
//             //       return null;
//             //     },
//             //     keyboardType: TextInputType.name,
//             //     decoration: InputDecoration(
//             //         filled: true,
//             //         //<-- SEE HERE
//             //         fillColor: Colors.white,
//             //         prefixIcon: FittedBox(
//             //           fit: BoxFit.fill,
//             //           child: Row(
//             //             children: [
//             //               Container(
//             //                 decoration: const BoxDecoration(
//             //                   color: Color(0xFF2a86c9),
//             //                   borderRadius: BorderRadius.only(
//             //                     topLeft: Radius.circular(40),
//             //                     bottomLeft: Radius.circular(40),
//             //                   ),
//             //                 ),
//             //                 width: 10,
//             //                 height: 50,
//             //               ),
//             //               const SizedBox(
//             //                 width: 10,
//             //               ),
//             //               const Icon(
//             //                 Icons.arrow_right,
//             //                 color: Colors.grey,
//             //               ),
//             //               const SizedBox(
//             //                 width: 10,
//             //               ),
//             //             ],
//             //           ),
//             //         ),
//             //         counterText: "",
//             //         hintText: "New Password",
//             //         isDense: true,
//             //         border: OutlineInputBorder(
//             //             borderSide: BorderSide(color: Colors.purple.shade100),
//             //             borderRadius: BorderRadius.circular(10))),
//             //   ),
//             // ),
//             // const SizedBox(
//             //   height: 10,
//             // ),
//             // Padding(
//             //   padding: const EdgeInsets.only(left: 20, right: 20),
//             //   child: TextFormField(
//             //     controller: confirmPass,
//             //     obscureText: true,
//             //     style: const TextStyle(
//             //       color: Colors.black,
//             //     ),
//             //     validator: (value) {
//             //       if (value!.isEmpty) return "Confirm Password";
//             //       return null;
//             //     },
//             //     keyboardType: TextInputType.name,
//             //     decoration: InputDecoration(
//             //         filled: true,
//             //         //<-- SEE HERE
//             //         fillColor: Colors.white,
//             //         prefixIcon: FittedBox(
//             //           fit: BoxFit.fill,
//             //           child: Row(
//             //             children: [
//             //               Container(
//             //                 decoration: const BoxDecoration(
//             //                   color: Color(0xFF2a86c9),
//             //                   borderRadius: BorderRadius.only(
//             //                     topLeft: Radius.circular(40),
//             //                     bottomLeft: Radius.circular(40),
//             //                   ),
//             //                 ),
//             //                 width: 10,
//             //                 height: 50,
//             //               ),
//             //               const SizedBox(
//             //                 width: 10,
//             //               ),
//             //               const Icon(
//             //                 Icons.arrow_right,
//             //                 color: Colors.grey,
//             //               ),
//             //               const SizedBox(
//             //                 width: 10,
//             //               ),
//             //             ],
//             //           ),
//             //         ),
//             //         counterText: "",
//             //         hintText: "Confirm Password",
//             //         isDense: true,
//             //         border: OutlineInputBorder(
//             //             borderSide: BorderSide(color: Colors.purple.shade100),
//             //             borderRadius: BorderRadius.circular(10))),
//             //   ),
//             // ),
//             const SizedBox(height: 20),

//             InkWell(
//               onTap: () async {
//                 if (newPassword.text.isEmpty) {
//                   Common.toastMessaage(
//                     'New Password cannot be empty',
//                     Colors.red,
//                   );
//                 } else if (newPassword.text != confirmPass.text) {
//                   Common.toastMessaage('Password not match', Colors.red);
//                 } else {
//                   Common.showProgressDialog(context, "Loading..");
//                   UserChangePasswordModel object =
//                       await HttpService.changeUserPassword(
//                         widget.token,
//                         newPassword.text,
//                       );
//                   if (object.data == true) {
//                     Common.toastMessaage(object.message, Colors.green);
//                     if (context.mounted) {
//                       Navigator.pop(context);
//                       Navigator.pop(context);
//                     }
//                   } else {
//                     Common.toastMessaage(object.message, Colors.red);
//                     if (context.mounted) {
//                       Navigator.pop(context);
//                     }
//                   }
//                 }
//               },
//               child: Container(
//                 width: MediaQuery.of(context).size.width * 0.45,
//                 height: 40,
//                 decoration: BoxDecoration(
//                   color: Colors.black,
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: const Center(
//                   child: Text(
//                     'Submit',
//                     style: TextStyle(
//                       fontSize: 18,
//                       color: Colors.white,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }
// }
///ABOVE IS OLD CODE
import 'package:login2/screens/authentication/login.dart';
import '../../core/common.dart';
import '../../models/userChangePassword.dart';
import '../../service/service.dart';
import 'package:flutter/material.dart';
import '../models/removeUserModel.dart';
import '../widgets/inputTextFeildWidget.dart';
import 'package:login2/core/theme/app_colors.dart';

class UserChangePassword extends StatefulWidget {
  String? token;
  UserChangePassword(this.token, {super.key});

  @override
  _UserChangePasswordState createState() => _UserChangePasswordState();
}

class _UserChangePasswordState extends State<UserChangePassword> {
  TextEditingController newPassword = TextEditingController();
  TextEditingController confirmPass = TextEditingController();

  InputDecoration _passwordFieldDecoration({
    required String label,
    required IconData prefixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: label,
      hintStyle: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: AppColors.onSurfaceVariant,
      ),
      labelStyle: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: AppColors.onSurfaceVariant,
      ),
      floatingLabelStyle: const TextStyle(
        fontSize: 12.5,
        fontWeight: FontWeight.w600,
        color: AppColors.primaryColor,
      ),
      filled: true,
      fillColor: AppColors.screenBg,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      prefixIcon: Icon(prefixIcon, size: 19, color: AppColors.secondaryColor),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.outlineVariant),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBg,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(
          MediaQuery.of(context).size.height * 0.08,
        ),
        child: Container(
          padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
          decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
          child: Padding(
            padding: const EdgeInsets.only(
              left: 10.0,
              top: 10.0,
              bottom: 10.0,
              right: 10,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                        height: 28,
                        width: 28,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.14),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.35),
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 15,
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Text(
                      'Change Password',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                PopupMenuButton<int>(
                  color: Colors.white,
                  surfaceTintColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: AppColors.outlineVariant),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Icon(Icons.more_vert, color: Colors.white, size: 22),
                  ),
                  itemBuilder: (context) {
                    return [
                      PopupMenuItem<int>(
                        value: 0,
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: AppColors.error.withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(7),
                              ),
                              child: const Icon(
                                Icons.person_remove_outlined,
                                size: 16,
                                color: AppColors.error,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Text(
                              'Remove User',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: AppColors.error,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ];
                  },
                  onSelected: (value) {
                    if (value == 0) {}
                    showDialog(
                      context: context,
                      builder: (BuildContext ctx) {
                        return AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          title: const Text(
                            'Please Confirm',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          content: const Text('Are you sure to Remove?'),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(ctx).pop();
                              },
                              child: const Text(
                                'No',
                                style: TextStyle(
                                  color: AppColors.onSurfaceVariant,
                                ),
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
                                RemoveUserModel object =
                                    await HttpService.removeUser(widget.token);
                                if (object.data == true) {
                                  Common.clearSharedPref();
                                  Navigator.of(context).pushAndRemoveUntil(
                                    MaterialPageRoute(
                                      builder: (context) => const Login(),
                                    ),
                                    (Route<dynamic> route) => false,
                                  );
                                }
                              },
                              child: const Text('Yes'),
                            ),
                          ],
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12, 14, 12, 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // PASSWORD FORM CARD
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppColors.outlineVariant.withValues(alpha: 0.8),
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryColor.withValues(alpha: 0.04),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(7),
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: const Icon(
                          Icons.lock_reset_rounded,
                          size: 18,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'Update Account Password',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: newPassword,
                    obscureText: true,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.onSurface,
                    ),
                    decoration: _passwordFieldDecoration(
                      label: 'New Password',
                      prefixIcon: Icons.lock_outline,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: confirmPass,
                    obscureText: true,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.onSurface,
                    ),
                    decoration: _passwordFieldDecoration(
                      label: 'Confirm Password',
                      prefixIcon: Icons.lock_outline,
                    ),
                  ),
                ],
              ),
            ),
            // Padding(
            //   padding: const EdgeInsets.only(left: 20, right: 20,top: 10),
            //   child: TextFormField(
            //     controller: newPassword,
            //     obscureText: true,
            //     style: const TextStyle(
            //       color: Colors.black,
            //     ),
            //     validator: (value) {
            //       if (value!.isEmpty) return "New Password";
            //       return null;
            //     },
            //     keyboardType: TextInputType.name,
            //     decoration: InputDecoration(
            //         filled: true,
            //         //<-- SEE HERE
            //         fillColor: Colors.white,
            //         prefixIcon: FittedBox(
            //           fit: BoxFit.fill,
            //           child: Row(
            //             children: [
            //               Container(
            //                 decoration: const BoxDecoration(
            //                   color: Color(0xFF2a86c9),
            //                   borderRadius: BorderRadius.only(
            //                     topLeft: Radius.circular(40),
            //                     bottomLeft: Radius.circular(40),
            //                   ),
            //                 ),
            //                 width: 10,
            //                 height: 50,
            //               ),
            //               const SizedBox(
            //                 width: 10,
            //               ),
            //               const Icon(
            //                 Icons.arrow_right,
            //                 color: Colors.grey,
            //               ),
            //               const SizedBox(
            //                 width: 10,
            //               ),
            //             ],
            //           ),
            //         ),
            //         counterText: "",
            //         hintText: "New Password",
            //         isDense: true,
            //         border: OutlineInputBorder(
            //             borderSide: BorderSide(color: Colors.purple.shade100),
            //             borderRadius: BorderRadius.circular(10))),
            //   ),
            // ),
            // const SizedBox(
            //   height: 10,
            // ),
            // Padding(
            //   padding: const EdgeInsets.only(left: 20, right: 20),
            //   child: TextFormField(
            //     controller: confirmPass,
            //     obscureText: true,
            //     style: const TextStyle(
            //       color: Colors.black,
            //     ),
            //     validator: (value) {
            //       if (value!.isEmpty) return "Confirm Password";
            //       return null;
            //     },
            //     keyboardType: TextInputType.name,
            //     decoration: InputDecoration(
            //         filled: true,
            //         //<-- SEE HERE
            //         fillColor: Colors.white,
            //         prefixIcon: FittedBox(
            //           fit: BoxFit.fill,
            //           child: Row(
            //             children: [
            //               Container(
            //                 decoration: const BoxDecoration(
            //                   color: Color(0xFF2a86c9),
            //                   borderRadius: BorderRadius.only(
            //                     topLeft: Radius.circular(40),
            //                     bottomLeft: Radius.circular(40),
            //                   ),
            //                 ),
            //                 width: 10,
            //                 height: 50,
            //               ),
            //               const SizedBox(
            //                 width: 10,
            //               ),
            //               const Icon(
            //                 Icons.arrow_right,
            //                 color: Colors.grey,
            //               ),
            //               const SizedBox(
            //                 width: 10,
            //               ),
            //             ],
            //           ),
            //         ),
            //         counterText: "",
            //         hintText: "Confirm Password",
            //         isDense: true,
            //         border: OutlineInputBorder(
            //             borderSide: BorderSide(color: Colors.purple.shade100),
            //             borderRadius: BorderRadius.circular(10))),
            //   ),
            // ),
            const SizedBox(height: 18),

            // SUBMIT BUTTON
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.buttonPrimaryBg,
                  foregroundColor: AppColors.buttonPrimaryFg,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () async {
                  if (newPassword.text.isEmpty) {
                    Common.toastMessaage(
                      'New Password cannot be empty',
                      Colors.red,
                    );
                  } else if (newPassword.text != confirmPass.text) {
                    Common.toastMessaage('Password not match', Colors.red);
                  } else {
                    Common.showProgressDialog(context, "Loading..");
                    UserChangePasswordModel object =
                        await HttpService.changeUserPassword(
                          widget.token,
                          newPassword.text,
                        );
                    if (object.data == true) {
                      Common.toastMessaage(object.message, Colors.green);
                      if (context.mounted) {
                        Navigator.pop(context);
                        Navigator.pop(context);
                      }
                    } else {
                      Common.toastMessaage(object.message, Colors.red);
                      if (context.mounted) {
                        Navigator.pop(context);
                      }
                    }
                  }
                },
                child: const Text(
                  'Submit',
                  style: TextStyle(
                    fontSize: 15.5,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
