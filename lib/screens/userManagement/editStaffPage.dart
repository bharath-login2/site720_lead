// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:dio/dio.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:login2/models/userManagement/staffDetailsModel.dart';
// import 'package:lottie/lottie.dart';
// import '../../core/common.dart';
// import '../../models/userManagement/addUserCommonDataModel.dart';
// import '../../models/userManagement/addUserImageModel.dart';
// import '../../models/userManagement/editUserBasicDetailsModel.dart';
// import '../../models/userManagement/postEditStaffPermissionModel.dart';
// import '../../models/userManagement/postEditStaffSubmenuModel.dart';
// import '../../service/service.dart';
// import 'package:login2/core/theme/app_colors.dart';

// // ignore: must_be_immutable
// class EditProfilePage extends StatefulWidget {
//   String? staffId;

//   EditProfilePage({this.staffId, super.key});

//   @override
//   State<EditProfilePage> createState() => _EditProfilePageState();
// }

// class _EditProfilePageState extends State<EditProfilePage> {
//   bool showPassword = false;
//   int selectedIndex = 0;
//   bool? result = true;
//   String users = 'Accessible Users';
//   String usersId = '';
//   List checkedItems = [];

//   List checkedItemsName = [];
//   List checkedMenuItems = [];
//   List checkedPermissionItems = [];

//   StaffDetailsModel? staffDetails;
//   AddUserCommonDataModel? commonDetails;
//   TextEditingController name = TextEditingController();
//   TextEditingController phoneNumber = TextEditingController();
//   TextEditingController password = TextEditingController();
//   TextEditingController emailId = TextEditingController();
//   TextEditingController designationSingle = TextEditingController();
//   String designationId = "";
//   bool sts = false;
//   bool permissionSts = false;
//   final ImagePicker _picker = ImagePicker();
//   bool? imageSts = false;
//   String? _imageFile;
//   bool isLoad = false;
//   String? branch;
//   String roleId = '';
//   String multiBranch = '';
//   String token = '';

//   Future<void> retriveLostData() async {
//     final LostData response = (await _picker.retrieveLostData()) as LostData;
//     if (response.isEmpty) {
//       return;
//     }
//     if (response.file != null) {
//       setState(() {
//         _imageFile = response.file!.path;
//         imageSts = true;
//       });
//     } else {}
//   }

//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     getData();
//   }

//   getData() async {
//     token = await Common.getSharedPref("token");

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

//     staffDetails = await HttpService.staffDetails(token, widget.staffId);
//     commonDetails = await HttpService.addUserCommonData(token);
//     roleId = await Common.getSharedPref("roleId");
//     multiBranch = await Common.getSharedPref("multiBranch");
//     if (staffDetails != null) {
//       setState(() {
//         if (staffDetails!.data!.branchId.toString() != '') {
//           branch = staffDetails!.data!.branchId.toString();
//         }

//         name.text = staffDetails!.data!.staffName!;
//         phoneNumber.text = staffDetails!.data!.phoneNo.toString();
//         emailId.text = staffDetails!.data!.email.toString();

//         if (staffDetails!.data!.staffIds!.isNotEmpty) {
//           for (int a = 0; a < staffDetails!.data!.staffIds!.length; a++) {
//             checkedItems.add(staffDetails!.data!.staffIds![a]);
//             checkedItemsName.add(staffDetails!.data!.staffNames![a]);
//           }
//         }
//         for (int i = 0; i < staffDetails!.data!.menuList!.length; i++) {
//           if (staffDetails!.data!.menuList![i].isAvailable == true) {
//             for (
//               int j = 0;
//               j < staffDetails!.data!.menuList![i].subMenu!.length;
//               j++
//             ) {
//               if (staffDetails!.data!.menuList![i].subMenu![j].isChecked ==
//                   true) {
//                 setState(() {
//                   checkedMenuItems.add(
//                     staffDetails!.data!.menuList![i].subMenu![j].id,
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

//         if (staffDetails!.data!.privilages!.isNotEmpty) {
//           for (int a = 0; a < staffDetails!.data!.privilages!.length; a++) {
//             if (staffDetails!.data!.privilages![a].isPrivilageAvailable ==
//                 true) {
//               for (
//                 int b = 0;
//                 b < staffDetails!.data!.privilages![a].permission!.length;
//                 b++
//               ) {
//                 if (staffDetails!
//                         .data!
//                         .privilages![a]
//                         .permission![b]
//                         .isselected ==
//                     true) {
//                   setState(() {
//                     checkedPermissionItems.add(
//                       staffDetails!
//                           .data!
//                           .privilages![a]
//                           .permission![b]
//                           .permissionId,
//                     );
//                     permissionSts = true;
//                   });
//                 } else {
//                   setState(() {
//                     permissionSts = true;
//                   });
//                 }
//               }
//             } else {
//               setState(() {
//                 permissionSts = true;
//               });
//             }
//           }
//         } else {
//           setState(() {
//             permissionSts = true;
//           });
//         }
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return result == true
//         ? Scaffold(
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
//                               Navigator.pop(context);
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
//                             'Edit Staff',
//                             style: TextStyle(color: Colors.white, fontSize: 18),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             body: staffDetails != null && sts == true && permissionSts == true
//                 ? SingleChildScrollView(
//                     child: IgnorePointer(
//                       ignoring: isLoad,
//                       child: Stack(
//                         children: [
//                           Column(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const SizedBox(height: 15),
//                               SingleChildScrollView(
//                                 scrollDirection: Axis.horizontal,
//                                 child: Padding(
//                                   padding: const EdgeInsets.only(left: 16),
//                                   child: Row(
//                                     children: [
//                                       InkWell(
//                                         onTap: () {
//                                           setState(() {
//                                             selectedIndex = 0;
//                                           });
//                                         },
//                                         child: Container(
//                                           height: 35,
//                                           decoration: BoxDecoration(
//                                             border: Border.all(
//                                               color: Colors.deepPurpleAccent,
//                                               width: 0,
//                                             ),
//                                             color: selectedIndex == 0
//                                                 ? Colors.deepPurpleAccent
//                                                 : Colors.white,
//                                             borderRadius:
//                                                 const BorderRadius.all(
//                                                   Radius.circular(6),
//                                                 ),
//                                           ),
//                                           child: Center(
//                                             child: Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment.center,
//                                               children: [
//                                                 Padding(
//                                                   padding:
//                                                       const EdgeInsets.only(
//                                                         left: 8,
//                                                         right: 8,
//                                                       ),
//                                                   child: Text(
//                                                     'Basic Details',
//                                                     style: TextStyle(
//                                                       color: selectedIndex == 0
//                                                           ? Colors.white
//                                                           : const Color(
//                                                               0xFF717171,
//                                                             ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                       const SizedBox(width: 10),
//                                       InkWell(
//                                         onTap: () {
//                                           setState(() {
//                                             selectedIndex = 1;
//                                           });
//                                         },
//                                         child: Container(
//                                           height: 35,
//                                           decoration: BoxDecoration(
//                                             border: Border.all(
//                                               color: Colors.deepPurpleAccent,
//                                               width: 0,
//                                             ),
//                                             color: selectedIndex == 1
//                                                 ? Colors.deepPurpleAccent
//                                                 : Colors.white,
//                                             borderRadius:
//                                                 const BorderRadius.all(
//                                                   Radius.circular(6),
//                                                 ),
//                                           ),
//                                           child: Center(
//                                             child: Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment.center,
//                                               children: [
//                                                 Padding(
//                                                   padding:
//                                                       const EdgeInsets.only(
//                                                         left: 8,
//                                                         right: 8,
//                                                       ),
//                                                   child: Text(
//                                                     'Manage Modules',
//                                                     style: TextStyle(
//                                                       color: selectedIndex == 1
//                                                           ? Colors.white
//                                                           : const Color(
//                                                               0xFF717171,
//                                                             ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                       const SizedBox(width: 10),
//                                       InkWell(
//                                         onTap: () {
//                                           setState(() {
//                                             selectedIndex = 2;
//                                           });
//                                         },
//                                         child: Container(
//                                           height: 35,
//                                           decoration: BoxDecoration(
//                                             border: Border.all(
//                                               color: Colors.deepPurpleAccent,
//                                               width: 0,
//                                             ),
//                                             color: selectedIndex == 2
//                                                 ? Colors.deepPurpleAccent
//                                                 : Colors.white,
//                                             borderRadius:
//                                                 const BorderRadius.all(
//                                                   Radius.circular(6),
//                                                 ),
//                                           ),
//                                           child: Center(
//                                             child: Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment.center,
//                                               children: [
//                                                 Padding(
//                                                   padding:
//                                                       const EdgeInsets.only(
//                                                         left: 8,
//                                                         right: 8,
//                                                       ),
//                                                   child: Text(
//                                                     'Manage Privileges',
//                                                     style: TextStyle(
//                                                       color: selectedIndex == 2
//                                                           ? Colors.white
//                                                           : const Color(
//                                                               0xFF717171,
//                                                             ),
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                               if (selectedIndex == 0)
//                                 Container(
//                                   padding: const EdgeInsets.only(
//                                     left: 16,
//                                     top: 25,
//                                     right: 16,
//                                   ),
//                                   child: GestureDetector(
//                                     onTap: () {
//                                       FocusScope.of(context).unfocus();
//                                     },
//                                     child: ListView(
//                                       shrinkWrap: true,
//                                       physics:
//                                           const NeverScrollableScrollPhysics(),
//                                       children: [
//                                         Center(
//                                           child: Stack(
//                                             children: [
//                                               Container(
//                                                 width: 110,
//                                                 height: 110,
//                                                 decoration: BoxDecoration(
//                                                   border: Border.all(
//                                                     width: 4,
//                                                     color: Theme.of(
//                                                       context,
//                                                     ).scaffoldBackgroundColor,
//                                                   ),
//                                                   boxShadow: [
//                                                     BoxShadow(
//                                                       spreadRadius: 2,
//                                                       blurRadius: 10,
//                                                       color: Colors.black
//                                                           .withOpacity(0.1),
//                                                       offset: const Offset(
//                                                         0,
//                                                         10,
//                                                       ),
//                                                     ),
//                                                   ],
//                                                   shape: BoxShape.circle,
//                                                   image: DecorationImage(
//                                                     fit: BoxFit.cover,
//                                                     image: NetworkImage(
//                                                       staffDetails!
//                                                           .data!
//                                                           .proPicThumb
//                                                           .toString(),
//                                                     ),
//                                                   ),
//                                                 ),
//                                                 child: isLoad == true
//                                                     ? const CircularProgressIndicator()
//                                                     : null,
//                                               ),
//                                               Positioned(
//                                                 bottom: 0,
//                                                 right: 0,
//                                                 child: InkWell(
//                                                   onTap: _selectFile,
//                                                   child: Container(
//                                                     height: 40,
//                                                     width: 40,
//                                                     decoration: BoxDecoration(
//                                                       shape: BoxShape.circle,
//                                                       border: Border.all(
//                                                         width: 4,
//                                                         color: Theme.of(
//                                                           context,
//                                                         ).scaffoldBackgroundColor,
//                                                       ),
//                                                       color: Colors.green,
//                                                     ),
//                                                     child: const Icon(
//                                                       Icons.edit,
//                                                       color: Colors.white,
//                                                     ),
//                                                   ),
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                         const SizedBox(height: 35),
//                                         multiBranch == 'true' && roleId == '2'
//                                             ? Padding(
//                                                 padding: const EdgeInsets.only(
//                                                   bottom: 15,
//                                                 ),
//                                                 child: DropdownButtonFormField(
//                                                   value: branch,
//                                                   onChanged: (value) {
//                                                     setState(() {
//                                                       branch = value.toString();
//                                                     });
//                                                   },
//                                                   items: commonDetails!
//                                                       .data!
//                                                       .branch!
//                                                       .map((data) {
//                                                         return DropdownMenuItem<
//                                                           String
//                                                         >(
//                                                           value: data.branchId
//                                                               .toString(),
//                                                           child: Text(
//                                                             data.branchName
//                                                                 .toString(),
//                                                           ),
//                                                         );
//                                                       })
//                                                       .toList(),
//                                                   decoration: InputDecoration(
//                                                     fillColor: Colors.white,
//                                                     filled: true,
//                                                     border: OutlineInputBorder(
//                                                       // Custom border
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                             5,
//                                                           ),
//                                                     ),
//                                                     labelText: 'Select Branch',
//                                                     prefixIcon: const Icon(
//                                                       Icons
//                                                           .arrow_drop_down_circle_outlined,
//                                                       color: Colors.grey,
//                                                     ),
//                                                     labelStyle: const TextStyle(
//                                                       color: Colors.grey,
//                                                     ),
//                                                     contentPadding:
//                                                         const EdgeInsets.only(
//                                                           left: 10,
//                                                           top: 2,
//                                                           bottom: 2,
//                                                         ),
//                                                   ),
//                                                 ),
//                                               )
//                                             : const SizedBox(),
//                                         buildTextField(
//                                           "Full Name",
//                                           staffDetails!.data!.staffName
//                                               .toString(),
//                                           name,
//                                           Icons.person,
//                                         ),
//                                         buildTextField(
//                                           "Phone Number",
//                                           staffDetails!.data!.phoneNo
//                                               .toString(),
//                                           phoneNumber,
//                                           Icons.phone_android_rounded,
//                                         ),
//                                         buildTextField(
//                                           "E-mail",
//                                           staffDetails!.data!.email.toString(),
//                                           emailId,
//                                           Icons.email,
//                                         ),
//                                         buildTextField(
//                                           "Designation",
//                                           staffDetails!.data!.designationsingle
//                                               .toString(),
//                                           designationSingle,
//                                           Icons.description,
//                                           onTap: () {
//                                             if (staffDetails
//                                                         ?.data
//                                                         ?.designationList ==
//                                                     null ||
//                                                 staffDetails!
//                                                     .data!
//                                                     .designationList!
//                                                     .isEmpty) {
//                                               ScaffoldMessenger.of(
//                                                 context,
//                                               ).showSnackBar(
//                                                 const SnackBar(
//                                                   content: Text(
//                                                     "No designations available",
//                                                   ),
//                                                 ),
//                                               );
//                                               return;
//                                             }

//                                             showDialog(
//                                               context: context,
//                                               builder: (BuildContext context) {
//                                                 return AlertDialog(
//                                                   title: const Text(
//                                                     "Change Designation",
//                                                   ),
//                                                   content: SizedBox(
//                                                     width: double.maxFinite,
//                                                     child: ListView.builder(
//                                                       shrinkWrap:
//                                                           true, // Makes the dialog only as tall as needed
//                                                       itemCount: staffDetails!
//                                                           .data!
//                                                           .designationList!
//                                                           .length,
//                                                       itemBuilder: (context, index) {
//                                                         DesignationList
//                                                         designation = staffDetails!
//                                                             .data!
//                                                             .designationList![index];

//                                                         return ListTile(
//                                                           leading: const Icon(
//                                                             Icons.work,
//                                                           ),
//                                                           title: Text(
//                                                             designation
//                                                                     .designation ??
//                                                                 "Unknown",
//                                                           ),
//                                                           onTap: () {
//                                                             setState(() {
//                                                               designationSingle
//                                                                       .text =
//                                                                   designation
//                                                                       .designation ??
//                                                                   "";

//                                                               designationId =
//                                                                   designation
//                                                                       .designationId ??
//                                                                   "";
//                                                             });
//                                                             Navigator.pop(
//                                                               context,
//                                                             ); // Close the dialog
//                                                           },
//                                                         );
//                                                       },
//                                                     ),
//                                                   ),
//                                                   shape: RoundedRectangleBorder(
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                           15,
//                                                         ),
//                                                   ),
//                                                 );
//                                               },
//                                             );
//                                           },
//                                         ),
//                                         Column(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.start,
//                                           crossAxisAlignment:
//                                               CrossAxisAlignment.start,
//                                           children: [
//                                             Row(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment
//                                                       .spaceBetween,
//                                               children: [
//                                                 const Text(
//                                                   'Accessible Users',
//                                                   style: TextStyle(
//                                                     fontSize: 15,
//                                                     fontWeight: FontWeight.w500,
//                                                   ),
//                                                 ),
//                                                 InkWell(
//                                                   onTap: () {
//                                                     showDialog(
//                                                       context: context,
//                                                       builder: (BuildContext context) {
//                                                         return AlertDialog(
//                                                           scrollable: true,
//                                                           title: const Text(
//                                                             'Accessible Users',
//                                                           ),
//                                                           content: SizedBox(
//                                                             height:
//                                                                 MediaQuery.of(
//                                                                   context,
//                                                                 ).size.height *
//                                                                 .32,
//                                                             width:
//                                                                 MediaQuery.of(
//                                                                   context,
//                                                                 ).size.height *
//                                                                 .8,
//                                                             child: ListView.builder(
//                                                               shrinkWrap: true,
//                                                               itemCount:
//                                                                   commonDetails!
//                                                                       .data!
//                                                                       .users!
//                                                                       .length,
//                                                               itemBuilder: (context, ind) {
//                                                                 return CheckboxListTile(
//                                                                   title: SizedBox(
//                                                                     width: 200,
//                                                                     child: Text(
//                                                                       commonDetails!
//                                                                           .data!
//                                                                           .users![ind]
//                                                                           .staffName
//                                                                           .toString(),
//                                                                       style: const TextStyle(
//                                                                         color: Colors
//                                                                             .black,
//                                                                         fontWeight:
//                                                                             FontWeight.w400,
//                                                                         fontSize:
//                                                                             14,
//                                                                       ),
//                                                                     ),
//                                                                   ),
//                                                                   value:
//                                                                       checkedItems.contains(
//                                                                         commonDetails!
//                                                                             .data!
//                                                                             .users![ind]
//                                                                             .userId
//                                                                             .toString(),
//                                                                       )
//                                                                       ? true
//                                                                       : false,
//                                                                   onChanged: (bool? value) {
//                                                                     if (value ==
//                                                                         true) {
//                                                                       setState(() {
//                                                                         checkedItems.add(
//                                                                           commonDetails!
//                                                                               .data!
//                                                                               .users![ind]
//                                                                               .userId
//                                                                               .toString(),
//                                                                         );
//                                                                         checkedItemsName.add(
//                                                                           commonDetails!
//                                                                               .data!
//                                                                               .users![ind]
//                                                                               .staffName
//                                                                               .toString(),
//                                                                         );

//                                                                         Navigator.pop(
//                                                                           context,
//                                                                           true,
//                                                                         );
//                                                                       });
//                                                                     } else {
//                                                                       setState(() {
//                                                                         checkedItems.remove(
//                                                                           commonDetails!
//                                                                               .data!
//                                                                               .users![ind]
//                                                                               .userId
//                                                                               .toString(),
//                                                                         );
//                                                                         checkedItemsName.remove(
//                                                                           commonDetails!
//                                                                               .data!
//                                                                               .users![ind]
//                                                                               .staffName
//                                                                               .toString(),
//                                                                         );

//                                                                         Navigator.pop(
//                                                                           context,
//                                                                           true,
//                                                                         );
//                                                                       });
//                                                                     }
//                                                                   },
//                                                                   controlAffinity:
//                                                                       ListTileControlAffinity
//                                                                           .leading,
//                                                                 );
//                                                               },
//                                                             ),
//                                                           ),
//                                                         );
//                                                       },
//                                                     );
//                                                   },
//                                                   child: const Icon(
//                                                     Icons.edit,
//                                                     color: Colors.blue,
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                             const SizedBox(height: 10),
//                                             SizedBox(
//                                               height: 35,
//                                               child: ListView.builder(
//                                                 scrollDirection:
//                                                     Axis.horizontal,
//                                                 itemCount:
//                                                     checkedItemsName.length,
//                                                 itemBuilder: (context, i) {
//                                                   return Padding(
//                                                     padding:
//                                                         const EdgeInsets.only(
//                                                           left: 5,
//                                                           right: 5,
//                                                         ),
//                                                     child: InkWell(
//                                                       onTap: () {
//                                                         setState(() {});
//                                                       },
//                                                       child: Row(
//                                                         children: [
//                                                           Container(
//                                                             height: 35,
//                                                             decoration: BoxDecoration(
//                                                               border: Border.all(
//                                                                 color:
//                                                                     Colors.grey,
//                                                                 width: 0,
//                                                               ),
//                                                               color:
//                                                                   Colors.white,
//                                                               borderRadius:
//                                                                   const BorderRadius.only(
//                                                                     topLeft:
//                                                                         Radius.circular(
//                                                                           6,
//                                                                         ),
//                                                                     bottomLeft:
//                                                                         Radius.circular(
//                                                                           6,
//                                                                         ),
//                                                                   ),
//                                                             ),
//                                                             child: Center(
//                                                               child: Row(
//                                                                 mainAxisAlignment:
//                                                                     MainAxisAlignment
//                                                                         .center,
//                                                                 children: [
//                                                                   Padding(
//                                                                     padding:
//                                                                         const EdgeInsets.all(
//                                                                           10,
//                                                                         ),
//                                                                     child: Text(
//                                                                       checkedItemsName[i],
//                                                                       style: const TextStyle(
//                                                                         color: Colors
//                                                                             .black,
//                                                                       ),
//                                                                     ),
//                                                                   ),
//                                                                 ],
//                                                               ),
//                                                             ),
//                                                           ),
//                                                           InkWell(
//                                                             onTap: () {
//                                                               showDialog(
//                                                                 context:
//                                                                     context,
//                                                                 builder:
//                                                                     (
//                                                                       BuildContext
//                                                                       context,
//                                                                     ) {
//                                                                       return AlertDialog(
//                                                                         title: const Text(
//                                                                           'Please Confirm',
//                                                                         ),
//                                                                         content:
//                                                                             const Text(
//                                                                               'Are you sure to Remove this Number?',
//                                                                             ),
//                                                                         actions: [
//                                                                           TextButton(
//                                                                             onPressed: () {
//                                                                               Navigator.of(
//                                                                                 context,
//                                                                               ).pop();
//                                                                             },
//                                                                             child: const Text(
//                                                                               'No',
//                                                                             ),
//                                                                           ),
//                                                                           TextButton(
//                                                                             onPressed: () async {
//                                                                               setState(
//                                                                                 () {
//                                                                                   checkedItemsName.remove(
//                                                                                     checkedItemsName[i],
//                                                                                   );
//                                                                                   checkedItems.remove(
//                                                                                     checkedItems[i],
//                                                                                   );
//                                                                                 },
//                                                                               );

//                                                                               Navigator.of(
//                                                                                 context,
//                                                                               ).pop();
//                                                                             },
//                                                                             child: const Text(
//                                                                               'Yes',
//                                                                             ),
//                                                                           ),
//                                                                         ],
//                                                                       );
//                                                                     },
//                                                               );
//                                                             },
//                                                             child: Container(
//                                                               height: 35,
//                                                               width: 30,
//                                                               decoration: BoxDecoration(
//                                                                 border: Border.all(
//                                                                   color: Colors
//                                                                       .grey,
//                                                                   width: 0,
//                                                                 ),
//                                                                 color: Colors
//                                                                     .grey
//                                                                     .shade100,
//                                                                 borderRadius: const BorderRadius.only(
//                                                                   topRight:
//                                                                       Radius.circular(
//                                                                         6,
//                                                                       ),
//                                                                   bottomRight:
//                                                                       Radius.circular(
//                                                                         6,
//                                                                       ),
//                                                                 ),
//                                                               ),
//                                                               child: const Icon(
//                                                                 Icons.close,
//                                                                 color:
//                                                                     Colors.red,
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ),
//                                                   );
//                                                 },
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                         const SizedBox(height: 35),
//                                         InkWell(
//                                           onTap: () async {
//                                             if (multiBranch == 'true' &&
//                                                 roleId == '2' &&
//                                                 branch == null) {
//                                               Common.toastMessaage(
//                                                 'Choose Branch',
//                                                 Colors.red,
//                                               );
//                                             } else if (name.text.isEmpty) {
//                                               Common.toastMessaage(
//                                                 'Enter Staff Name',
//                                                 Colors.red,
//                                               );
//                                             } else if (phoneNumber
//                                                 .text
//                                                 .isEmpty) {
//                                               Common.toastMessaage(
//                                                 'Enter Phone Number',
//                                                 Colors.red,
//                                               );
//                                             } else {
//                                               Common.showProgressDialog(
//                                                 context,
//                                                 "Loading..",
//                                               );
//                                               Map<String, dynamic> body = {
//                                                 'token': token,
//                                                 'phoneNumber': phoneNumber.text,
//                                                 'name': name.text,
//                                                 'email': emailId.text,
//                                                 'designation': designationId,
//                                                 "user_list": checkedItems,
//                                                 "staff_id": widget.staffId,
//                                                 "branchId": branch,
//                                               };
//                                               EditUserBasicDetailsModel
//                                               editUserBasicDetails =
//                                                   await HttpService.editUserBasicData(
//                                                     body,
//                                                   );
//                                               if (editUserBasicDetails.data ==
//                                                   true) {
//                                                 if (context.mounted) {
//                                                   Navigator.pop(context);
//                                                   Navigator.pop(context);
//                                                 }
//                                               } else {
//                                                 if (context.mounted) {
//                                                   Navigator.pop(context);
//                                                 }
//                                               }
//                                             }
//                                           },
//                                           child: Container(
//                                             width:
//                                                 MediaQuery.of(
//                                                   context,
//                                                 ).size.width *
//                                                 0.45,
//                                             height: 40,
//                                             decoration: BoxDecoration(
//                                               color: Colors.black,
//                                               borderRadius:
//                                                   BorderRadius.circular(10),
//                                             ),
//                                             child: const Center(
//                                               child: Text(
//                                                 'Submit',
//                                                 style: TextStyle(
//                                                   fontSize: 18,
//                                                   color: Colors.white,
//                                                   fontWeight: FontWeight.w500,
//                                                 ),
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                         const SizedBox(height: 20),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               if (selectedIndex == 1)
//                                 Padding(
//                                   padding: const EdgeInsets.only(top: 15),
//                                   child: Column(
//                                     children: [
//                                       ListView.builder(
//                                         shrinkWrap: true,
//                                         physics:
//                                             const NeverScrollableScrollPhysics(),
//                                         itemCount: staffDetails!
//                                             .data!
//                                             .menuList!
//                                             .length,
//                                         itemBuilder: (BuildContext context, int index) {
//                                           return Padding(
//                                             padding: const EdgeInsets.only(
//                                               left: 20,
//                                               right: 20,
//                                               bottom: 10,
//                                             ),
//                                             child: ExpansionPanelList(
//                                               animationDuration: const Duration(
//                                                 milliseconds: 1000,
//                                               ),
//                                               dividerColor: Colors.red,
//                                               elevation: 1,
//                                               children: [
//                                                 ExpansionPanel(
//                                                   body: MediaQuery.removePadding(
//                                                     context: context,
//                                                     removeTop: true,
//                                                     child: ListView.builder(
//                                                       shrinkWrap: true,
//                                                       physics:
//                                                           const NeverScrollableScrollPhysics(),
//                                                       itemBuilder: (context, i) {
//                                                         return Row(
//                                                           mainAxisAlignment:
//                                                               MainAxisAlignment
//                                                                   .spaceBetween,
//                                                           children: [
//                                                             Expanded(
//                                                               child: CheckboxListTile(
//                                                                 title: SizedBox(
//                                                                   width: 200,
//                                                                   child: Text(
//                                                                     staffDetails!
//                                                                         .data!
//                                                                         .menuList![index]
//                                                                         .subMenu![i]
//                                                                         .menu
//                                                                         .toString(),
//                                                                     style: const TextStyle(
//                                                                       color: Colors
//                                                                           .black,
//                                                                       fontWeight:
//                                                                           FontWeight
//                                                                               .w400,
//                                                                       fontSize:
//                                                                           14,
//                                                                     ),
//                                                                   ),
//                                                                 ),
//                                                                 //value:true,
//                                                                 value:
//                                                                     checkedMenuItems.contains(
//                                                                       staffDetails!
//                                                                           .data!
//                                                                           .menuList![index]
//                                                                           .subMenu![i]
//                                                                           .id,
//                                                                     )
//                                                                     ? true
//                                                                     : false,
//                                                                 onChanged: (bool? value) {
//                                                                   if (value ==
//                                                                       true) {
//                                                                     setState(() {
//                                                                       checkedMenuItems.add(
//                                                                         staffDetails!
//                                                                             .data!
//                                                                             .menuList![index]
//                                                                             .subMenu![i]
//                                                                             .id,
//                                                                       );
//                                                                       // print(checkedItems);
//                                                                     });
//                                                                   } else {
//                                                                     setState(() {
//                                                                       checkedMenuItems.remove(
//                                                                         staffDetails!
//                                                                             .data!
//                                                                             .menuList![index]
//                                                                             .subMenu![i]
//                                                                             .id,
//                                                                       );
//                                                                       // print(checkedItems);
//                                                                     });
//                                                                   }
//                                                                 },
//                                                                 controlAffinity:
//                                                                     ListTileControlAffinity
//                                                                         .leading,
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         );
//                                                       },
//                                                       itemCount: staffDetails!
//                                                           .data!
//                                                           .menuList![index]
//                                                           .subMenu!
//                                                           .length,
//                                                     ),
//                                                   ),
//                                                   headerBuilder:
//                                                       (
//                                                         BuildContext context,
//                                                         bool isExpanded,
//                                                       ) {
//                                                         return Container(
//                                                           padding:
//                                                               const EdgeInsets.all(
//                                                                 10,
//                                                               ),
//                                                           child: Row(
//                                                             mainAxisAlignment:
//                                                                 MainAxisAlignment
//                                                                     .spaceBetween,
//                                                             children: [
//                                                               Text(
//                                                                 staffDetails!
//                                                                     .data!
//                                                                     .menuList![index]
//                                                                     .categoryName
//                                                                     .toString(),
//                                                                 style: const TextStyle(
//                                                                   color: Colors
//                                                                       .black87,
//                                                                   fontSize: 15,
//                                                                   fontWeight:
//                                                                       FontWeight
//                                                                           .w400,
//                                                                 ),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                         );
//                                                       },
//                                                   isExpanded: staffDetails!
//                                                       .data!
//                                                       .menuList![index]
//                                                       .isExpand!,
//                                                 ),
//                                               ],
//                                               expansionCallback:
//                                                   (int item, bool status) {
//                                                     setState(() {
//                                                       staffDetails!
//                                                               .data!
//                                                               .menuList![index]
//                                                               .isExpand =
//                                                           !staffDetails!
//                                                               .data!
//                                                               .menuList![index]
//                                                               .isExpand!;
//                                                     });
//                                                   },
//                                             ),
//                                           );
//                                         },
//                                       ),
//                                       const SizedBox(height: 20),
//                                       InkWell(
//                                         onTap: () async {
//                                           Common.showProgressDialog(
//                                             context,
//                                             "Loading..",
//                                           );
//                                           Map<String, dynamic> subMenuBody = {
//                                             "token": token,
//                                             'staff_id': widget.staffId,
//                                             'sub_menu_id': checkedMenuItems,
//                                           };
//                                           PostEditStaffSubmenuModel
//                                           postSubmenu =
//                                               await HttpService.postEditStaffSubMenu(
//                                                 subMenuBody,
//                                               );
//                                           if (postSubmenu.data == true) {
//                                             Common.toastMessaage(
//                                               postSubmenu.message,
//                                               Colors.green,
//                                             );
//                                             if (context.mounted) {
//                                               Navigator.pop(context);
//                                               Navigator.pop(context);
//                                             }
//                                           } else {
//                                             Common.toastMessaage(
//                                               postSubmenu.message,
//                                               Colors.red,
//                                             );
//                                             if (context.mounted) {
//                                               Navigator.pop(context, true);
//                                             }
//                                           }
//                                         },
//                                         child: Container(
//                                           width:
//                                               MediaQuery.of(
//                                                 context,
//                                               ).size.width *
//                                               0.45,
//                                           height: 40,
//                                           decoration: BoxDecoration(
//                                             color: Colors.black,
//                                             borderRadius: BorderRadius.circular(
//                                               10,
//                                             ),
//                                           ),
//                                           child: const Center(
//                                             child: Text(
//                                               'Submit',
//                                               style: TextStyle(
//                                                 fontSize: 18,
//                                                 color: Colors.white,
//                                                 fontWeight: FontWeight.w500,
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                       const SizedBox(height: 20),
//                                     ],
//                                   ),
//                                 ),
//                               if (selectedIndex == 2 &&
//                                   staffDetails!.data!.privilages!.isNotEmpty)
//                                 Padding(
//                                   padding: const EdgeInsets.only(top: 15),
//                                   child: Column(
//                                     children: [
//                                       ListView.builder(
//                                         shrinkWrap: true,
//                                         physics:
//                                             const NeverScrollableScrollPhysics(),
//                                         itemCount: staffDetails!
//                                             .data!
//                                             .privilages!
//                                             .length,
//                                         itemBuilder: (BuildContext context, int index) {
//                                           return Padding(
//                                             padding: const EdgeInsets.only(
//                                               left: 20,
//                                               right: 20,
//                                               bottom: 10,
//                                             ),
//                                             child: ExpansionPanelList(
//                                               animationDuration: const Duration(
//                                                 milliseconds: 1000,
//                                               ),
//                                               dividerColor: Colors.red,
//                                               elevation: 1,
//                                               children: [
//                                                 ExpansionPanel(
//                                                   body: MediaQuery.removePadding(
//                                                     context: context,
//                                                     removeTop: true,
//                                                     child: ListView.builder(
//                                                       shrinkWrap: true,
//                                                       physics:
//                                                           const NeverScrollableScrollPhysics(),
//                                                       itemBuilder: (context, i) {
//                                                         return Row(
//                                                           mainAxisAlignment:
//                                                               MainAxisAlignment
//                                                                   .spaceBetween,
//                                                           children: [
//                                                             Expanded(
//                                                               child: CheckboxListTile(
//                                                                 title: SizedBox(
//                                                                   width: 200,
//                                                                   child: Text(
//                                                                     staffDetails!
//                                                                         .data!
//                                                                         .privilages![index]
//                                                                         .permission![i]
//                                                                         .permission
//                                                                         .toString(),
//                                                                     style: const TextStyle(
//                                                                       color: Colors
//                                                                           .black,
//                                                                       fontWeight:
//                                                                           FontWeight
//                                                                               .w400,
//                                                                       fontSize:
//                                                                           14,
//                                                                     ),
//                                                                   ),
//                                                                 ),
//                                                                 //value:true,
//                                                                 value:
//                                                                     checkedPermissionItems.contains(
//                                                                       staffDetails!
//                                                                           .data!
//                                                                           .privilages![index]
//                                                                           .permission![i]
//                                                                           .permissionId,
//                                                                     )
//                                                                     ? true
//                                                                     : false,
//                                                                 onChanged: (bool? value) {
//                                                                   if (value ==
//                                                                       true) {
//                                                                     setState(() {
//                                                                       checkedPermissionItems.add(
//                                                                         staffDetails!
//                                                                             .data!
//                                                                             .privilages![index]
//                                                                             .permission![i]
//                                                                             .permissionId,
//                                                                       );
//                                                                       // print(checkedItems);
//                                                                     });
//                                                                   } else {
//                                                                     setState(() {
//                                                                       checkedPermissionItems.remove(
//                                                                         staffDetails!
//                                                                             .data!
//                                                                             .privilages![index]
//                                                                             .permission![i]
//                                                                             .permissionId,
//                                                                       );
//                                                                       // print(checkedItems);
//                                                                     });
//                                                                   }
//                                                                 },
//                                                                 controlAffinity:
//                                                                     ListTileControlAffinity
//                                                                         .leading,
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         );
//                                                       },
//                                                       itemCount: staffDetails!
//                                                           .data!
//                                                           .privilages![index]
//                                                           .permission!
//                                                           .length,
//                                                     ),
//                                                   ),
//                                                   headerBuilder:
//                                                       (
//                                                         BuildContext context,
//                                                         bool isExpanded,
//                                                       ) {
//                                                         return Container(
//                                                           padding:
//                                                               const EdgeInsets.all(
//                                                                 10,
//                                                               ),
//                                                           child: Row(
//                                                             mainAxisAlignment:
//                                                                 MainAxisAlignment
//                                                                     .spaceBetween,
//                                                             children: [
//                                                               Text(
//                                                                 staffDetails!
//                                                                     .data!
//                                                                     .privilages![index]
//                                                                     .categoryName
//                                                                     .toString(),
//                                                                 style: const TextStyle(
//                                                                   color: Colors
//                                                                       .black87,
//                                                                   fontSize: 15,
//                                                                   fontWeight:
//                                                                       FontWeight
//                                                                           .w400,
//                                                                 ),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                         );
//                                                       },
//                                                   isExpanded: staffDetails!
//                                                       .data!
//                                                       .privilages![index]
//                                                       .isPrivilageExpand!,
//                                                 ),
//                                               ],
//                                               expansionCallback:
//                                                   (int item, bool status) {
//                                                     setState(() {
//                                                       staffDetails!
//                                                               .data!
//                                                               .privilages![index]
//                                                               .isPrivilageExpand =
//                                                           !staffDetails!
//                                                               .data!
//                                                               .privilages![index]
//                                                               .isPrivilageExpand!;
//                                                     });
//                                                   },
//                                             ),
//                                           );
//                                         },
//                                       ),
//                                       const SizedBox(height: 20),
//                                       InkWell(
//                                         onTap: () async {
//                                           Common.showProgressDialog(
//                                             context,
//                                             "Loading..",
//                                           );
//                                           Map<String, dynamic> permissionBody =
//                                               {
//                                                 "token": token,
//                                                 'staff_id': widget.staffId,
//                                                 'permission_ids':
//                                                     checkedPermissionItems,
//                                               };
//                                           PostEditStaffPermissionModel
//                                           postPermission =
//                                               await HttpService.postEditStaffPermission(
//                                                 permissionBody,
//                                               );
//                                           if (postPermission.data == true) {
//                                             Common.toastMessaage(
//                                               postPermission.message,
//                                               Colors.green,
//                                             );
//                                             if (context.mounted) {
//                                               Navigator.pop(context);
//                                               Navigator.pop(context);
//                                             }
//                                           } else {
//                                             Common.toastMessaage(
//                                               postPermission.message,
//                                               Colors.red,
//                                             );
//                                             if (context.mounted) {
//                                               Navigator.pop(context);
//                                             }
//                                           }
//                                         },
//                                         child: Container(
//                                           width:
//                                               MediaQuery.of(
//                                                 context,
//                                               ).size.width *
//                                               0.45,
//                                           height: 40,
//                                           decoration: BoxDecoration(
//                                             color: Colors.black,
//                                             borderRadius: BorderRadius.circular(
//                                               10,
//                                             ),
//                                           ),
//                                           child: const Center(
//                                             child: Text(
//                                               'Submit',
//                                               style: TextStyle(
//                                                 fontSize: 18,
//                                                 color: Colors.white,
//                                                 fontWeight: FontWeight.w500,
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                       const SizedBox(height: 20),
//                                     ],
//                                   ),
//                                 ),
//                             ],
//                           ),
//                           isLoad == true
//                               ? Container(
//                                   width: MediaQuery.of(context).size.width,
//                                   height: MediaQuery.of(context).size.height,
//                                   color: Colors.grey.withOpacity(0.5),
//                                   child: const Center(
//                                     child: CircularProgressIndicator(),
//                                   ),
//                                 )
//                               : Container(),
//                         ],
//                       ),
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

//   Widget buildTextField(
//     String labelText,
//     String placeholder,
//     controller,
//     IconData icon, {
//     VoidCallback? onTap,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 15),
//       child: TextField(
//         controller: controller,
//         readOnly: onTap != null,
//         decoration: InputDecoration(
//           contentPadding: const EdgeInsets.only(left: 10, top: 2, bottom: 2),
//           labelText: labelText,
//           floatingLabelBehavior: FloatingLabelBehavior.always,
//           hintText: placeholder,
//           hintStyle: const TextStyle(
//             fontSize: 16,
//             fontWeight: FontWeight.bold,
//             color: Colors.black,
//           ),
//           fillColor: Colors.white,
//           filled: true,
//           prefixIcon: Icon(icon, color: Colors.grey),
//           border: const OutlineInputBorder(),
//           focusedBorder: const OutlineInputBorder(
//             borderSide: BorderSide(color: Colors.grey),
//           ),
//           labelStyle: const TextStyle(color: Colors.grey),
//         ),
//         onTap: onTap,
//       ),
//     );
//   }

//   _selectFile() {
//     showDialog<String>(
//       context: context,
//       builder: (BuildContext context) => AlertDialog(
//         title: const Text('Confirm'),
//         content: SizedBox(
//           height: MediaQuery.of(context).size.height * 0.1,
//           child: Column(
//             //crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 10),
//                 child: Row(
//                   children: [
//                     OutlinedButton(
//                       onPressed: _pickImage,
//                       child: const Icon(Icons.photo_library, size: 50),
//                     ),
//                     const Padding(
//                       padding: EdgeInsets.all(8.0),
//                       child: Text("OR"),
//                     ),
//                     OutlinedButton(
//                       onPressed: _captureImage,
//                       child: const Icon(Icons.camera_alt, size: 50),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//         actions: <Widget>[
//           TextButton(
//             onPressed: () => Navigator.pop(context, 'Cancel'),
//             child: const Text('Cancel'),
//           ),
//           TextButton(
//             onPressed: () => Navigator.pop(context, 'OK'),
//             child: const Text('OK'),
//           ),
//         ],
//       ),
//     );
//   }

//   void _pickImage() async {
//     setState(() {
//       isLoad = false;
//     });
//     try {
//       Navigator.pop(context);

//       final pickedFile = await _picker.pickImage(
//         source: ImageSource.gallery,
//         imageQuality: 100,
//       );
//       setState(() async {
//         //Common.showProgressDialog(context, "Loading..");
//         isLoad = true;
//         _imageFile = pickedFile!.path;
//         var formData = FormData.fromMap({
//           'token': token,
//           'staff_id': widget.staffId,
//           'image_status': imageSts,
//           if (_imageFile == null)
//             "staffImage": _imageFile
//           else
//             "staffImage": await MultipartFile.fromFile(_imageFile!),
//         });

//         AddUserImageModel upload = await HttpService.updateStaffImage(formData);
//         if (upload.data == true) {
//           Common.toastMessaage(upload.message, Colors.green);
//           if (mounted) {
//             getData();
//             Navigator.pop(context);
//           }
//         } else {
//           Common.toastMessaage(upload.message, Colors.red);
//           if (mounted) {
//             Navigator.pop(context, true);
//           }
//         }
//       });
//       // ignore: empty_catches
//     } catch (e) {}
//   }

//   void _captureImage() async {
//     setState(() {
//       isLoad = false;
//     });
//     try {
//       Navigator.pop(context);
//       final pickedFile = await _picker.pickImage(source: ImageSource.camera);
//       //await _picker.getImage(source: ImageSource.camera, imageQuality: 100);
//       setState(() async {
//         isLoad = true;
//         _imageFile = pickedFile!.path;
//         imageSts = true;
//         var formData = FormData.fromMap({
//           'token': token,
//           'staff_id': widget.staffId,
//           'image_status': imageSts,
//           if (_imageFile == null)
//             "staffImage": _imageFile
//           else
//             "staffImage": await MultipartFile.fromFile(_imageFile!),
//         });

//         AddUserImageModel upload = await HttpService.updateStaffImage(formData);
//         Common.toastMessaage(upload.message, Colors.green);
//         if (mounted) {
//           Navigator.pop(context);
//         }
//       });
//       // ignore: empty_catches
//     } catch (e) {}
//   }
// }
///above is old code
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:login2/models/userManagement/staffDetailsModel.dart';
import 'package:lottie/lottie.dart';
import '../../core/common.dart';
import '../../models/userManagement/addUserCommonDataModel.dart';
import '../../models/userManagement/addUserImageModel.dart';
import '../../models/userManagement/editUserBasicDetailsModel.dart';
import '../../models/userManagement/postEditStaffPermissionModel.dart';
import '../../models/userManagement/postEditStaffSubmenuModel.dart';
import '../../service/service.dart';
import 'package:login2/core/theme/app_colors.dart';

// ignore: must_be_immutable
class EditProfilePage extends StatefulWidget {
  String? staffId;

  EditProfilePage({this.staffId, super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  bool showPassword = false;
  int selectedIndex = 0;
  bool? result = true;
  String users = 'Accessible Users';
  String usersId = '';
  List checkedItems = [];

  List checkedItemsName = [];
  List checkedMenuItems = [];
  List checkedPermissionItems = [];

  StaffDetailsModel? staffDetails;
  AddUserCommonDataModel? commonDetails;
  TextEditingController name = TextEditingController();
  TextEditingController phoneNumber = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController emailId = TextEditingController();
  TextEditingController designationSingle = TextEditingController();
  String designationId = "";
  bool sts = false;
  bool permissionSts = false;
  final ImagePicker _picker = ImagePicker();
  bool? imageSts = false;
  String? _imageFile;
  bool isLoad = false;
  String? branch;
  String roleId = '';
  String multiBranch = '';
  String token = '';

  Future<void> retriveLostData() async {
    final LostData response = (await _picker.retrieveLostData()) as LostData;
    if (response.isEmpty) {
      return;
    }
    if (response.file != null) {
      setState(() {
        _imageFile = response.file!.path;
        imageSts = true;
      });
    } else {}
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getData();
  }

  getData() async {
    token = await Common.getSharedPref("token");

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

    staffDetails = await HttpService.staffDetails(token, widget.staffId);
    commonDetails = await HttpService.addUserCommonData(token);
    roleId = await Common.getSharedPref("roleId");
    multiBranch = await Common.getSharedPref("multiBranch");
    if (staffDetails != null) {
      setState(() {
        if (staffDetails!.data!.branchId.toString() != '') {
          branch = staffDetails!.data!.branchId.toString();
        }

        name.text = staffDetails!.data!.staffName!;
        phoneNumber.text = staffDetails!.data!.phoneNo.toString();
        emailId.text = staffDetails!.data!.email.toString();

        if (staffDetails!.data!.staffIds!.isNotEmpty) {
          for (int a = 0; a < staffDetails!.data!.staffIds!.length; a++) {
            checkedItems.add(staffDetails!.data!.staffIds![a]);
            checkedItemsName.add(staffDetails!.data!.staffNames![a]);
          }
        }
        for (int i = 0; i < staffDetails!.data!.menuList!.length; i++) {
          if (staffDetails!.data!.menuList![i].isAvailable == true) {
            for (
              int j = 0;
              j < staffDetails!.data!.menuList![i].subMenu!.length;
              j++
            ) {
              if (staffDetails!.data!.menuList![i].subMenu![j].isChecked ==
                  true) {
                setState(() {
                  checkedMenuItems.add(
                    staffDetails!.data!.menuList![i].subMenu![j].id,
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

        if (staffDetails!.data!.privilages!.isNotEmpty) {
          for (int a = 0; a < staffDetails!.data!.privilages!.length; a++) {
            if (staffDetails!.data!.privilages![a].isPrivilageAvailable ==
                true) {
              for (
                int b = 0;
                b < staffDetails!.data!.privilages![a].permission!.length;
                b++
              ) {
                if (staffDetails!
                        .data!
                        .privilages![a]
                        .permission![b]
                        .isselected ==
                    true) {
                  setState(() {
                    checkedPermissionItems.add(
                      staffDetails!
                          .data!
                          .privilages![a]
                          .permission![b]
                          .permissionId,
                    );
                    permissionSts = true;
                  });
                } else {
                  setState(() {
                    permissionSts = true;
                  });
                }
              }
            } else {
              setState(() {
                permissionSts = true;
              });
            }
          }
        } else {
          setState(() {
            permissionSts = true;
          });
        }
      });
    }
  }

  Widget _buildTabPill({required String label, required int index}) {
    final bool isActive = selectedIndex == index;
    return InkWell(
      borderRadius: BorderRadius.circular(9),
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          border: Border.all(
            color: isActive ? AppColors.primaryColor : AppColors.outlineVariant,
          ),
          color: isActive ? AppColors.primaryContainer : AppColors.screenBg,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: isActive
                  ? AppColors.primaryDark
                  : AppColors.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSubmitButton({
    required VoidCallback onTap,
    String text = 'Submit',
  }) {
    return SizedBox(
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
        onPressed: onTap,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 15,
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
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
                            'Edit Staff',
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
            body: staffDetails != null && sts == true && permissionSts == true
                ? SingleChildScrollView(
                    padding: const EdgeInsets.only(bottom: 24),
                    child: IgnorePointer(
                      ignoring: isLoad,
                      child: Stack(
                        children: [
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: double.infinity,
                                color: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 10,
                                ),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                  ),
                                  child: Row(
                                    children: [
                                      _buildTabPill(
                                        label: 'Basic Details',
                                        index: 0,
                                      ),
                                      const SizedBox(width: 8),
                                      _buildTabPill(
                                        label: 'Manage Modules',
                                        index: 1,
                                      ),
                                      const SizedBox(width: 8),
                                      _buildTabPill(
                                        label: 'Manage Privileges',
                                        index: 2,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const Divider(
                                height: 1,
                                color: AppColors.outlineVariant,
                              ),
                              if (selectedIndex == 0)
                                Container(
                                  padding: const EdgeInsets.fromLTRB(
                                    12,
                                    16,
                                    12,
                                    12,
                                  ),
                                  child: GestureDetector(
                                    onTap: () {
                                      FocusScope.of(context).unfocus();
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(16),
                                        border: Border.all(
                                          color: AppColors.outlineVariant
                                              .withValues(alpha: 0.8),
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppColors.primaryColor
                                                .withValues(alpha: 0.04),
                                            blurRadius: 8,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: ListView(
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        children: [
                                          Center(
                                            child: Stack(
                                              children: [
                                                Container(
                                                  width: 108,
                                                  height: 108,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                      width: 3,
                                                      color: AppColors
                                                          .primaryContainer,
                                                    ),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        spreadRadius: 1,
                                                        blurRadius: 8,
                                                        color: AppColors
                                                            .primaryColor
                                                            .withValues(
                                                              alpha: 0.12,
                                                            ),
                                                        offset: const Offset(
                                                          0,
                                                          4,
                                                        ),
                                                      ),
                                                    ],
                                                    color: AppColors
                                                        .primaryContainer,
                                                    shape: BoxShape.circle,
                                                    image: DecorationImage(
                                                      fit: BoxFit.cover,
                                                      image: NetworkImage(
                                                        staffDetails!
                                                            .data!
                                                            .proPicThumb
                                                            .toString(),
                                                      ),
                                                    ),
                                                  ),
                                                  child: isLoad == true
                                                      ? const CircularProgressIndicator(
                                                          color: AppColors
                                                              .primaryColor,
                                                        )
                                                      : null,
                                                ),
                                                Positioned(
                                                  bottom: 0,
                                                  right: 0,
                                                  child: InkWell(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          20,
                                                        ),
                                                    onTap: _selectFile,
                                                    child: Container(
                                                      height: 36,
                                                      width: 36,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        border: Border.all(
                                                          width: 2.5,
                                                          color: Colors.white,
                                                        ),
                                                        color: AppColors
                                                            .primaryColor,
                                                      ),
                                                      child: const Icon(
                                                        Icons.edit,
                                                        size: 17,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 24),
                                          multiBranch == 'true' && roleId == '2'
                                              ? Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                        bottom: 14,
                                                      ),
                                                  child: DropdownButtonFormField(
                                                    value: branch,
                                                    onChanged: (value) {
                                                      setState(() {
                                                        branch = value
                                                            .toString();
                                                      });
                                                    },
                                                    items: commonDetails!
                                                        .data!
                                                        .branch!
                                                        .map((data) {
                                                          return DropdownMenuItem<
                                                            String
                                                          >(
                                                            value: data.branchId
                                                                .toString(),
                                                            child: Text(
                                                              data.branchName
                                                                  .toString(),
                                                              style: const TextStyle(
                                                                fontSize: 13.5,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                color: AppColors
                                                                    .onSurface,
                                                              ),
                                                            ),
                                                          );
                                                        })
                                                        .toList(),
                                                    decoration: InputDecoration(
                                                      fillColor:
                                                          AppColors.screenBg,
                                                      filled: true,
                                                      enabledBorder: OutlineInputBorder(
                                                        borderSide:
                                                            const BorderSide(
                                                              color: AppColors
                                                                  .outlineVariant,
                                                            ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              11,
                                                            ),
                                                      ),
                                                      focusedBorder: OutlineInputBorder(
                                                        borderSide:
                                                            const BorderSide(
                                                              color: AppColors
                                                                  .primaryColor,
                                                              width: 1.4,
                                                            ),
                                                        borderRadius:
                                                            BorderRadius.circular(
                                                              11,
                                                            ),
                                                      ),
                                                      labelText:
                                                          'Select Branch',
                                                      prefixIcon: const Icon(
                                                        Icons
                                                            .arrow_drop_down_circle_outlined,
                                                        size: 19,
                                                        color: AppColors
                                                            .secondaryColor,
                                                      ),
                                                      labelStyle: const TextStyle(
                                                        color: AppColors
                                                            .onSurfaceVariant,
                                                      ),
                                                      contentPadding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 10,
                                                            vertical: 8,
                                                          ),
                                                    ),
                                                  ),
                                                )
                                              : const SizedBox(),
                                          buildTextField(
                                            "Full Name",
                                            staffDetails!.data!.staffName
                                                .toString(),
                                            name,
                                            Icons.person_outline,
                                          ),
                                          buildTextField(
                                            "Phone Number",
                                            staffDetails!.data!.phoneNo
                                                .toString(),
                                            phoneNumber,
                                            Icons.phone_android_rounded,
                                          ),
                                          buildTextField(
                                            "E-mail",
                                            staffDetails!.data!.email
                                                .toString(),
                                            emailId,
                                            Icons.email_outlined,
                                          ),
                                          buildTextField(
                                            "Designation",
                                            staffDetails!
                                                .data!
                                                .designationsingle
                                                .toString(),
                                            designationSingle,
                                            Icons.work_outline,
                                            onTap: () {
                                              if (staffDetails
                                                          ?.data
                                                          ?.designationList ==
                                                      null ||
                                                  staffDetails!
                                                      .data!
                                                      .designationList!
                                                      .isEmpty) {
                                                ScaffoldMessenger.of(
                                                  context,
                                                ).showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                      "No designations available",
                                                    ),
                                                  ),
                                                );
                                                return;
                                              }

                                              showDialog(
                                                context: context,
                                                builder: (BuildContext ctx) {
                                                  return AlertDialog(
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            16,
                                                          ),
                                                    ),
                                                    title: const Text(
                                                      "Change Designation",
                                                      style: TextStyle(
                                                        fontSize: 16,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                    ),
                                                    content: SizedBox(
                                                      width: double.maxFinite,
                                                      child: ListView.separated(
                                                        shrinkWrap:
                                                            true, // Makes the dialog only as tall as needed
                                                        itemCount: staffDetails!
                                                            .data!
                                                            .designationList!
                                                            .length,
                                                        separatorBuilder:
                                                            (
                                                              _,
                                                              __,
                                                            ) => const Divider(
                                                              height: 1,
                                                              color: AppColors
                                                                  .outlineVariant,
                                                            ),
                                                        itemBuilder: (context, index) {
                                                          DesignationList
                                                          designation =
                                                              staffDetails!
                                                                  .data!
                                                                  .designationList![index];

                                                          return ListTile(
                                                            leading: const Icon(
                                                              Icons
                                                                  .work_outline,
                                                              color: AppColors
                                                                  .primaryColor,
                                                            ),
                                                            title: Text(
                                                              designation
                                                                      .designation ??
                                                                  "Unknown",
                                                              style: const TextStyle(
                                                                fontSize: 14,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w600,
                                                                color: AppColors
                                                                    .onSurface,
                                                              ),
                                                            ),
                                                            onTap: () {
                                                              setState(() {
                                                                designationSingle
                                                                        .text =
                                                                    designation
                                                                        .designation ??
                                                                    "";

                                                                designationId =
                                                                    designation
                                                                        .designationId ??
                                                                    "";
                                                              });
                                                              Navigator.pop(
                                                                ctx,
                                                              ); // Close the dialog
                                                            },
                                                          );
                                                        },
                                                      ),
                                                    ),
                                                  );
                                                },
                                              );
                                            },
                                          ),
                                          Container(
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color: AppColors.screenBg,
                                              borderRadius:
                                                  BorderRadius.circular(11),
                                              border: Border.all(
                                                color: AppColors.outlineVariant,
                                              ),
                                            ),
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    const Text(
                                                      'Accessible Users',
                                                      style: TextStyle(
                                                        fontSize: 13.5,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                        color:
                                                            AppColors.onSurface,
                                                      ),
                                                    ),
                                                    InkWell(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            6,
                                                          ),
                                                      onTap: () {
                                                        showDialog(
                                                          context: context,
                                                          builder: (BuildContext ctx) {
                                                            return AlertDialog(
                                                              shape: RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadius.circular(
                                                                      16,
                                                                    ),
                                                              ),
                                                              scrollable: true,
                                                              title: const Text(
                                                                'Accessible Users',
                                                                style: TextStyle(
                                                                  fontSize: 16,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w700,
                                                                ),
                                                              ),
                                                              content: SizedBox(
                                                                height:
                                                                    MediaQuery.of(
                                                                      context,
                                                                    ).size.height *
                                                                    .32,
                                                                width:
                                                                    MediaQuery.of(
                                                                      context,
                                                                    ).size.height *
                                                                    .8,
                                                                child: ListView.builder(
                                                                  shrinkWrap:
                                                                      true,
                                                                  itemCount:
                                                                      commonDetails!
                                                                          .data!
                                                                          .users!
                                                                          .length,
                                                                  itemBuilder: (context, ind) {
                                                                    return CheckboxListTile(
                                                                      activeColor:
                                                                          AppColors
                                                                              .primaryColor,
                                                                      title: SizedBox(
                                                                        width:
                                                                            200,
                                                                        child: Text(
                                                                          commonDetails!
                                                                              .data!
                                                                              .users![ind]
                                                                              .staffName
                                                                              .toString(),
                                                                          style: const TextStyle(
                                                                            color:
                                                                                AppColors.onSurface,
                                                                            fontWeight:
                                                                                FontWeight.w500,
                                                                            fontSize:
                                                                                14,
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      value: checkedItems.contains(
                                                                        commonDetails!
                                                                            .data!
                                                                            .users![ind]
                                                                            .userId
                                                                            .toString(),
                                                                      ),
                                                                      onChanged:
                                                                          (
                                                                            bool?
                                                                            value,
                                                                          ) {
                                                                            if (value ==
                                                                                true) {
                                                                              setState(
                                                                                () {
                                                                                  checkedItems.add(
                                                                                    commonDetails!.data!.users![ind].userId.toString(),
                                                                                  );
                                                                                  checkedItemsName.add(
                                                                                    commonDetails!.data!.users![ind].staffName.toString(),
                                                                                  );

                                                                                  Navigator.pop(
                                                                                    ctx,
                                                                                    true,
                                                                                  );
                                                                                },
                                                                              );
                                                                            } else {
                                                                              setState(
                                                                                () {
                                                                                  checkedItems.remove(
                                                                                    commonDetails!.data!.users![ind].userId.toString(),
                                                                                  );
                                                                                  checkedItemsName.remove(
                                                                                    commonDetails!.data!.users![ind].staffName.toString(),
                                                                                  );

                                                                                  Navigator.pop(
                                                                                    ctx,
                                                                                    true,
                                                                                  );
                                                                                },
                                                                              );
                                                                            }
                                                                          },
                                                                      controlAffinity:
                                                                          ListTileControlAffinity
                                                                              .leading,
                                                                    );
                                                                  },
                                                                ),
                                                              ),
                                                            );
                                                          },
                                                        );
                                                      },
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets.all(
                                                              5,
                                                            ),
                                                        decoration: BoxDecoration(
                                                          color: AppColors
                                                              .primaryContainer,
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                7,
                                                              ),
                                                        ),
                                                        child: const Icon(
                                                          Icons.edit,
                                                          size: 16,
                                                          color: AppColors
                                                              .primaryColor,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 8),
                                                SizedBox(
                                                  height: 34,
                                                  child: ListView.builder(
                                                    scrollDirection:
                                                        Axis.horizontal,
                                                    itemCount:
                                                        checkedItemsName.length,
                                                    itemBuilder: (context, i) {
                                                      return Padding(
                                                        padding:
                                                            const EdgeInsets.only(
                                                              right: 6,
                                                            ),
                                                        child: InkWell(
                                                          onTap: () {
                                                            setState(() {});
                                                          },
                                                          child: Row(
                                                            children: [
                                                              Container(
                                                                height: 32,
                                                                decoration: BoxDecoration(
                                                                  border: Border.all(
                                                                    color: AppColors
                                                                        .outlineVariant,
                                                                  ),
                                                                  color: AppColors
                                                                      .primaryContainer,
                                                                  borderRadius: const BorderRadius.only(
                                                                    topLeft:
                                                                        Radius.circular(
                                                                          7,
                                                                        ),
                                                                    bottomLeft:
                                                                        Radius.circular(
                                                                          7,
                                                                        ),
                                                                  ),
                                                                ),
                                                                child: Center(
                                                                  child: Padding(
                                                                    padding:
                                                                        const EdgeInsets.symmetric(
                                                                          horizontal:
                                                                              9,
                                                                        ),
                                                                    child: Text(
                                                                      checkedItemsName[i],
                                                                      style: const TextStyle(
                                                                        fontSize:
                                                                            12,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        color: AppColors
                                                                            .primaryDark,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                              InkWell(
                                                                onTap: () {
                                                                  showDialog(
                                                                    context:
                                                                        context,
                                                                    builder:
                                                                        (
                                                                          BuildContext
                                                                          dialogCtx,
                                                                        ) {
                                                                          return AlertDialog(
                                                                            shape: RoundedRectangleBorder(
                                                                              borderRadius: BorderRadius.circular(
                                                                                16,
                                                                              ),
                                                                            ),
                                                                            title: const Text(
                                                                              'Please Confirm',
                                                                              style: TextStyle(
                                                                                fontWeight: FontWeight.w700,
                                                                              ),
                                                                            ),
                                                                            content: const Text(
                                                                              'Are you sure to Remove this Number?',
                                                                            ),
                                                                            actions: [
                                                                              TextButton(
                                                                                onPressed: () {
                                                                                  Navigator.of(
                                                                                    dialogCtx,
                                                                                  ).pop();
                                                                                },
                                                                                child: const Text(
                                                                                  'No',
                                                                                ),
                                                                              ),
                                                                              ElevatedButton(
                                                                                style: ElevatedButton.styleFrom(
                                                                                  backgroundColor: AppColors.error,
                                                                                  foregroundColor: Colors.white,
                                                                                ),
                                                                                onPressed: () async {
                                                                                  setState(
                                                                                    () {
                                                                                      checkedItemsName.remove(
                                                                                        checkedItemsName[i],
                                                                                      );
                                                                                      checkedItems.remove(
                                                                                        checkedItems[i],
                                                                                      );
                                                                                    },
                                                                                  );

                                                                                  Navigator.of(
                                                                                    dialogCtx,
                                                                                  ).pop();
                                                                                },
                                                                                child: const Text(
                                                                                  'Yes',
                                                                                ),
                                                                              ),
                                                                            ],
                                                                          );
                                                                        },
                                                                  );
                                                                },
                                                                child: Container(
                                                                  height: 32,
                                                                  width: 26,
                                                                  decoration: BoxDecoration(
                                                                    border: Border.all(
                                                                      color: AppColors
                                                                          .outlineVariant,
                                                                    ),
                                                                    color: Colors
                                                                        .white,
                                                                    borderRadius: const BorderRadius.only(
                                                                      topRight:
                                                                          Radius.circular(
                                                                            7,
                                                                          ),
                                                                      bottomRight:
                                                                          Radius.circular(
                                                                            7,
                                                                          ),
                                                                    ),
                                                                  ),
                                                                  child: const Icon(
                                                                    Icons.close,
                                                                    size: 15,
                                                                    color: AppColors
                                                                        .error,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const SizedBox(height: 22),
                                          _buildSubmitButton(
                                            onTap: () async {
                                              if (multiBranch == 'true' &&
                                                  roleId == '2' &&
                                                  branch == null) {
                                                Common.toastMessaage(
                                                  'Choose Branch',
                                                  Colors.red,
                                                );
                                              } else if (name.text.isEmpty) {
                                                Common.toastMessaage(
                                                  'Enter Staff Name',
                                                  Colors.red,
                                                );
                                              } else if (phoneNumber
                                                  .text
                                                  .isEmpty) {
                                                Common.toastMessaage(
                                                  'Enter Phone Number',
                                                  Colors.red,
                                                );
                                              } else {
                                                Common.showProgressDialog(
                                                  context,
                                                  "Loading..",
                                                );
                                                Map<String, dynamic> body = {
                                                  'token': token,
                                                  'phoneNumber':
                                                      phoneNumber.text,
                                                  'name': name.text,
                                                  'email': emailId.text,
                                                  'designation': designationId,
                                                  "user_list": checkedItems,
                                                  "staff_id": widget.staffId,
                                                  "branchId": branch,
                                                };
                                                EditUserBasicDetailsModel
                                                editUserBasicDetails =
                                                    await HttpService.editUserBasicData(
                                                      body,
                                                    );
                                                if (editUserBasicDetails.data ==
                                                    true) {
                                                  if (context.mounted) {
                                                    Navigator.pop(context);
                                                    Navigator.pop(context);
                                                  }
                                                } else {
                                                  if (context.mounted) {
                                                    Navigator.pop(context);
                                                  }
                                                }
                                              }
                                            },
                                          ),
                                          const SizedBox(height: 8),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              if (selectedIndex == 1)
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    12,
                                    14,
                                    12,
                                    12,
                                  ),
                                  child: Column(
                                    children: [
                                      ListView.builder(
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemCount: staffDetails!
                                            .data!
                                            .menuList!
                                            .length,
                                        itemBuilder: (BuildContext context, int index) {
                                          return Padding(
                                            padding: const EdgeInsets.only(
                                              bottom: 10,
                                            ),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                border: Border.all(
                                                  color: AppColors
                                                      .outlineVariant
                                                      .withValues(alpha: 0.8),
                                                ),
                                              ),
                                              clipBehavior: Clip.antiAlias,
                                              child: ExpansionPanelList(
                                                animationDuration:
                                                    const Duration(
                                                      milliseconds: 600,
                                                    ),
                                                dividerColor:
                                                    AppColors.outlineVariant,
                                                elevation: 0,
                                                children: [
                                                  ExpansionPanel(
                                                    backgroundColor:
                                                        Colors.white,
                                                    body: MediaQuery.removePadding(
                                                      context: context,
                                                      removeTop: true,
                                                      child: ListView.builder(
                                                        shrinkWrap: true,
                                                        physics:
                                                            const NeverScrollableScrollPhysics(),
                                                        itemBuilder: (context, i) {
                                                          return Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Expanded(
                                                                child: CheckboxListTile(
                                                                  activeColor:
                                                                      AppColors
                                                                          .primaryColor,
                                                                  title: SizedBox(
                                                                    width: 200,
                                                                    child: Text(
                                                                      staffDetails!
                                                                          .data!
                                                                          .menuList![index]
                                                                          .subMenu![i]
                                                                          .menu
                                                                          .toString(),
                                                                      style: const TextStyle(
                                                                        color: AppColors
                                                                            .onSurface,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontSize:
                                                                            13.5,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  //value:true,
                                                                  value: checkedMenuItems.contains(
                                                                    staffDetails!
                                                                        .data!
                                                                        .menuList![index]
                                                                        .subMenu![i]
                                                                        .id,
                                                                  ),
                                                                  onChanged: (bool? value) {
                                                                    if (value ==
                                                                        true) {
                                                                      setState(() {
                                                                        checkedMenuItems.add(
                                                                          staffDetails!
                                                                              .data!
                                                                              .menuList![index]
                                                                              .subMenu![i]
                                                                              .id,
                                                                        );
                                                                        // print(checkedItems);
                                                                      });
                                                                    } else {
                                                                      setState(() {
                                                                        checkedMenuItems.remove(
                                                                          staffDetails!
                                                                              .data!
                                                                              .menuList![index]
                                                                              .subMenu![i]
                                                                              .id,
                                                                        );
                                                                        // print(checkedItems);
                                                                      });
                                                                    }
                                                                  },
                                                                  controlAffinity:
                                                                      ListTileControlAffinity
                                                                          .leading,
                                                                ),
                                                              ),
                                                            ],
                                                          );
                                                        },
                                                        itemCount: staffDetails!
                                                            .data!
                                                            .menuList![index]
                                                            .subMenu!
                                                            .length,
                                                      ),
                                                    ),
                                                    headerBuilder:
                                                        (
                                                          BuildContext context,
                                                          bool isExpanded,
                                                        ) {
                                                          return Container(
                                                            padding:
                                                                const EdgeInsets.symmetric(
                                                                  horizontal:
                                                                      14,
                                                                  vertical: 12,
                                                                ),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Text(
                                                                  staffDetails!
                                                                      .data!
                                                                      .menuList![index]
                                                                      .categoryName
                                                                      .toString(),
                                                                  style: const TextStyle(
                                                                    color: AppColors
                                                                        .primaryDark,
                                                                    fontSize:
                                                                        14.5,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w700,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        },
                                                    isExpanded: staffDetails!
                                                        .data!
                                                        .menuList![index]
                                                        .isExpand!,
                                                  ),
                                                ],
                                                expansionCallback:
                                                    (int item, bool status) {
                                                      setState(() {
                                                        staffDetails!
                                                                .data!
                                                                .menuList![index]
                                                                .isExpand =
                                                            !staffDetails!
                                                                .data!
                                                                .menuList![index]
                                                                .isExpand!;
                                                      });
                                                    },
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                      const SizedBox(height: 12),
                                      _buildSubmitButton(
                                        onTap: () async {
                                          Common.showProgressDialog(
                                            context,
                                            "Loading..",
                                          );
                                          Map<String, dynamic> subMenuBody = {
                                            "token": token,
                                            'staff_id': widget.staffId,
                                            'sub_menu_id': checkedMenuItems,
                                          };
                                          PostEditStaffSubmenuModel
                                          postSubmenu =
                                              await HttpService.postEditStaffSubMenu(
                                                subMenuBody,
                                              );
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
                                        },
                                      ),
                                      const SizedBox(height: 12),
                                    ],
                                  ),
                                ),
                              if (selectedIndex == 2 &&
                                  staffDetails!.data!.privilages!.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    12,
                                    14,
                                    12,
                                    12,
                                  ),
                                  child: Column(
                                    children: [
                                      ListView.builder(
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemCount: staffDetails!
                                            .data!
                                            .privilages!
                                            .length,
                                        itemBuilder: (BuildContext context, int index) {
                                          return Padding(
                                            padding: const EdgeInsets.only(
                                              bottom: 10,
                                            ),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.white,
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                border: Border.all(
                                                  color: AppColors
                                                      .outlineVariant
                                                      .withValues(alpha: 0.8),
                                                ),
                                              ),
                                              clipBehavior: Clip.antiAlias,
                                              child: ExpansionPanelList(
                                                animationDuration:
                                                    const Duration(
                                                      milliseconds: 600,
                                                    ),
                                                dividerColor:
                                                    AppColors.outlineVariant,
                                                elevation: 0,
                                                children: [
                                                  ExpansionPanel(
                                                    backgroundColor:
                                                        Colors.white,
                                                    body: MediaQuery.removePadding(
                                                      context: context,
                                                      removeTop: true,
                                                      child: ListView.builder(
                                                        shrinkWrap: true,
                                                        physics:
                                                            const NeverScrollableScrollPhysics(),
                                                        itemBuilder: (context, i) {
                                                          return Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Expanded(
                                                                child: CheckboxListTile(
                                                                  activeColor:
                                                                      AppColors
                                                                          .primaryColor,
                                                                  title: SizedBox(
                                                                    width: 200,
                                                                    child: Text(
                                                                      staffDetails!
                                                                          .data!
                                                                          .privilages![index]
                                                                          .permission![i]
                                                                          .permission
                                                                          .toString(),
                                                                      style: const TextStyle(
                                                                        color: AppColors
                                                                            .onSurface,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        fontSize:
                                                                            13.5,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  //value:true,
                                                                  value: checkedPermissionItems.contains(
                                                                    staffDetails!
                                                                        .data!
                                                                        .privilages![index]
                                                                        .permission![i]
                                                                        .permissionId,
                                                                  ),
                                                                  onChanged: (bool? value) {
                                                                    if (value ==
                                                                        true) {
                                                                      setState(() {
                                                                        checkedPermissionItems.add(
                                                                          staffDetails!
                                                                              .data!
                                                                              .privilages![index]
                                                                              .permission![i]
                                                                              .permissionId,
                                                                        );
                                                                        // print(checkedItems);
                                                                      });
                                                                    } else {
                                                                      setState(() {
                                                                        checkedPermissionItems.remove(
                                                                          staffDetails!
                                                                              .data!
                                                                              .privilages![index]
                                                                              .permission![i]
                                                                              .permissionId,
                                                                        );
                                                                        // print(checkedItems);
                                                                      });
                                                                    }
                                                                  },
                                                                  controlAffinity:
                                                                      ListTileControlAffinity
                                                                          .leading,
                                                                ),
                                                              ),
                                                            ],
                                                          );
                                                        },
                                                        itemCount: staffDetails!
                                                            .data!
                                                            .privilages![index]
                                                            .permission!
                                                            .length,
                                                      ),
                                                    ),
                                                    headerBuilder:
                                                        (
                                                          BuildContext context,
                                                          bool isExpanded,
                                                        ) {
                                                          return Container(
                                                            padding:
                                                                const EdgeInsets.symmetric(
                                                                  horizontal:
                                                                      14,
                                                                  vertical: 12,
                                                                ),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Text(
                                                                  staffDetails!
                                                                      .data!
                                                                      .privilages![index]
                                                                      .categoryName
                                                                      .toString(),
                                                                  style: const TextStyle(
                                                                    color: AppColors
                                                                        .primaryDark,
                                                                    fontSize:
                                                                        14.5,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w700,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          );
                                                        },
                                                    isExpanded: staffDetails!
                                                        .data!
                                                        .privilages![index]
                                                        .isPrivilageExpand!,
                                                  ),
                                                ],
                                                expansionCallback: (int item, bool status) {
                                                  setState(() {
                                                    staffDetails!
                                                            .data!
                                                            .privilages![index]
                                                            .isPrivilageExpand =
                                                        !staffDetails!
                                                            .data!
                                                            .privilages![index]
                                                            .isPrivilageExpand!;
                                                  });
                                                },
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                      const SizedBox(height: 12),
                                      _buildSubmitButton(
                                        onTap: () async {
                                          Common.showProgressDialog(
                                            context,
                                            "Loading..",
                                          );
                                          Map<String, dynamic> permissionBody =
                                              {
                                                "token": token,
                                                'staff_id': widget.staffId,
                                                'permission_ids':
                                                    checkedPermissionItems,
                                              };
                                          PostEditStaffPermissionModel
                                          postPermission =
                                              await HttpService.postEditStaffPermission(
                                                permissionBody,
                                              );
                                          if (postPermission.data == true) {
                                            Common.toastMessaage(
                                              postPermission.message,
                                              Colors.green,
                                            );
                                            if (context.mounted) {
                                              Navigator.pop(context);
                                              Navigator.pop(context);
                                            }
                                          } else {
                                            Common.toastMessaage(
                                              postPermission.message,
                                              Colors.red,
                                            );
                                            if (context.mounted) {
                                              Navigator.pop(context);
                                            }
                                          }
                                        },
                                      ),
                                      const SizedBox(height: 12),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                          isLoad == true
                              ? Container(
                                  width: MediaQuery.of(context).size.width,
                                  height: MediaQuery.of(context).size.height,
                                  color: Colors.black.withValues(alpha: 0.25),
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.primaryColor,
                                    ),
                                  ),
                                )
                              : const SizedBox(),
                        ],
                      ),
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
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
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
                            backgroundColor: AppColors.buttonPrimaryBg,
                            foregroundColor: AppColors.buttonPrimaryFg,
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

  Widget buildTextField(
    String labelText,
    String placeholder,
    controller,
    IconData icon, {
    VoidCallback? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        readOnly: onTap != null,
        style: const TextStyle(
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
          color: AppColors.onSurface,
        ),
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 11,
          ),
          labelText: labelText,
          floatingLabelBehavior: FloatingLabelBehavior.always,
          hintText: placeholder,
          hintStyle: const TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
            color: AppColors.onSurface,
          ),
          fillColor: AppColors.screenBg,
          filled: true,
          prefixIcon: Icon(icon, size: 19, color: AppColors.secondaryColor),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: AppColors.outlineVariant),
            borderRadius: BorderRadius.circular(11),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(11)),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: AppColors.primaryColor,
              width: 1.4,
            ),
            borderRadius: BorderRadius.circular(11),
          ),
          labelStyle: const TextStyle(color: AppColors.onSurfaceVariant),
        ),
        onTap: onTap,
      ),
    );
  }

  _selectFile() {
    showDialog<String>(
      context: context,
      builder: (BuildContext ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Confirm',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        content: SizedBox(
          height: MediaQuery.of(context).size.height * 0.11,
          child: Column(
            //crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.screenBg,
                        side: const BorderSide(color: AppColors.outlineVariant),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(10),
                      ),
                      onPressed: _pickImage,
                      child: const Icon(
                        Icons.photo_library,
                        size: 36,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        "OR",
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        backgroundColor: AppColors.screenBg,
                        side: const BorderSide(color: AppColors.outlineVariant),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.all(10),
                      ),
                      onPressed: _captureImage,
                      child: const Icon(
                        Icons.camera_alt,
                        size: 36,
                        color: AppColors.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(ctx, 'Cancel'),
            child: const Text(
              'Cancel',
              style: TextStyle(color: AppColors.onSurfaceVariant),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.buttonPrimaryBg,
              foregroundColor: AppColors.buttonPrimaryFg,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () => Navigator.pop(ctx, 'OK'),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _pickImage() async {
    setState(() {
      isLoad = false;
    });
    try {
      Navigator.pop(context);

      final pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 100,
      );
      setState(() async {
        //Common.showProgressDialog(context, "Loading..");
        isLoad = true;
        _imageFile = pickedFile!.path;
        var formData = FormData.fromMap({
          'token': token,
          'staff_id': widget.staffId,
          'image_status': imageSts,
          if (_imageFile == null)
            "staffImage": _imageFile
          else
            "staffImage": await MultipartFile.fromFile(_imageFile!),
        });

        AddUserImageModel upload = await HttpService.updateStaffImage(formData);
        if (upload.data == true) {
          Common.toastMessaage(upload.message, Colors.green);
          if (mounted) {
            getData();
            Navigator.pop(context);
          }
        } else {
          Common.toastMessaage(upload.message, Colors.red);
          if (mounted) {
            Navigator.pop(context, true);
          }
        }
      });
      // ignore: empty_catches
    } catch (e) {}
  }

  void _captureImage() async {
    setState(() {
      isLoad = false;
    });
    try {
      Navigator.pop(context);
      final pickedFile = await _picker.pickImage(source: ImageSource.camera);
      //await _picker.getImage(source: ImageSource.camera, imageQuality: 100);
      setState(() async {
        isLoad = true;
        _imageFile = pickedFile!.path;
        imageSts = true;
        var formData = FormData.fromMap({
          'token': token,
          'staff_id': widget.staffId,
          'image_status': imageSts,
          if (_imageFile == null)
            "staffImage": _imageFile
          else
            "staffImage": await MultipartFile.fromFile(_imageFile!),
        });

        AddUserImageModel upload = await HttpService.updateStaffImage(formData);
        Common.toastMessaage(upload.message, Colors.green);
        if (mounted) {
          Navigator.pop(context);
        }
      });
      // ignore: empty_catches
    } catch (e) {}
  }
}
