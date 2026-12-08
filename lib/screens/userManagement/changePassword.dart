// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:login2/core/theme/app_colors.dart';
// import '../../core/common.dart';
// import '../../models/userManagement/changePasswordModel.dart';
// import '../../service/service.dart';
// import 'package:flutter/material.dart';

// // ignore: must_be_immutable
// class ChangePassword extends StatefulWidget {
//   String token;
//   String staffId;

//   ChangePassword(this.token, this.staffId, {super.key});

//   @override
//   State<ChangePassword> createState() => _ChangePasswordState();
// }

// class _ChangePasswordState extends State<ChangePassword> {
//   TextEditingController newPassword = TextEditingController();
//   TextEditingController confirmPassword = TextEditingController();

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
//                         Navigator.of(context).pop();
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
//               ],
//             ),
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             const SizedBox(height: 30),
//             Padding(
//               padding: const EdgeInsets.only(left: 10, right: 10),
//               child: TextFormField(
//                 obscureText: true,
//                 controller: newPassword,
//                 decoration: const InputDecoration(
//                   contentPadding: EdgeInsets.only(
//                     left: 10,
//                     top: 10,
//                     bottom: 10,
//                   ),
//                   labelText: 'New Password',
//                   fillColor: Colors.white,
//                   filled: true,
//                   prefixIcon: Icon(Icons.lock, color: Colors.grey),
//                   border: OutlineInputBorder(),
//                   focusedBorder: OutlineInputBorder(
//                     borderSide: BorderSide(color: Colors.grey),
//                   ),
//                   labelStyle: TextStyle(color: Colors.grey),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 15),
//             Padding(
//               padding: const EdgeInsets.only(left: 10, right: 10),
//               child: TextFormField(
//                 obscureText: true,
//                 controller: confirmPassword,
//                 decoration: const InputDecoration(
//                   contentPadding: EdgeInsets.only(
//                     left: 10,
//                     top: 10,
//                     bottom: 10,
//                   ),
//                   labelText: 'Confirm Password',
//                   fillColor: Colors.white,
//                   filled: true,
//                   prefixIcon: Icon(Icons.lock, color: Colors.grey),
//                   border: OutlineInputBorder(),
//                   focusedBorder: OutlineInputBorder(
//                     borderSide: BorderSide(color: Colors.grey),
//                   ),
//                   labelStyle: TextStyle(color: Colors.grey),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 20),
//             InkWell(
//               onTap: () async {
//                 final connectivityResult = await (Connectivity()
//                     .checkConnectivity());
//                 if (connectivityResult == ConnectivityResult.mobile ||
//                     connectivityResult == ConnectivityResult.wifi) {
//                   if (newPassword.text.isEmpty) {
//                     Common.toastMessaage('Enter New Password', Colors.red);
//                   } else if (newPassword.text != confirmPassword.text) {
//                     Common.toastMessaage('Password does not match', Colors.red);
//                   } else {
//                     if (mounted) {
//                       Common.showProgressDialog(context, "Loading..");
//                     }
//                     ChangePasswordModel changePassword =
//                         await HttpService.changePassword(
//                           widget.token,
//                           confirmPassword.text,
//                           widget.staffId,
//                         );
//                     if (changePassword.data == true) {
//                       Common.toastMessaage(
//                         changePassword.message,
//                         Colors.green,
//                       );
//                       if (context.mounted) {
//                         Navigator.pop(context);
//                         Navigator.pop(context);
//                       }
//                     } else {
//                       Common.toastMessaage(
//                         changePassword.message,
//                         Colors.green,
//                       );
//                       if (context.mounted) {
//                         Navigator.pop(context, true);
//                       }
//                     }
//                   }
//                 } else {
//                   setState(() {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       const SnackBar(
//                         content: Text('No Network Found..Try Again Later..'),
//                         backgroundColor: Colors.redAccent,
//                         elevation: 10,
//                         behavior: SnackBarBehavior.floating,
//                         margin: EdgeInsets.all(10),
//                       ),
//                     );
//                   });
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
//           ],
//         ),
//       ),
//     );
//   }
// }
///above code is commented
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:login2/core/theme/app_colors.dart';
import '../../core/common.dart';
import '../../models/userManagement/changePasswordModel.dart';
import '../../service/service.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class ChangePassword extends StatefulWidget {
  String token;
  String staffId;

  ChangePassword(this.token, this.staffId, {super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  TextEditingController newPassword = TextEditingController();
  TextEditingController confirmPassword = TextEditingController();
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  InputDecoration _fieldDecoration({
    required String label,
    required bool obscure,
    required VoidCallback onToggle,
  }) {
    return InputDecoration(
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      labelText: label,
      floatingLabelBehavior: FloatingLabelBehavior.always,
      hintText: '••••••••',
      hintStyle: const TextStyle(
        fontSize: 13.5,
        color: AppColors.onSurfaceVariant,
      ),
      fillColor: AppColors.screenBg,
      filled: true,
      prefixIcon: const Icon(
        Icons.lock_outline_rounded,
        size: 19,
        color: AppColors.secondaryColor,
      ),
      suffixIcon: IconButton(
        icon: Icon(
          obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
          size: 19,
          color: AppColors.onSurfaceVariant,
        ),
        onPressed: onToggle,
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(11),
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(11)),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.4),
        borderRadius: BorderRadius.circular(11),
      ),
      labelStyle: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.onSurfaceVariant,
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
                        Navigator.of(context).pop();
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
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(12, 16, 12, 24),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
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
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: AppColors.primaryContainer,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: const Icon(
                      Icons.vpn_key_outlined,
                      size: 20,
                      color: AppColors.primaryColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Update Password',
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                            color: AppColors.onSurface,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'Enter and confirm the new staff password',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextFormField(
                obscureText: _obscureNew,
                controller: newPassword,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurface,
                ),
                decoration: _fieldDecoration(
                  label: 'New Password',
                  obscure: _obscureNew,
                  onToggle: () {
                    setState(() {
                      _obscureNew = !_obscureNew;
                    });
                  },
                ),
              ),
              const SizedBox(height: 14),
              TextFormField(
                obscureText: _obscureConfirm,
                controller: confirmPassword,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurface,
                ),
                decoration: _fieldDecoration(
                  label: 'Confirm Password',
                  obscure: _obscureConfirm,
                  onToggle: () {
                    setState(() {
                      _obscureConfirm = !_obscureConfirm;
                    });
                  },
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                height: 44,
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
                    final connectivityResult = await (Connectivity()
                        .checkConnectivity());
                    if (connectivityResult == ConnectivityResult.mobile ||
                        connectivityResult == ConnectivityResult.wifi) {
                      if (newPassword.text.isEmpty) {
                        Common.toastMessaage('Enter New Password', Colors.red);
                      } else if (newPassword.text != confirmPassword.text) {
                        Common.toastMessaage(
                          'Password does not match',
                          Colors.red,
                        );
                      } else {
                        if (mounted) {
                          Common.showProgressDialog(context, "Loading..");
                        }
                        ChangePasswordModel changePassword =
                            await HttpService.changePassword(
                              widget.token,
                              confirmPassword.text,
                              widget.staffId,
                            );
                        if (changePassword.data == true) {
                          Common.toastMessaage(
                            changePassword.message,
                            Colors.green,
                          );
                          if (context.mounted) {
                            Navigator.pop(context);
                            Navigator.pop(context);
                          }
                        } else {
                          Common.toastMessaage(
                            changePassword.message,
                            Colors.green,
                          );
                          if (context.mounted) {
                            Navigator.pop(context, true);
                          }
                        }
                      }
                    } else {
                      setState(() {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'No Network Found..Try Again Later..',
                            ),
                            backgroundColor: Colors.redAccent,
                            elevation: 10,
                            behavior: SnackBarBehavior.floating,
                            margin: EdgeInsets.all(10),
                          ),
                        );
                      });
                    }
                  },
                  child: const Text(
                    'Submit',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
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
}
