// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:lottie/lottie.dart';
// import '../../core/common.dart';
// import '../../models/lead_management/editDesignationDetailsModel.dart';
// import '../../models/userManagement/postEditSubmenuModel.dart';
// import '../../service/service.dart';
// import 'package:flutter/material.dart';
// import 'package:login2/core/theme/app_colors.dart';

// // ignore: must_be_immutable
// class EditDesignationPage extends StatefulWidget {
//   String token;
//   String designationId;
//   EditDesignationPage(this.token, this.designationId, {super.key});
//   @override
//   State<EditDesignationPage> createState() => _EditDesignationPageState();
// }

// class _EditDesignationPageState extends State<EditDesignationPage> {
//   EditDesignationDetailsModel? menuModel;
//   bool? result = true;
//   bool? result1 = true;
//   List checkedItems = [];
//   bool sts = false;
//   TextEditingController designation = TextEditingController();
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     getData();
//   }

//   getData() async {
//     final connectivityResult = await (Connectivity().checkConnectivity());
//     if (connectivityResult == ConnectivityResult.mobile ||
//         connectivityResult == ConnectivityResult.wifi) {
//       setState(() {
//         result = true;
//       });
//     } else {
//       setState(() {
//         result = false;
//       });
//     }
//     menuModel = await HttpService.editMenuList(
//       widget.token,
//       widget.designationId,
//     );
//     if (menuModel != null) {
//       setState(() {
//         designation.text = menuModel!.data!.designation.toString();
//         for (int i = 0; i < menuModel!.data!.menuList!.length; i++) {
//           if (menuModel!.data!.menuList![i].isAvailable == true) {
//             for (
//               int j = 0;
//               j < menuModel!.data!.menuList![i].subMenu!.length;
//               j++
//             ) {
//               if (menuModel!.data!.menuList![i].subMenu![j].isChecked == true) {
//                 setState(() {
//                   checkedItems.add(
//                     menuModel!.data!.menuList![i].subMenu![j].id,
//                   );
//                   sts = true;
//                 });
//               } else {
//                 setState(() {
//                   sts = true;
//                 });
//               }
//             }
//           } else {
//             setState(() {
//               sts = true;
//             });
//           }
//         }
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return result == true
//         ? Scaffold(
//           backgroundColor: AppColors.screenBg,
//             appBar: PreferredSize(
//               preferredSize: Size.fromHeight(
//                 MediaQuery.of(context).size.height * 0.08,
//               ),
//               child: Container(
//                 padding: EdgeInsets.only(
//                   top: MediaQuery.of(context).padding.top,
//                 ),
//                 decoration: const BoxDecoration(
//                   gradient: AppColors.primaryGradient,
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.only(
//                     left: 10.0,
//                     top: 10.0,
//                     bottom: 10.0,
//                     right: 10,
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: [
//                           InkWell(
//                             onTap: () {
//                               Navigator.of(context).pop();
//                             },
//                             child: Container(
//                               height: 25,
//                               width: 25,
//                               decoration: BoxDecoration(
//                                 border: Border.all(color: Colors.white),
//                                 shape: BoxShape.circle,
//                               ),
//                               child: const Icon(
//                                 Icons.arrow_back_ios_outlined,
//                                 color: Colors.white,
//                                 size: 16,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 25),
//                           const Text(
//                             'Edit Designation',
//                             style: TextStyle(color: Colors.white, fontSize: 18),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             body: menuModel != null && sts == true
//                 ? SingleChildScrollView(
//                     child: Column(
//                       children: [
//                         const SizedBox(height: 20),
//                         Padding(
//                           padding: const EdgeInsets.only(left: 20, right: 20),
//                           child: TextFormField(
//                             controller: designation,
//                             decoration: const InputDecoration(
//                               contentPadding: EdgeInsets.only(
//                                 left: 10,
//                                 top: 2,
//                                 bottom: 2,
//                               ),
//                               labelText: 'Designation',
//                               fillColor: Colors.white,
//                               filled: true,
//                               prefixIcon: Icon(
//                                 Icons.person,
//                                 color: Colors.grey,
//                               ),
//                               border: OutlineInputBorder(),
//                               focusedBorder: OutlineInputBorder(
//                                 borderSide: BorderSide(color: Colors.grey),
//                               ),
//                               labelStyle: TextStyle(color: Colors.grey),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                         ListView.builder(
//                           shrinkWrap: true,
//                           physics: const NeverScrollableScrollPhysics(),
//                           itemCount: menuModel!.data!.menuList!.length,
//                           itemBuilder: (BuildContext context, int index) {
//                             return Padding(
//                               padding: const EdgeInsets.only(
//                                 left: 20,
//                                 right: 20,
//                                 bottom: 10,
//                               ),
//                               child: ExpansionPanelList(
//                                 animationDuration: const Duration(
//                                   milliseconds: 1000,
//                                 ),
//                                 dividerColor: Colors.red,
//                                 elevation: 1,
//                                 children: [
//                                   ExpansionPanel(
//                                     body: MediaQuery.removePadding(
//                                       context: context,
//                                       removeTop: true,
//                                       child: ListView.builder(
//                                         shrinkWrap: true,
//                                         physics:
//                                             const NeverScrollableScrollPhysics(),
//                                         itemBuilder: (context, i) {
//                                           return Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.spaceBetween,
//                                             children: [
//                                               Expanded(
//                                                 child: CheckboxListTile(
//                                                   title: SizedBox(
//                                                     width: 200,
//                                                     child: Text(
//                                                       menuModel!
//                                                           .data!
//                                                           .menuList![index]
//                                                           .subMenu![i]
//                                                           .menu
//                                                           .toString(),
//                                                       style: const TextStyle(
//                                                         color: Colors.black,
//                                                         fontWeight:
//                                                             FontWeight.w400,
//                                                         fontSize: 14,
//                                                       ),
//                                                     ),
//                                                   ),
//                                                   //value:true,
//                                                   value:
//                                                       checkedItems.contains(
//                                                         menuModel!
//                                                             .data!
//                                                             .menuList![index]
//                                                             .subMenu![i]
//                                                             .id,
//                                                       )
//                                                       ? true
//                                                       : false,
//                                                   onChanged: (bool? value) {
//                                                     if (value == true) {
//                                                       setState(() {
//                                                         checkedItems.add(
//                                                           menuModel!
//                                                               .data!
//                                                               .menuList![index]
//                                                               .subMenu![i]
//                                                               .id,
//                                                         );
//                                                         // print(checkedItems);
//                                                       });
//                                                     } else {
//                                                       setState(() {
//                                                         // totalPrice = 0;
//                                                         checkedItems.remove(
//                                                           menuModel!
//                                                               .data!
//                                                               .menuList![index]
//                                                               .subMenu![i]
//                                                               .id,
//                                                         );
//                                                         // print(checkedItems);
//                                                       });
//                                                     }
//                                                   },
//                                                   controlAffinity:
//                                                       ListTileControlAffinity
//                                                           .leading,
//                                                 ),
//                                               ),
//                                             ],
//                                           );
//                                         },
//                                         itemCount: menuModel!
//                                             .data!
//                                             .menuList![index]
//                                             .subMenu!
//                                             .length,
//                                       ),
//                                     ),
//                                     headerBuilder:
//                                         (
//                                           BuildContext context,
//                                           bool isExpanded,
//                                         ) {
//                                           return Container(
//                                             padding: const EdgeInsets.all(10),
//                                             child: Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment
//                                                       .spaceBetween,
//                                               children: [
//                                                 Text(
//                                                   menuModel!
//                                                       .data!
//                                                       .menuList![index]
//                                                       .categoryName
//                                                       .toString(),
//                                                   style: const TextStyle(
//                                                     color: Colors.black87,
//                                                     fontSize: 15,
//                                                     fontWeight: FontWeight.w400,
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           );
//                                         },
//                                     isExpanded: menuModel!
//                                         .data!
//                                         .menuList![index]
//                                         .isExpand!,
//                                   ),
//                                 ],
//                                 expansionCallback: (int item, bool status) {
//                                   setState(() {
//                                     menuModel!.data!.menuList![index].isExpand =
//                                         !menuModel!
//                                             .data!
//                                             .menuList![index]
//                                             .isExpand!;
//                                   });
//                                 },
//                               ),
//                             );
//                           },
//                         ),
//                         const SizedBox(height: 20),
//                         InkWell(
//                           onTap: () async {
//                             if (designation.text.isEmpty) {
//                               Common.toastMessaage(
//                                 'Designation Cannot empty',
//                                 Colors.red,
//                               );
//                             } else {
//                               Common.showProgressDialog(context, "Loading..");

//                               Map<String, dynamic> body = {
//                                 "token": widget.token,
//                                 'designation': designation.text,
//                                 'designation_id': widget.designationId,
//                                 'submenu': checkedItems,
//                               };
//                               PostEditSubmenuModel postSubmenu =
//                                   await HttpService.postEditSubMenu(body);
//                               if (postSubmenu.data == true) {
//                                 Common.toastMessaage(
//                                   postSubmenu.message,
//                                   Colors.green,
//                                 );
//                                 if (context.mounted) {
//                                   Navigator.pop(context);
//                                   Navigator.pop(context);
//                                 }
//                               } else {
//                                 Common.toastMessaage(
//                                   postSubmenu.message,
//                                   Colors.red,
//                                 );
//                                 if (context.mounted) {
//                                   Navigator.pop(context, true);
//                                 }
//                               }
//                             }
//                           },
//                           child: Container(
//                             width: MediaQuery.of(context).size.width * 0.45,
//                             height: 40,
//                             decoration: BoxDecoration(
//                               color: Colors.black,
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                             child: const Center(
//                               child: Text(
//                                 'Submit',
//                                 style: TextStyle(
//                                   fontSize: 18,
//                                   color: Colors.white,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(height: 20),
//                       ],
//                     ),
//                   )
//                 : Center(
//                     child: Lottie.asset(
//                       'assets/main/loading.json',
//                       fit: BoxFit.fill,
//                     ),
//                   ),
//           )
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
//                   const Text(
//                     'No Network Found !',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 15),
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
//                                 color: Colors.black,
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//   }
// }
///above is old code

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:lottie/lottie.dart';
import '../../core/common.dart';
import '../../models/lead_management/editDesignationDetailsModel.dart';
import '../../models/userManagement/postEditSubmenuModel.dart';
import '../../service/service.dart';
import 'package:flutter/material.dart';
import 'package:login2/core/theme/app_colors.dart';

// ignore: must_be_immutable
class EditDesignationPage extends StatefulWidget {
  String token;
  String designationId;
  EditDesignationPage(this.token, this.designationId, {super.key});
  @override
  State<EditDesignationPage> createState() => _EditDesignationPageState();
}

class _EditDesignationPageState extends State<EditDesignationPage> {
  EditDesignationDetailsModel? menuModel;
  bool? result = true;
  bool? result1 = true;
  List checkedItems = [];
  bool sts = false;
  TextEditingController designation = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getData();
  }

  getData() async {
    final connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.mobile ||
        connectivityResult == ConnectivityResult.wifi) {
      setState(() {
        result = true;
      });
    } else {
      setState(() {
        result = false;
      });
    }
    menuModel = await HttpService.editMenuList(
      widget.token,
      widget.designationId,
    );
    if (menuModel != null) {
      setState(() {
        designation.text = menuModel!.data!.designation.toString();
        for (int i = 0; i < menuModel!.data!.menuList!.length; i++) {
          if (menuModel!.data!.menuList![i].isAvailable == true) {
            for (
              int j = 0;
              j < menuModel!.data!.menuList![i].subMenu!.length;
              j++
            ) {
              if (menuModel!.data!.menuList![i].subMenu![j].isChecked == true) {
                setState(() {
                  checkedItems.add(
                    menuModel!.data!.menuList![i].subMenu![j].id,
                  );
                  sts = true;
                });
              } else {
                setState(() {
                  sts = true;
                });
              }
            }
          } else {
            setState(() {
              sts = true;
            });
          }
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return result == true
        ? Scaffold(
            backgroundColor: AppColors.screenBg,
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(
                MediaQuery.of(context).size.height * 0.08,
              ),
              child: Container(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top,
                ),
                decoration: const BoxDecoration(
                  gradient: AppColors.primaryGradient,
                ),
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
                            'Edit Designation',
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
            body: menuModel != null && sts == true
                ? SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(12, 12, 12, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 1. DESIGNATION INPUT CARD
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: AppColors.outlineVariant.withValues(
                                alpha: 0.8,
                              ),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryColor.withValues(
                                  alpha: 0.04,
                                ),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Designation Details',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primaryDark,
                                ),
                              ),
                              const SizedBox(height: 10),
                              TextFormField(
                                controller: designation,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.onSurface,
                                ),
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 12,
                                  ),
                                  labelText: 'Designation',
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
                                  fillColor: AppColors.screenBg,
                                  filled: true,
                                  prefixIcon: const Icon(
                                    Icons.badge_outlined,
                                    size: 19,
                                    color: AppColors.secondaryColor,
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                      color: AppColors.outlineVariant,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                      color: AppColors.primaryColor,
                                      width: 1.4,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 14),

                        // 2. PERMISSIONS SECTION HEADER
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Module Permissions',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.onSurface,
                                ),
                              ),
                              if (checkedItems.isNotEmpty)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryContainer,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Text(
                                    '${checkedItems.length} selected',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primaryColor,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),

                        // 3. COLLAPSIBLE PERMISSION CARDS
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: menuModel!.data!.menuList!.length,
                          itemBuilder: (BuildContext context, int index) {
                            final category = menuModel!.data!.menuList![index];
                            final subMenus = category.subMenu ?? [];
                            final bool isExpanded = category.isExpand ?? false;
                            final int selectedInGroup = subMenus
                                .where((s) => checkedItems.contains(s.id))
                                .length;

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: isExpanded
                                        ? AppColors.primaryColor.withValues(
                                            alpha: 0.45,
                                          )
                                        : AppColors.outlineVariant.withValues(
                                            alpha: 0.8,
                                          ),
                                  ),
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: Column(
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        setState(() {
                                          category.isExpand = !isExpanded;
                                        });
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 11,
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              width: 32,
                                              height: 32,
                                              decoration: BoxDecoration(
                                                color:
                                                    AppColors.primaryContainer,
                                                borderRadius:
                                                    BorderRadius.circular(9),
                                              ),
                                              child: const Icon(
                                                Icons
                                                    .admin_panel_settings_outlined,
                                                size: 17,
                                                color: AppColors.primaryColor,
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: Text(
                                                category.categoryName
                                                    .toString(),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  color: AppColors.onSurface,
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                            ),
                                            if (selectedInGroup > 0) ...[
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 7,
                                                      vertical: 2,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: AppColors
                                                      .primaryContainer,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: Text(
                                                  '$selectedInGroup/${subMenus.length}',
                                                  style: const TextStyle(
                                                    fontSize: 11,
                                                    fontWeight: FontWeight.w700,
                                                    color:
                                                        AppColors.primaryColor,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 6),
                                            ],
                                            Icon(
                                              isExpanded
                                                  ? Icons
                                                        .keyboard_arrow_up_rounded
                                                  : Icons
                                                        .keyboard_arrow_down_rounded,
                                              size: 20,
                                              color: AppColors.onSurfaceVariant,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    if (isExpanded) ...[
                                      const Divider(
                                        height: 1,
                                        color: AppColors.outlineVariant,
                                      ),
                                      Container(
                                        color: AppColors.screenBg.withValues(
                                          alpha: 0.45,
                                        ),
                                        child: ListView.separated(
                                          shrinkWrap: true,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          itemCount: subMenus.length,
                                          separatorBuilder: (_, __) =>
                                              const Divider(
                                                height: 1,
                                                indent: 14,
                                                endIndent: 14,
                                                color: AppColors.outlineVariant,
                                              ),
                                          itemBuilder: (context, i) {
                                            final sub = subMenus[i];
                                            final bool isChecked = checkedItems
                                                .contains(sub.id);
                                            return CheckboxListTile(
                                              dense: true,
                                              contentPadding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 8,
                                                    vertical: 0,
                                                  ),
                                              activeColor:
                                                  AppColors.primaryColor,
                                              checkColor: Colors.white,
                                              checkboxShape:
                                                  RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          5,
                                                        ),
                                                  ),
                                              title: Text(
                                                sub.menu.toString(),
                                                style: TextStyle(
                                                  color: AppColors.onSurface,
                                                  fontWeight: isChecked
                                                      ? FontWeight.w600
                                                      : FontWeight.w400,
                                                  fontSize: 13.5,
                                                ),
                                              ),
                                              value: isChecked,
                                              onChanged: (bool? value) {
                                                if (value == true) {
                                                  setState(() {
                                                    checkedItems.add(sub.id);
                                                  });
                                                } else {
                                                  setState(() {
                                                    checkedItems.remove(sub.id);
                                                  });
                                                }
                                              },
                                              controlAffinity:
                                                  ListTileControlAffinity
                                                      .leading,
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                            );
                          },
                        ),

                        const SizedBox(height: 16),

                        // 4. SUBMIT BUTTON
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
                              if (designation.text.isEmpty) {
                                Common.toastMessaage(
                                  'Designation Cannot empty',
                                  Colors.red,
                                );
                              } else {
                                Common.showProgressDialog(context, "Loading..");

                                Map<String, dynamic> body = {
                                  "token": widget.token,
                                  'designation': designation.text,
                                  'designation_id': widget.designationId,
                                  'submenu': checkedItems,
                                };
                                PostEditSubmenuModel postSubmenu =
                                    await HttpService.postEditSubMenu(body);
                                if (postSubmenu.data == true) {
                                  Common.toastMessaage(
                                    postSubmenu.message,
                                    Colors.green,
                                  );
                                  if (context.mounted) {
                                    Navigator.pop(context);
                                    Navigator.pop(context);
                                  }
                                } else {
                                  Common.toastMessaage(
                                    postSubmenu.message,
                                    Colors.red,
                                  );
                                  if (context.mounted) {
                                    Navigator.pop(context, true);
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
                  )
                : Center(
                    child: Lottie.asset(
                      'assets/main/loading.json',
                      fit: BoxFit.fill,
                    ),
                  ),
          )
        : Scaffold(
            backgroundColor: AppColors.screenBg,
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.outlineVariant),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.asset(
                          'assets/icons/noNetwork.jpg',
                          width: 200,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'No Network Found !',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: AppColors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: 130,
                        height: 38,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () {
                            getData();
                          },
                          child: const Text(
                            'Try Again',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
  }
}
