// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:country_picker/country_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_contacts/flutter_contacts.dart';
// import 'package:login2/widgets/AddLeadSourceDialog.dart';
// import 'package:login2/widgets/addLeadCateoryPopup.dart';
// // import 'package:fluttercontactpicker/fluttercontactpicker.dart';
// import 'package:login2/core/theme/app_colors.dart';
// import 'package:lottie/lottie.dart';
// import 'package:url_launcher/url_launcher.dart';
// import '../../core/common.dart';
// import '../../models/commonConfigureModel.dart';
// import '../../models/lead_management/addLeadCommonDataModel.dart';
// import '../../models/lead_management/addLeadModel.dart';
// import '../../models/lead_management/checkLeadPhoneNumberModel.dart';
// import '../../models/lead_management/leadSubTypeModel.dart';
// import '../../service/service.dart';

// // ignore: must_be_immutable
// class AddLeads extends StatefulWidget {
//   String? token;
//   String? page;
//   String? leadMasterId;
//   String? clientName;
//   String? phoneNumber;
//   String? fromDate;
//   String? toDate;
//   bool? editLead;
//   bool? deleteLead;
//   bool? cloudCall;
//   String? countryCode;
//   String? address;

//   AddLeads(
//     this.token, {
//     super.key,
//     this.page,
//     this.leadMasterId,
//     this.clientName,
//     this.phoneNumber,
//     this.fromDate,
//     this.toDate,
//     this.editLead,
//     this.deleteLead,
//     this.cloudCall,
//     this.countryCode,
//     this.address,
//   });

//   @override
//   State<AddLeads> createState() => _AddLeadsState();
// }

// class _AddLeadsState extends State<AddLeads> {
//   GlobalKey<FormState> globalKey = GlobalKey<FormState>();
//   AddLeadCommonDataModel? commonDetails;
//   CommonConfigureModel? configure;
//   LeadSubTypeModel? leadSubTypeList;
//   bool? result = true;
//   bool? result1 = true;
//   String leadType = 'Lead Category';
//   String leadTypeId = '';
//   String leadSubType = 'Lead Sub Category';
//   String leadSubTypeId = '';
//   String assignStaff = 'Assign Staff';
//   String assignStaffId = '';
//   String callResult = 'New';
//   String callResultId = '1';
//   String leadSource = 'Direct Entry';
//   String leadSourceId = "1";
//   String priority = 'Normal';
//   String priorityId = '2';
//   String? contactPermission = '';
//   TextEditingController clientName = TextEditingController();
//   TextEditingController contactNo = TextEditingController();
//   TextEditingController cost = TextEditingController();
//   TextEditingController address = TextEditingController();
//   TextEditingController remark = TextEditingController();
//   TextEditingController leadTypeVal = TextEditingController();
//   TextEditingController leadSubTypeVal = TextEditingController();
//   TextEditingController assignStaffVal = TextEditingController();
//   TextEditingController priorityVal = TextEditingController();
//   TextEditingController timeBefore = TextEditingController(text: '10');
//   TextEditingController callResultVal = TextEditingController();
//   TextEditingController leadSourceVal = TextEditingController();
//   String? nextFollowupDate = '';
//   TextEditingController nextFollowupDate1 = TextEditingController();
//   final List<TextEditingController> _controllers = [];
//   List descriptions = [];
//   var code = '91';
//   String roleId = '';
//   String multiBranch = '';
//   String? branch;
//   bool checked = false;
//   void toggleTextFieldVisibility() {
//     setState(() {
//       checked = !checked;
//     });
//   }

//   @override
//   void initState() {
//     super.initState();
//     clientName.text = widget.clientName ?? "";
//     contactNo.text = trimPlus91(widget.phoneNumber ?? "");
//     address.text = widget.address ?? "";
//     getData();
//   }

//   String trimPlus91(String mobileNumber) {
//     if (mobileNumber.startsWith('+91')) {
//       return mobileNumber.substring(3);
//     } else if (mobileNumber.startsWith('91')) {
//       return mobileNumber.substring(2);
//     } else {
//       return mobileNumber;
//     }
//   }

//   getData() async {
//     contactPermission = await Common.getSharedPref("getContactPermission");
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
//     assignStaff = await Common.getSharedPref("name");
//     assignStaffId = await Common.getSharedPref("userId");
//     roleId = await Common.getSharedPref("roleId");
//     multiBranch = await Common.getSharedPref("multiBranch");
//     setState(() {
//       result = result1;
//     });
//     commonDetails = await HttpService.addLeadCommonData(widget.token);
//     if (commonDetails != null) {
//       code = commonDetails!.data.countryCode.toString();
//       setState(() {});
//       configure = await HttpService.configure(widget.token);
//       if (configure != null) {
//         setState(() {});
//       }
//     }
//   }

//   String getYmdFromDmy(String dmy) {
//     if (dmy.isEmpty) return dmy;
//     final split = dmy.split("-");
//     return "${split[2]}-${split[1]}-${split[0]}";
//   }

//   @override
//   Widget build(BuildContext context) {
//     leadTypeVal.text = leadType;
//     leadSubTypeVal.text = leadSubType;
//     assignStaffVal.text = assignStaff;
//     priorityVal.text = priority;
//     callResultVal.text = callResult;
//     leadSourceVal.text = leadSource;
//     if (widget.page == 'leadDetails') {
//       clientName.text = widget.clientName.toString();
//       final myString = widget.phoneNumber;
//       int countryCodeLengt = widget.countryCode!.length;
//       contactNo.text = myString!.substring(countryCodeLengt);
//       //contactNo.text = widget.phoneNumber.toString();
//     }
//     return result == true
//         ? Scaffold(
//             backgroundColor: Colors.white,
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
//                               // if (widget.page == 'NavigationBar') {
//                               //   Navigator.of(context).push(
//                               //     MaterialPageRoute(
//                               //         builder: (context) =>
//                               //             HomePage(widget.token)),
//                               //   );
//                               // } else if (widget.page == 'leadDetails') {
//                               //   Navigator.push(
//                               //     context,
//                               //     MaterialPageRoute(
//                               //         builder: (context) => LeadDetails(
//                               //               widget.token!,
//                               //               widget.editLead!,
//                               //               widget.deleteLead!,
//                               //               widget.cloudCall!,
//                               //               widget.leadMasterId!,
//                               //               pageName: widget.page,
//                               //               fromDate: widget.fromDate,
//                               //               toDate: widget.toDate,
//                               //             )),
//                               //   );
//                               // } else {
//                               //   Navigator.push(
//                               //     context,
//                               //     MaterialPageRoute(
//                               //         builder: (context) =>
//                               //             Dashboard(widget.token)),
//                               //   );
//                               // }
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
//                             'Add Leads',
//                             style: TextStyle(color: Colors.white, fontSize: 18),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             body: commonDetails != null && configure != null
//                 ? SingleChildScrollView(
//                     child: configure!.data!.isExpired == false
//                         ? Form(
//                             key: globalKey,
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.start,
//                               children: [
//                                 multiBranch == 'true' && roleId == '2'
//                                     ? Padding(
//                                         padding: const EdgeInsets.only(
//                                           left: 10,
//                                           right: 10,
//                                           top: 20,
//                                         ),
//                                         child: DropdownButtonFormField(
//                                           value: branch,
//                                           onChanged: (value) async {
//                                             setState(() {
//                                               branch = value.toString();
//                                             });
//                                             commonDetails =
//                                                 await HttpService.addLeadCommonData(
//                                                   widget.token,
//                                                   branchId: branch,
//                                                 );
//                                             setState(() {});
//                                           },
//                                           items: commonDetails!.data.branch.map(
//                                             (data) {
//                                               return DropdownMenuItem<String>(
//                                                 value: data.branchId.toString(),
//                                                 child: Text(
//                                                   data.branchName.toString(),
//                                                 ),
//                                               );
//                                             },
//                                           ).toList(),
//                                           decoration: InputDecoration(
//                                             border: OutlineInputBorder(
//                                               // Custom border
//                                               borderRadius:
//                                                   BorderRadius.circular(5),
//                                             ),
//                                             labelText: 'Select Branch',
//                                             prefixIcon: const Icon(
//                                               Icons
//                                                   .arrow_drop_down_circle_outlined,
//                                               color: Colors.grey,
//                                             ),
//                                             labelStyle: const TextStyle(
//                                               color: Colors.grey,
//                                             ),
//                                             contentPadding:
//                                                 const EdgeInsets.only(
//                                                   left: 10,
//                                                   top: 2,
//                                                   bottom: 2,
//                                                 ),
//                                           ),
//                                         ),
//                                       )
//                                     : const SizedBox(height: 20),
//                                 Padding(
//                                   padding: const EdgeInsets.only(
//                                     left: 10,
//                                     right: 10,
//                                     top: 15,
//                                   ),
//                                   child: Row(
//                                     children: [
//                                       Expanded(
//                                         child: TextFormField(
//                                           controller: clientName,
//                                           decoration: const InputDecoration(
//                                             contentPadding: EdgeInsets.only(
//                                               left: 10,
//                                               top: 2,
//                                               bottom: 2,
//                                             ),
//                                             labelText: 'Customer Name *',
//                                             fillColor: Colors.white,
//                                             filled: true,
//                                             prefixIcon: Icon(
//                                               Icons.person,
//                                               color: Colors.grey,
//                                             ),
//                                             border: OutlineInputBorder(),
//                                             focusedBorder: OutlineInputBorder(
//                                               borderSide: BorderSide(
//                                                 color: Colors.grey,
//                                               ),
//                                             ),
//                                             labelStyle: TextStyle(
//                                               color: Colors.grey,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                       const SizedBox(width: 10),
//                                       GestureDetector(
//                                         onTap: () async {
//                                           if (contactPermission == 'true') {
//                                             selectContact();
//                                           } else {
//                                             contactPermissionDialog(context);
//                                           }
//                                         },
//                                         child: Container(
//                                           height: 45,
//                                           width: 60,
//                                           decoration: BoxDecoration(
//                                             gradient: AppColors.primaryGradient,
//                                             borderRadius: BorderRadius.circular(
//                                               7,
//                                             ),
//                                           ),
//                                           child: const Padding(
//                                             padding: EdgeInsets.all(8.0),
//                                             child: Icon(
//                                               Icons.contacts,
//                                               color: Colors.white,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 const SizedBox(height: 15),
//                                 Padding(
//                                   padding: const EdgeInsets.only(
//                                     left: 10,
//                                     right: 10,
//                                   ),
//                                   child: SizedBox(
//                                     child: TextFormField(
//                                       controller: contactNo,
//                                       keyboardType: TextInputType.number,
//                                       decoration: InputDecoration(
//                                         contentPadding: const EdgeInsets.only(
//                                           left: 10,
//                                           top: 2,
//                                           bottom: 2,
//                                         ),
//                                         labelText: 'Contact Number *',
//                                         fillColor: Colors.white,
//                                         filled: true,
//                                         prefix: GestureDetector(
//                                           onTap: () {
//                                             showCountryPicker(
//                                               context: context,
//                                               searchAutofocus: false,
//                                               showPhoneCode: true,
//                                               // optional. Shows phone code before the country name.
//                                               onSelect: (Country country) {
//                                                 setState(() {
//                                                   code = country.phoneCode;
//                                                 });
//                                                 // flag = country.flagEmoji;
//                                                 // print(countryPickerController.code.value);
//                                                 // print(flag);
//                                               },
//                                             );
//                                           },
//                                           child: Padding(
//                                             padding: const EdgeInsets.only(
//                                               left: 5,
//                                             ),
//                                             child: SizedBox(
//                                               // color: Colors.blue,
//                                               width: 70,
//                                               // width: MediaQuery.of(context).size.width/3.5,
//                                               child: Row(
//                                                 children: [
//                                                   Text("+$code"),
//                                                   const Icon(
//                                                     Icons.arrow_drop_down,
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                         border: const OutlineInputBorder(),
//                                         focusedBorder: const OutlineInputBorder(
//                                           borderSide: BorderSide(
//                                             color: Colors.grey,
//                                           ),
//                                         ),
//                                         labelStyle: const TextStyle(
//                                           color: Colors.grey,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 15),
//                                 Padding(
//                                   padding: const EdgeInsets.only(
//                                     left: 10,
//                                     right: 10,
//                                   ),
//                                   child: Row(
//                                     children: [
//                                       SizedBox(
//                                         width:
//                                             MediaQuery.of(context).size.width *
//                                             0.45,
//                                         child: TextFormField(
//                                           controller: assignStaffVal,
//                                           onTap: () {
//                                             showDialog(
//                                               context: context,
//                                               builder: (BuildContext context) {
//                                                 return AlertDialog(
//                                                   scrollable: true,
//                                                   title: const Text(
//                                                     'Assign Staff',
//                                                   ),
//                                                   content: Column(
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment.start,
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     children: [
//                                                       SizedBox(
//                                                         width:
//                                                             MediaQuery.of(
//                                                               context,
//                                                             ).size.height *
//                                                             .8,
//                                                         child:
//                                                             //     ListView.builder(
//                                                             //   shrinkWrap: true,
//                                                             //   itemCount:
//                                                             //       commonDetails!
//                                                             //           .data
//                                                             //           .transferStaffs
//                                                             //           .length,
//                                                             //   itemBuilder:
//                                                             //       (context, ind) {
//                                                             //     return InkWell(
//                                                             //       onTap: () {
//                                                             //         setState(() {
//                                                             //           assignStaff = commonDetails!
//                                                             //               .data
//                                                             //               .transferStaffs[
//                                                             //                   ind]
//                                                             //               .tranStaffName
//                                                             //               .toString();
//                                                             //           assignStaffId = commonDetails!
//                                                             //               .data
//                                                             //               .transferStaffs[
//                                                             //                   ind]
//                                                             //               .tranStaffId
//                                                             //               .toString();
//                                                             //           Navigator.pop(
//                                                             //               context,
//                                                             //               true);
//                                                             //         });
//                                                             //       },
//                                                             //       child: SizedBox(
//                                                             //         height: 50,
//                                                             //         child: Text(
//                                                             //           commonDetails!
//                                                             //               .data
//                                                             //               .transferStaffs[
//                                                             //                   ind]
//                                                             //               .tranStaffName
//                                                             //               .toString(),
//                                                             //           style: const TextStyle(
//                                                             //               fontSize:
//                                                             //                   18),
//                                                             //         ),
//                                                             //       ),
//                                                             //     );
//                                                             //   },
//                                                             // ),
//                                                             ListView.builder(
//                                                               shrinkWrap: true,
//                                                               itemCount:
//                                                                   commonDetails!
//                                                                       .data
//                                                                       .staff
//                                                                       .length,
//                                                               itemBuilder: (context, ind) {
//                                                                 return InkWell(
//                                                                   onTap: () {
//                                                                     setState(() {
//                                                                       assignStaff = commonDetails!
//                                                                           .data
//                                                                           .staff[ind]
//                                                                           .staffName
//                                                                           .toString();
//                                                                       assignStaffId = commonDetails!
//                                                                           .data
//                                                                           .staff[ind]
//                                                                           .userId
//                                                                           .toString();
//                                                                       Navigator.pop(
//                                                                         context,
//                                                                         true,
//                                                                       );
//                                                                     });
//                                                                   },
//                                                                   child: SizedBox(
//                                                                     height: 50,
//                                                                     child: Text(
//                                                                       commonDetails!
//                                                                           .data
//                                                                           .staff[ind]
//                                                                           .staffName
//                                                                           .toString(),
//                                                                       style: const TextStyle(
//                                                                         fontSize:
//                                                                             18,
//                                                                       ),
//                                                                     ),
//                                                                   ),
//                                                                 );
//                                                               },
//                                                             ),
//                                                       ),
//                                                       InkWell(
//                                                         onTap: () {
//                                                           setState(() {
//                                                             assignStaff =
//                                                                 'Un Assigned';
//                                                             assignStaffId = '';
//                                                             Navigator.pop(
//                                                               context,
//                                                               true,
//                                                             );
//                                                           });
//                                                         },
//                                                         child: const SizedBox(
//                                                           height: 50,
//                                                           child: Text(
//                                                             // 'Un Assigned',
//                                                             '',
//                                                             style: TextStyle(
//                                                               fontSize: 18,
//                                                             ),
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 );
//                                               },
//                                             );
//                                           },
//                                           maxLines: 1,
//                                           readOnly: true,
//                                           decoration: const InputDecoration(
//                                             contentPadding: EdgeInsets.only(
//                                               left: 10,
//                                               top: 2,
//                                               bottom: 2,
//                                             ),
//                                             labelText: 'Assign Staff',
//                                             fillColor: Colors.white,
//                                             filled: true,
//                                             prefixIcon: Icon(
//                                               Icons.person,
//                                               color: Colors.grey,
//                                             ),
//                                             border: OutlineInputBorder(),
//                                             focusedBorder: OutlineInputBorder(
//                                               borderSide: BorderSide(
//                                                 color: Colors.grey,
//                                               ),
//                                             ),
//                                             labelStyle: TextStyle(
//                                               color: Colors.grey,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                       const SizedBox(width: 15),
//                                       SizedBox(
//                                         width:
//                                             MediaQuery.of(context).size.width *
//                                             0.45,
//                                         child: TextFormField(
//                                           controller: cost,
//                                           keyboardType: TextInputType.number,
//                                           decoration: const InputDecoration(
//                                             contentPadding: EdgeInsets.only(
//                                               left: 10,
//                                               top: 2,
//                                               bottom: 2,
//                                             ),
//                                             labelText: 'Cost',
//                                             fillColor: Colors.white,
//                                             filled: true,
//                                             prefixIcon: Icon(
//                                               Icons.currency_rupee,
//                                               color: Colors.grey,
//                                             ),
//                                             border: OutlineInputBorder(),
//                                             focusedBorder: OutlineInputBorder(
//                                               borderSide: BorderSide(
//                                                 color: Colors.grey,
//                                               ),
//                                             ),
//                                             labelStyle: TextStyle(
//                                               color: Colors.grey,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                                 const SizedBox(height: 15),

//                                 //already working without quick add

//                                 // Padding(
//                                 //   padding: const EdgeInsets.only(
//                                 //       left: 10, right: 10),
//                                 //   child: TextFormField(
//                                 //     controller: leadTypeVal,
//                                 //     onTap: () {
//                                 //       showDialog(
//                                 //           context: context,
//                                 //           builder: (BuildContext context) {
//                                 //             return AlertDialog(
//                                 //               scrollable: true,
//                                 //               title:
//                                 //                   const Text('Lead Category'),
//                                 //               content: SizedBox(
//                                 //                 width: MediaQuery.of(context)
//                                 //                         .size
//                                 //                         .width *
//                                 //                     .8,
//                                 //                 height: MediaQuery.of(context)
//                                 //                         .size
//                                 //                         .height *
//                                 //                     .46,
//                                 //                 child: ListView.builder(
//                                 //                   shrinkWrap: true,
//                                 //                   itemCount: commonDetails!
//                                 //                       .data.leadCategory.length,
//                                 //                   itemBuilder: (context, ind) {
//                                 //                     return InkWell(
//                                 //                       onTap: () async {
//                                 //                         leadSubTypeList =
//                                 //                             await HttpService.leadSubType(
//                                 //                                 commonDetails!
//                                 //                                     .data
//                                 //                                     .leadCategory[
//                                 //                                         ind]
//                                 //                                     .leadCategoryId
//                                 //                                     .toString());
//                                 //                         setState(() {
//                                 //                           leadSubType =
//                                 //                               'Lead Sub Category';
//                                 //                           leadSubTypeId = '';
//                                 //                           leadType =
//                                 //                               commonDetails!
//                                 //                                   .data
//                                 //                                   .leadCategory[
//                                 //                                       ind]
//                                 //                                   .leadCategory
//                                 //                                   .toString();
//                                 //                           leadTypeId =
//                                 //                               commonDetails!
//                                 //                                   .data
//                                 //                                   .leadCategory[
//                                 //                                       ind]
//                                 //                                   .leadCategoryId
//                                 //                                   .toString();
//                                 //                           Navigator.pop(
//                                 //                               context, true);
//                                 //                         });
//                                 //                       },
//                                 //                       child: SizedBox(
//                                 //                         height: 50,
//                                 //                         child: Text(
//                                 //                           commonDetails!
//                                 //                               .data
//                                 //                               .leadCategory[ind]
//                                 //                               .leadCategory
//                                 //                               .toString(),
//                                 //                           style:
//                                 //                               const TextStyle(
//                                 //                                   fontSize: 18),
//                                 //                         ),
//                                 //                       ),
//                                 //                     );
//                                 //                   },
//                                 //                 ),
//                                 //               ),
//                                 //             );
//                                 //           });
//                                 //     },
//                                 //     maxLines: 1,
//                                 //     readOnly: true,
//                                 //     decoration: const InputDecoration(
//                                 //         contentPadding: EdgeInsets.only(
//                                 //             left: 10, top: 2, bottom: 2),
//                                 //         labelText: 'Lead Category',
//                                 //         fillColor: Colors.white,
//                                 //         filled: true,
//                                 //         prefixIcon: Icon(
//                                 //             Icons
//                                 //                 .arrow_drop_down_circle_outlined,
//                                 //             color: Colors.grey),
//                                 //         border: OutlineInputBorder(),
//                                 //         focusedBorder: OutlineInputBorder(
//                                 //           borderSide:
//                                 //               BorderSide(color: Colors.grey),
//                                 //         ),
//                                 //         labelStyle:
//                                 //             TextStyle(color: Colors.grey)),
//                                 //   ),
//                                 // ),

//                                 //already working without quick add
//                                 Padding(
//                                   padding: const EdgeInsets.symmetric(
//                                     horizontal: 10,
//                                   ),
//                                   child: Row(
//                                     children: [
//                                       Expanded(
//                                         child: TextFormField(
//                                           controller: leadTypeVal,
//                                           onTap: () {
//                                             showDialog(
//                                               context: context,
//                                               builder: (BuildContext context) {
//                                                 return AlertDialog(
//                                                   scrollable: true,
//                                                   title: const Text(
//                                                     'Lead Category',
//                                                   ),
//                                                   content: SizedBox(
//                                                     width:
//                                                         MediaQuery.of(
//                                                           context,
//                                                         ).size.width *
//                                                         .8,
//                                                     height:
//                                                         MediaQuery.of(
//                                                           context,
//                                                         ).size.height *
//                                                         .46,
//                                                     child: ListView.builder(
//                                                       shrinkWrap: true,
//                                                       itemCount: commonDetails!
//                                                           .data
//                                                           .leadCategory
//                                                           .length,
//                                                       itemBuilder: (context, ind) {
//                                                         return InkWell(
//                                                           onTap: () async {
//                                                             leadSubTypeList =
//                                                                 await HttpService.leadSubType(
//                                                                   commonDetails!
//                                                                       .data
//                                                                       .leadCategory[ind]
//                                                                       .leadCategoryId
//                                                                       .toString(),
//                                                                 );
//                                                             setState(() {
//                                                               leadSubType =
//                                                                   'Lead Sub Category';
//                                                               leadSubTypeId =
//                                                                   '';
//                                                               leadType = commonDetails!
//                                                                   .data
//                                                                   .leadCategory[ind]
//                                                                   .leadCategory
//                                                                   .toString();
//                                                               leadTypeId = commonDetails!
//                                                                   .data
//                                                                   .leadCategory[ind]
//                                                                   .leadCategoryId
//                                                                   .toString();
//                                                               Navigator.pop(
//                                                                 context,
//                                                                 true,
//                                                               );
//                                                             });
//                                                           },
//                                                           child: SizedBox(
//                                                             height: 50,
//                                                             child: Text(
//                                                               commonDetails!
//                                                                   .data
//                                                                   .leadCategory[ind]
//                                                                   .leadCategory
//                                                                   .toString(),
//                                                               style:
//                                                                   const TextStyle(
//                                                                     fontSize:
//                                                                         18,
//                                                                   ),
//                                                             ),
//                                                           ),
//                                                         );
//                                                       },
//                                                     ),
//                                                   ),
//                                                 );
//                                               },
//                                             );
//                                           },
//                                           maxLines: 1,
//                                           readOnly: true,
//                                           decoration: InputDecoration(
//                                             contentPadding:
//                                                 const EdgeInsets.only(
//                                                   left: 10,
//                                                   top: 2,
//                                                   bottom: 2,
//                                                 ),
//                                             labelText: 'Lead Category',
//                                             fillColor: Colors.white,
//                                             filled: true,
//                                             prefixIcon: const Icon(
//                                               Icons
//                                                   .arrow_drop_down_circle_outlined,
//                                               color: Colors.grey,
//                                             ),
//                                             suffixIcon: IconButton(
//                                               icon: const Icon(
//                                                 Icons.add_circle,
//                                                 color: Colors.green,
//                                               ),
//                                               onPressed: () {
//                                                 final scaffoldContext = context;

//                                                 showDialog(
//                                                   context: scaffoldContext,
//                                                   builder: (BuildContext dialogContext) => AddLeadCategoryDialog(
//                                                     onSubmit: (leadName, cost, subcategory) async {
//                                                       final token =
//                                                           await Common.getSharedPref(
//                                                             'token',
//                                                           );
//                                                       final response =
//                                                           await HttpService.postLeadCategory(
//                                                             leadName,
//                                                             cost,
//                                                             subcategory,
//                                                           );

//                                                       if (response != null &&
//                                                           response.status) {
//                                                         final refreshed =
//                                                             await HttpService.addLeadCommonData(
//                                                               token,
//                                                             );

//                                                         setState(() {
//                                                           commonDetails =
//                                                               refreshed;
//                                                           final last = refreshed
//                                                               .data
//                                                               .leadCategory
//                                                               .last;
//                                                           leadType =
//                                                               last.leadCategory;
//                                                           leadTypeId = last
//                                                               .leadCategoryId
//                                                               .toString();
//                                                           leadTypeVal.text =
//                                                               last.leadCategory;
//                                                           leadSubType =
//                                                               'Lead Sub Category';
//                                                           leadSubTypeId = '';
//                                                         });

//                                                         Navigator.pop(
//                                                           dialogContext,
//                                                         );
//                                                         ScaffoldMessenger.of(
//                                                           scaffoldContext,
//                                                         ).showSnackBar(
//                                                           const SnackBar(
//                                                             content: Text(
//                                                               "Lead category added successfully",
//                                                             ),
//                                                             backgroundColor:
//                                                                 Colors.green,
//                                                           ),
//                                                         );
//                                                       } else {
//                                                         ScaffoldMessenger.of(
//                                                           scaffoldContext,
//                                                         ).showSnackBar(
//                                                           const SnackBar(
//                                                             content: Text(
//                                                               "Failed to add lead category",
//                                                             ),
//                                                             backgroundColor:
//                                                                 Colors.red,
//                                                           ),
//                                                         );
//                                                       }
//                                                     },
//                                                   ),
//                                                 );
//                                               },
//                                             ),
//                                             border: const OutlineInputBorder(),
//                                             focusedBorder:
//                                                 const OutlineInputBorder(
//                                                   borderSide: BorderSide(
//                                                     color: Colors.grey,
//                                                   ),
//                                                 ),
//                                             labelStyle: const TextStyle(
//                                               color: Colors.grey,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),

//                                 const SizedBox(height: 15),
//                                 leadSubTypeList != null &&
//                                         leadSubTypeList!.data!.isNotEmpty
//                                     ? Padding(
//                                         padding: const EdgeInsets.only(
//                                           bottom: 20,
//                                           left: 10,
//                                           right: 10,
//                                         ),
//                                         child: TextFormField(
//                                           controller: leadSubTypeVal,
//                                           onTap: () {
//                                             showDialog(
//                                               context: context,
//                                               builder: (BuildContext context) {
//                                                 return AlertDialog(
//                                                   scrollable: true,
//                                                   title: const Text(
//                                                     'Lead Sub Category',
//                                                   ),
//                                                   content: SingleChildScrollView(
//                                                     child: ConstrainedBox(
//                                                       constraints: BoxConstraints(
//                                                         maxHeight:
//                                                             MediaQuery.of(
//                                                               context,
//                                                             ).size.height *
//                                                             0.5, // Adjust as needed
//                                                       ),
//                                                       child: ListView.builder(
//                                                         shrinkWrap: true,
//                                                         itemCount:
//                                                             leadSubTypeList!
//                                                                 .data!
//                                                                 .length,
//                                                         itemBuilder: (context, subIndex) {
//                                                           return InkWell(
//                                                             onTap: () {
//                                                               setState(() {
//                                                                 leadSubType = leadSubTypeList!
//                                                                     .data![subIndex]
//                                                                     .leadSubCategory
//                                                                     .toString();
//                                                                 leadSubTypeId = leadSubTypeList!
//                                                                     .data![subIndex]
//                                                                     .leadSubCategoryId
//                                                                     .toString();
//                                                                 Navigator.pop(
//                                                                   context,
//                                                                   true,
//                                                                 );
//                                                               });
//                                                             },
//                                                             child: SizedBox(
//                                                               height: 50,
//                                                               child: Text(
//                                                                 leadSubTypeList!
//                                                                     .data![subIndex]
//                                                                     .leadSubCategory
//                                                                     .toString(),
//                                                                 style:
//                                                                     const TextStyle(
//                                                                       fontSize:
//                                                                           18,
//                                                                     ),
//                                                               ),
//                                                             ),
//                                                           );
//                                                         },
//                                                       ),
//                                                     ),
//                                                   ),
//                                                 );
//                                               },
//                                             );
//                                           },
//                                           maxLines: 1,
//                                           readOnly: true,
//                                           decoration: const InputDecoration(
//                                             contentPadding: EdgeInsets.only(
//                                               left: 10,
//                                               top: 2,
//                                               bottom: 2,
//                                             ),
//                                             labelText: 'Lead Sub Category',
//                                             fillColor: Colors.white,
//                                             filled: true,
//                                             prefixIcon: Icon(
//                                               Icons
//                                                   .arrow_drop_down_circle_outlined,
//                                               color: Colors.grey,
//                                             ),
//                                             border: OutlineInputBorder(),
//                                             focusedBorder: OutlineInputBorder(
//                                               borderSide: BorderSide(
//                                                 color: Colors.grey,
//                                               ),
//                                             ),
//                                             labelStyle: TextStyle(
//                                               color: Colors.grey,
//                                             ),
//                                           ),
//                                         ),
//                                       )
//                                     : const SizedBox(),

//                                 //already working without quick add

//                                 // Padding(
//                                 //   padding: const EdgeInsets.only(
//                                 //       left: 10, right: 10),
//                                 //   child: TextFormField(
//                                 //     controller: leadSourceVal,
//                                 //     onTap: () {
//                                 //       showDialog(
//                                 //           context: context,
//                                 //           builder: (BuildContext context) {
//                                 //             return AlertDialog(
//                                 //               scrollable: true,
//                                 //               title: const Text('Lead Source'),
//                                 //               content: SizedBox(
//                                 //                 width: MediaQuery.of(context)
//                                 //                         .size
//                                 //                         .width *
//                                 //                     .8,
//                                 //                 height: MediaQuery.of(context)
//                                 //                         .size
//                                 //                         .height *
//                                 //                     .46,
//                                 //                 child: ListView.builder(
//                                 //                   shrinkWrap: true,
//                                 //                   itemCount: commonDetails!
//                                 //                       .data.leadSource.length,
//                                 //                   itemBuilder: (context, ind) {
//                                 //                     return InkWell(
//                                 //                       onTap: () async {
//                                 //                         setState(() {
//                                 //                           leadSource =
//                                 //                               commonDetails!
//                                 //                                   .data
//                                 //                                   .leadSource[
//                                 //                                       ind]
//                                 //                                   .leadSource
//                                 //                                   .toString();
//                                 //                           leadSourceId =
//                                 //                               commonDetails!
//                                 //                                   .data
//                                 //                                   .leadSource[
//                                 //                                       ind]
//                                 //                                   .leadSourceId
//                                 //                                   .toString();
//                                 //                           leadSourceVal.text =
//                                 //                               commonDetails!
//                                 //                                   .data
//                                 //                                   .leadSource[
//                                 //                                       ind]
//                                 //                                   .leadSource
//                                 //                                   .toString();
//                                 //                           Navigator.pop(
//                                 //                               context, true);
//                                 //                         });
//                                 //                       },
//                                 //                       child: SizedBox(
//                                 //                         height: 50,
//                                 //                         child: Text(
//                                 //                           commonDetails!
//                                 //                               .data
//                                 //                               .leadSource[ind]
//                                 //                               .leadSource
//                                 //                               .toString(),
//                                 //                           style:
//                                 //                               const TextStyle(
//                                 //                                   fontSize: 18),
//                                 //                         ),
//                                 //                       ),
//                                 //                     );
//                                 //                   },
//                                 //                 ),
//                                 //               ),
//                                 //             );
//                                 //           });
//                                 //     },
//                                 //     maxLines: 1,
//                                 //     readOnly: true,
//                                 //     decoration: const InputDecoration(
//                                 //         contentPadding: EdgeInsets.only(
//                                 //             left: 10, top: 2, bottom: 2),
//                                 //         labelText: 'Lead Source',
//                                 //         fillColor: Colors.white,
//                                 //         filled: true,
//                                 //         prefixIcon: Icon(
//                                 //             Icons
//                                 //                 .arrow_drop_down_circle_outlined,
//                                 //             color: Colors.grey),
//                                 //         border: OutlineInputBorder(),
//                                 //         focusedBorder: OutlineInputBorder(
//                                 //           borderSide:
//                                 //               BorderSide(color: Colors.grey),
//                                 //         ),
//                                 //         labelStyle:
//                                 //             TextStyle(color: Colors.grey)),
//                                 //   ),
//                                 // ),

//                                 //already working without quick add
//                                 Padding(
//                                   padding: const EdgeInsets.symmetric(
//                                     horizontal: 10,
//                                   ),
//                                   child: Stack(
//                                     alignment: Alignment.centerRight,
//                                     children: [
//                                       TextFormField(
//                                         controller: leadSourceVal,
//                                         readOnly: true,
//                                         onTap: () {
//                                           showDialog(
//                                             context: context,
//                                             builder: (_) {
//                                               return AlertDialog(
//                                                 title: const Text(
//                                                   'Lead Source',
//                                                 ),
//                                                 content: SizedBox(
//                                                   width:
//                                                       MediaQuery.of(
//                                                         context,
//                                                       ).size.width *
//                                                       0.8,
//                                                   height:
//                                                       MediaQuery.of(
//                                                         context,
//                                                       ).size.height *
//                                                       0.46,
//                                                   child: ListView.builder(
//                                                     itemCount: commonDetails!
//                                                         .data
//                                                         .leadSource
//                                                         .length,
//                                                     itemBuilder: (context, ind) {
//                                                       return InkWell(
//                                                         onTap: () {
//                                                           setState(() {
//                                                             leadSource =
//                                                                 commonDetails!
//                                                                     .data
//                                                                     .leadSource[ind]
//                                                                     .leadSource;
//                                                             leadSourceId =
//                                                                 commonDetails!
//                                                                     .data
//                                                                     .leadSource[ind]
//                                                                     .leadSourceId;
//                                                             leadSourceVal.text =
//                                                                 commonDetails!
//                                                                     .data
//                                                                     .leadSource[ind]
//                                                                     .leadSource;
//                                                           });
//                                                           Navigator.pop(
//                                                             context,
//                                                           );
//                                                         },
//                                                         child: Padding(
//                                                           padding:
//                                                               const EdgeInsets.symmetric(
//                                                                 vertical: 10,
//                                                               ),
//                                                           child: Text(
//                                                             commonDetails!
//                                                                 .data
//                                                                 .leadSource[ind]
//                                                                 .leadSource,
//                                                             style:
//                                                                 const TextStyle(
//                                                                   fontSize: 18,
//                                                                 ),
//                                                           ),
//                                                         ),
//                                                       );
//                                                     },
//                                                   ),
//                                                 ),
//                                               );
//                                             },
//                                           );
//                                         },
//                                         decoration: const InputDecoration(
//                                           labelText: 'Lead Source',
//                                           prefixIcon: Icon(
//                                             Icons
//                                                 .arrow_drop_down_circle_outlined,
//                                             color: Colors.grey,
//                                           ),
//                                           border: OutlineInputBorder(),
//                                           contentPadding: EdgeInsets.symmetric(
//                                             horizontal: 12,
//                                           ),
//                                         ),
//                                       ),
//                                       Positioned(
//                                         right: 5,
//                                         child: IconButton(
//                                           icon: const Icon(
//                                             Icons.add_circle,
//                                             color: Colors.green,
//                                           ),
//                                           onPressed: () {
//                                             showDialog(
//                                               context: context,
//                                               builder: (_) => AddLeadSourceDialog(
//                                                 onSubmit: (leadSourceName) async {
//                                                   final token =
//                                                       await Common.getSharedPref(
//                                                         'token',
//                                                       );
//                                                   final response =
//                                                       await HttpService.postLeadSource(
//                                                         leadSourceName,
//                                                       );

//                                                   if (response != null &&
//                                                       response.status) {
//                                                     final refreshed =
//                                                         await HttpService.addLeadCommonData(
//                                                           token,
//                                                         );
//                                                     setState(() {
//                                                       commonDetails = refreshed;
//                                                     });
//                                                     Navigator.pop(context);
//                                                   } else {
//                                                     ScaffoldMessenger.of(
//                                                       context,
//                                                     ).showSnackBar(
//                                                       const SnackBar(
//                                                         content: Text(
//                                                           "Failed to add lead source",
//                                                         ),
//                                                       ),
//                                                     );
//                                                   }
//                                                 },
//                                               ),
//                                             );
//                                           },
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),

//                                 const SizedBox(height: 15),
//                                 Padding(
//                                   padding: const EdgeInsets.only(
//                                     left: 10,
//                                     right: 10,
//                                   ),
//                                   child: TextFormField(
//                                     controller: priorityVal,
//                                     onTap: () {
//                                       showDialog(
//                                         context: context,
//                                         builder: (BuildContext context) {
//                                           return AlertDialog(
//                                             scrollable: true,
//                                             title: const Text('Priority'),
//                                             content: SizedBox(
//                                               height:
//                                                   MediaQuery.of(
//                                                     context,
//                                                   ).size.height *
//                                                   .24,
//                                               width:
//                                                   MediaQuery.of(
//                                                     context,
//                                                   ).size.height *
//                                                   .8,
//                                               child: ListView.builder(
//                                                 shrinkWrap: true,
//                                                 itemCount: commonDetails!
//                                                     .data
//                                                     .priority
//                                                     .length,
//                                                 itemBuilder: (context, ind) {
//                                                   return InkWell(
//                                                     onTap: () {
//                                                       setState(() {
//                                                         priority =
//                                                             commonDetails!
//                                                                 .data
//                                                                 .priority[ind]
//                                                                 .priority
//                                                                 .toString();
//                                                         priorityId =
//                                                             commonDetails!
//                                                                 .data
//                                                                 .priority[ind]
//                                                                 .priorityId
//                                                                 .toString();
//                                                         Navigator.pop(
//                                                           context,
//                                                           true,
//                                                         );
//                                                       });
//                                                     },
//                                                     child: SizedBox(
//                                                       height: 50,
//                                                       child: Text(
//                                                         commonDetails!
//                                                             .data
//                                                             .priority[ind]
//                                                             .priority
//                                                             .toString(),
//                                                         style: const TextStyle(
//                                                           fontSize: 18,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   );
//                                                 },
//                                               ),
//                                             ),
//                                           );
//                                         },
//                                       );
//                                     },
//                                     maxLines: 1,
//                                     readOnly: true,
//                                     decoration: const InputDecoration(
//                                       contentPadding: EdgeInsets.only(
//                                         left: 10,
//                                         top: 2,
//                                         bottom: 2,
//                                       ),
//                                       labelText: 'Priority',
//                                       fillColor: Colors.white,
//                                       filled: true,
//                                       prefixIcon: Icon(
//                                         Icons.arrow_drop_down_circle_outlined,
//                                         color: Colors.grey,
//                                       ),
//                                       border: OutlineInputBorder(),
//                                       focusedBorder: OutlineInputBorder(
//                                         borderSide: BorderSide(
//                                           color: Colors.grey,
//                                         ),
//                                       ),
//                                       labelStyle: TextStyle(color: Colors.grey),
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 15),
//                                 Padding(
//                                   padding: const EdgeInsets.only(
//                                     left: 10,
//                                     right: 10,
//                                   ),
//                                   child: TextFormField(
//                                     controller: address,
//                                     maxLines: 2,
//                                     decoration: const InputDecoration(
//                                       labelText: 'Address',
//                                       fillColor: Colors.white,
//                                       filled: true,
//                                       prefixIcon: Icon(
//                                         Icons.location_on_outlined,
//                                         color: Colors.grey,
//                                       ),
//                                       border: OutlineInputBorder(),
//                                       focusedBorder: OutlineInputBorder(
//                                         borderSide: BorderSide(
//                                           color: Colors.grey,
//                                         ),
//                                       ),
//                                       labelStyle: TextStyle(color: Colors.grey),
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 15),
//                                 Padding(
//                                   padding: const EdgeInsets.only(
//                                     left: 10,
//                                     right: 10,
//                                   ),
//                                   child: TextFormField(
//                                     controller: remark,
//                                     maxLines: 2,
//                                     decoration: const InputDecoration(
//                                       labelText: 'Remarks',
//                                       fillColor: Colors.white,
//                                       filled: true,
//                                       prefixIcon: Icon(
//                                         Icons.list,
//                                         color: Colors.grey,
//                                       ),
//                                       border: OutlineInputBorder(),
//                                       focusedBorder: OutlineInputBorder(
//                                         borderSide: BorderSide(
//                                           color: Colors.grey,
//                                         ),
//                                       ),
//                                       labelStyle: TextStyle(color: Colors.grey),
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 15),
//                                 Padding(
//                                   padding: const EdgeInsets.only(
//                                     left: 10,
//                                     right: 10,
//                                   ),
//                                   child: TextFormField(
//                                     controller: callResultVal,
//                                     onTap: () {
//                                       showDialog(
//                                         context: context,
//                                         builder: (BuildContext context) {
//                                           return AlertDialog(
//                                             scrollable: true,
//                                             title: const Text('Status'),
//                                             content: SizedBox(
//                                               width:
//                                                   MediaQuery.of(
//                                                     context,
//                                                   ).size.width *
//                                                   .8,
//                                               child: ListView.builder(
//                                                 shrinkWrap: true,
//                                                 itemCount: commonDetails!
//                                                     .data
//                                                     .callResult
//                                                     .length,
//                                                 itemBuilder: (context, ind) {
//                                                   return InkWell(
//                                                     onTap: () {
//                                                       setState(() {
//                                                         callResult =
//                                                             commonDetails!
//                                                                 .data
//                                                                 .callResult[ind]
//                                                                 .callResult
//                                                                 .toString();
//                                                         callResultId =
//                                                             commonDetails!
//                                                                 .data
//                                                                 .callResult[ind]
//                                                                 .callResultId
//                                                                 .toString();
//                                                         if (callResultId !=
//                                                             '2') {
//                                                           nextFollowupDate = '';
//                                                         }
//                                                         Navigator.pop(
//                                                           context,
//                                                           true,
//                                                         );
//                                                       });
//                                                     },
//                                                     child: SizedBox(
//                                                       height: 50,
//                                                       child: Text(
//                                                         commonDetails!
//                                                             .data
//                                                             .callResult[ind]
//                                                             .callResult
//                                                             .toString(),
//                                                         style: const TextStyle(
//                                                           fontSize: 18,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   );
//                                                 },
//                                               ),
//                                             ),
//                                           );
//                                         },
//                                       );
//                                     },
//                                     maxLines: 1,
//                                     readOnly: true,
//                                     decoration: const InputDecoration(
//                                       contentPadding: EdgeInsets.only(
//                                         left: 10,
//                                         top: 2,
//                                         bottom: 2,
//                                       ),
//                                       labelText: 'Call Result',
//                                       fillColor: Colors.white,
//                                       filled: true,
//                                       prefixIcon: Icon(
//                                         Icons.arrow_drop_down_circle_outlined,
//                                         color: Colors.grey,
//                                       ),
//                                       border: OutlineInputBorder(),
//                                       focusedBorder: OutlineInputBorder(
//                                         borderSide: BorderSide(
//                                           color: Colors.grey,
//                                         ),
//                                       ),
//                                       labelStyle: TextStyle(color: Colors.grey),
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 15),
//                                 if (callResultId == '2')
//                                   Row(
//                                     children: [
//                                       SizedBox(
//                                         width: checked == true
//                                             ? MediaQuery.of(
//                                                     context,
//                                                   ).size.width *
//                                                   0.65
//                                             : MediaQuery.of(
//                                                     context,
//                                                   ).size.width *
//                                                   0.88,
//                                         child: Padding(
//                                           padding: const EdgeInsets.only(
//                                             left: 10,
//                                             right: 10,
//                                           ),
//                                           child: TextFormField(
//                                             controller: nextFollowupDate1,
//                                             readOnly: true,
//                                             onTap: () async {
//                                               await showDatePicker(
//                                                 context: context,
//                                                 initialDate: DateTime.now(),
//                                                 firstDate: DateTime.now(),
//                                                 lastDate: DateTime(2100),
//                                               ).then((selectedDate) {
//                                                 if (selectedDate != null) {
//                                                   showTimePicker(
//                                                     context: context,
//                                                     initialTime:
//                                                         TimeOfDay.now(),
//                                                   ).then((selectedTime) {
//                                                     String newDate =
//                                                         selectedDate.toString();
//                                                     newDate = newDate.substring(
//                                                       0,
//                                                       newDate.indexOf(" "),
//                                                     );
//                                                     String convertedNewDate =
//                                                         getYmdFromDmy(newDate);
//                                                     if (selectedTime != null) {
//                                                       nextFollowupDate1.text =
//                                                           "$convertedNewDate ${selectedTime.format(context)}";
//                                                     } else {}
//                                                   });
//                                                 }
//                                               });
//                                             },
//                                             decoration: const InputDecoration(
//                                               contentPadding: EdgeInsets.only(
//                                                 left: 10,
//                                                 top: 2,
//                                                 bottom: 2,
//                                               ),
//                                               labelText: 'Next Followup Date',
//                                               fillColor: Colors.white,
//                                               filled: true,
//                                               prefixIcon: Icon(
//                                                 Icons.calendar_month_sharp,
//                                                 color: Colors.grey,
//                                               ),
//                                               border: OutlineInputBorder(),
//                                               focusedBorder: OutlineInputBorder(
//                                                 borderSide: BorderSide(
//                                                   color: Colors.grey,
//                                                 ),
//                                               ),
//                                               labelStyle: TextStyle(
//                                                 color: Colors.grey,
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                       Visibility(
//                                         visible: checked,
//                                         child: SizedBox(
//                                           width: 90,
//                                           child: Container(
//                                             width: 80,
//                                             foregroundDecoration: BoxDecoration(
//                                               borderRadius:
//                                                   BorderRadius.circular(5.0),
//                                               border: Border.all(
//                                                 color: Colors.blueGrey,
//                                                 width: 2.0,
//                                               ),
//                                             ),
//                                             child: Row(
//                                               children: <Widget>[
//                                                 Expanded(
//                                                   flex: 1,
//                                                   child: TextFormField(
//                                                     textAlign: TextAlign.center,
//                                                     decoration: InputDecoration(
//                                                       contentPadding:
//                                                           const EdgeInsets.all(
//                                                             8.0,
//                                                           ),
//                                                       border: OutlineInputBorder(
//                                                         borderRadius:
//                                                             BorderRadius.circular(
//                                                               5.0,
//                                                             ),
//                                                       ),
//                                                     ),
//                                                     controller: timeBefore,
//                                                     keyboardType:
//                                                         const TextInputType.numberWithOptions(
//                                                           decimal: false,
//                                                           signed: true,
//                                                         ),
//                                                   ),
//                                                 ),
//                                                 SizedBox(
//                                                   height: 38.0,
//                                                   child: Column(
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .center,
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment
//                                                             .center,
//                                                     children: <Widget>[
//                                                       Container(
//                                                         decoration:
//                                                             const BoxDecoration(
//                                                               border: Border(
//                                                                 bottom:
//                                                                     BorderSide(
//                                                                       width:
//                                                                           0.5,
//                                                                     ),
//                                                               ),
//                                                             ),
//                                                         child: InkWell(
//                                                           child: const Icon(
//                                                             Icons.arrow_drop_up,
//                                                             size: 18.0,
//                                                           ),
//                                                           onTap: () {
//                                                             int currentValue =
//                                                                 int.parse(
//                                                                   timeBefore
//                                                                       .text,
//                                                                 );
//                                                             setState(() {
//                                                               currentValue++;
//                                                               timeBefore.text =
//                                                                   (currentValue)
//                                                                       .toString(); // incrementing value
//                                                             });
//                                                           },
//                                                         ),
//                                                       ),
//                                                       InkWell(
//                                                         child: const Icon(
//                                                           Icons.arrow_drop_down,
//                                                           size: 18.0,
//                                                         ),
//                                                         onTap: () {
//                                                           int currentValue =
//                                                               int.parse(
//                                                                 timeBefore.text,
//                                                               );
//                                                           setState(() {
//                                                             currentValue--;
//                                                             timeBefore.text =
//                                                                 (currentValue >
//                                                                             0
//                                                                         ? currentValue
//                                                                         : 0)
//                                                                     .toString(); // decrementing value
//                                                           });
//                                                         },
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                       if (callResultId == '2')
//                                         InkWell(
//                                           onTap: toggleTextFieldVisibility,
//                                           child: Padding(
//                                             padding: const EdgeInsets.only(
//                                               right: 15,
//                                               left: 5,
//                                             ),
//                                             child: SizedBox(
//                                               width: 10,
//                                               child: Icon(
//                                                 Icons.notifications,
//                                                 color: checked == false
//                                                     ? Colors.green
//                                                     : Colors.red,
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                     ],
//                                   ),
//                                 if (callResultId == '2')
//                                   const SizedBox(height: 15),
//                                 ListView.builder(
//                                   shrinkWrap: true,
//                                   physics: const ScrollPhysics(),
//                                   itemBuilder: (context, index) {
//                                     return Column(
//                                       children: [decriptionUi(index)],
//                                     );
//                                   },
//                                   itemCount: commonDetails!
//                                       .data
//                                       .additionalFields
//                                       .length,
//                                 ),
//                                 InkWell(
//                                   onTap: () async {
//                                     if (globalKey.currentState!.validate()) {
//                                       globalKey.currentState!.save();
//                                       descriptions.removeWhere(
//                                         (item) =>
//                                             ["", null, false, 0].contains(item),
//                                       );
//                                       final connectivityResult =
//                                           await (Connectivity()
//                                               .checkConnectivity());
//                                       if (connectivityResult ==
//                                               ConnectivityResult.mobile ||
//                                           connectivityResult ==
//                                               ConnectivityResult.wifi) {
//                                         if (multiBranch == 'true' &&
//                                             roleId == '2' &&
//                                             branch == null) {
//                                           Common.toastMessaage(
//                                             'Choose Branch',
//                                             Colors.red,
//                                           );
//                                         } else if (clientName.text.isEmpty) {
//                                           Common.toastMessaage(
//                                             'Customer Name cannot be empty',
//                                             Colors.red,
//                                           );
//                                         } else if (contactNo.text.isEmpty) {
//                                           Common.toastMessaage(
//                                             'Contact Number cannot be empty',
//                                             Colors.red,
//                                           );
//                                         } else if (code == '91' &&
//                                             contactNo.text.length != 10) {
//                                           Common.toastMessaage(
//                                             'Phone Number must be 10 digit',
//                                             Colors.red,
//                                           );
//                                         } else if (priorityId == '') {
//                                           Common.toastMessaage(
//                                             'Priority cannot be empty',
//                                             Colors.red,
//                                           );
//                                         } else if (callResultId == '') {
//                                           Common.toastMessaage(
//                                             'Status cannot be empty',
//                                             Colors.red,
//                                           );
//                                         } else if (callResultId == '2' &&
//                                             nextFollowupDate1.text.isEmpty) {
//                                           Common.toastMessaage(
//                                             'Choose next followup date',
//                                             Colors.red,
//                                           );
//                                         } else {
//                                           if (context.mounted) {
//                                             Common.showProgressDialog(
//                                               context,
//                                               "Loading..",
//                                             );
//                                           }
//                                           CheckLeadPhoneNumberModel
//                                           checkLeadPhone =
//                                               await HttpService.checkLeadPhoneNumber(
//                                                 widget.token,
//                                                 contactNo.text,
//                                                 code,
//                                               );
//                                           if (checkLeadPhone.data == true) {
//                                             if (context.mounted) {
//                                               Navigator.pop(context);
//                                               showDialog(
//                                                 context: context,
//                                                 builder: (BuildContext ctx) {
//                                                   return AlertDialog(
//                                                     title: const Text(
//                                                       'Alert !!!',
//                                                     ),
//                                                     content: Text(
//                                                       checkLeadPhone.message
//                                                           .toString(),
//                                                     ),
//                                                     actions: [
//                                                       // The "Yes" button
//                                                       TextButton(
//                                                         onPressed: () {
//                                                           Navigator.of(
//                                                             context,
//                                                           ).pop();
//                                                         },
//                                                         child: const Text(
//                                                           'Close',
//                                                         ),
//                                                       ),
//                                                       TextButton(
//                                                         onPressed: () async {
//                                                           if (context.mounted) {
//                                                             Common.showProgressDialog(
//                                                               context,
//                                                               "Loading..",
//                                                             );
//                                                           }
//                                                           AddLeadModel object =
//                                                               await HttpService.addLeads(
//                                                                 widget.token,
//                                                                 branch,
//                                                                 clientName.text,
//                                                                 leadTypeId,
//                                                                 leadSubTypeId,
//                                                                 contactNo.text,
//                                                                 assignStaffId,
//                                                                 cost.text,
//                                                                 priorityId,
//                                                                 address.text,
//                                                                 remark.text,
//                                                                 callResultId,
//                                                                 nextFollowupDate1
//                                                                     .text,
//                                                                 descriptions,
//                                                                 code,
//                                                                 checked,
//                                                                 timeBefore,
//                                                                 leadSourceId,
//                                                               );
//                                                           if (object.status ==
//                                                               true) {
//                                                             Common.toastMessaage(
//                                                               object.message,
//                                                               Colors.green,
//                                                             );

//                                                             if (context
//                                                                 .mounted) {
//                                                               Navigator.pop(
//                                                                 context,
//                                                               );
//                                                               Navigator.pop(
//                                                                 context,
//                                                               );
//                                                               Navigator.pop(
//                                                                 context,
//                                                               );
//                                                             }
//                                                           } else {
//                                                             Common.toastMessaage(
//                                                               object.message,
//                                                               Colors.red,
//                                                             );
//                                                             if (context
//                                                                 .mounted) {
//                                                               Navigator.pop(
//                                                                 context,
//                                                               );
//                                                             }
//                                                           }
//                                                         },
//                                                         child: const Text(
//                                                           'Continue',
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   );
//                                                 },
//                                               );
//                                             }
//                                           } else {
//                                             AddLeadModel object =
//                                                 await HttpService.addLeads(
//                                                   widget.token,
//                                                   branch,
//                                                   clientName.text,
//                                                   leadTypeId,
//                                                   leadSubTypeId,
//                                                   contactNo.text,
//                                                   assignStaffId,
//                                                   cost.text,
//                                                   priorityId,
//                                                   address.text,
//                                                   remark.text,
//                                                   callResultId,
//                                                   nextFollowupDate1.text,
//                                                   descriptions,
//                                                   code,
//                                                   checked,
//                                                   timeBefore.text,
//                                                   leadSourceId,
//                                                   //  leadSourceId
//                                                 );
//                                             if (object.status == true) {
//                                               Common.toastMessaage(
//                                                 object.message,
//                                                 Colors.green,
//                                               );
//                                               if (context.mounted) {
//                                                 Navigator.pop(context);
//                                                 Navigator.pop(context);
//                                               }
//                                             } else {
//                                               Common.toastMessaage(
//                                                 object.message,
//                                                 Colors.red,
//                                               );
//                                               if (context.mounted) {
//                                                 Navigator.pop(context);
//                                               }
//                                             }
//                                           }
//                                         }
//                                       } else {
//                                         setState(() {
//                                           ScaffoldMessenger.of(
//                                             context,
//                                           ).showSnackBar(
//                                             const SnackBar(
//                                               content: Text(
//                                                 'No Network Found..Try Again Later..',
//                                               ),
//                                               backgroundColor: Colors.redAccent,
//                                               elevation: 10,
//                                               behavior:
//                                                   SnackBarBehavior.floating,
//                                               margin: EdgeInsets.all(10),
//                                             ),
//                                           );
//                                         });
//                                       }
//                                     }
//                                   },
//                                   child: Container(
//                                     width:
//                                         MediaQuery.of(context).size.width *
//                                         0.45,
//                                     height: 40,
//                                     decoration: BoxDecoration(
//                                       color: Colors.black,
//                                       borderRadius: BorderRadius.circular(10),
//                                     ),
//                                     child: const Center(
//                                       child: Text(
//                                         'Submit',
//                                         style: TextStyle(
//                                           fontSize: 18,
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 const SizedBox(height: 20),
//                               ],
//                             ),
//                           )
//                         : Padding(
//                             padding: const EdgeInsets.all(8.0),
//                             child: Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               crossAxisAlignment: CrossAxisAlignment.center,
//                               children: [
//                                 Container(
//                                   decoration: BoxDecoration(
//                                     borderRadius: BorderRadius.circular(8),
//                                     color: Colors.grey,
//                                   ),
//                                   child: Padding(
//                                     padding: const EdgeInsets.all(0.1),
//                                     child: Card(
//                                       shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(8),
//                                       ),
//                                       clipBehavior: Clip.antiAliasWithSaveLayer,
//                                       child: Column(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         children: <Widget>[
//                                           Image.asset(
//                                             'assets/main/packageimage.png',
//                                             height: 160,
//                                             width: double.infinity,
//                                             fit: BoxFit.cover,
//                                           ),
//                                           Container(
//                                             padding: const EdgeInsets.fromLTRB(
//                                               15,
//                                               15,
//                                               15,
//                                               0,
//                                             ),
//                                             child: Column(
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.center,
//                                               children: <Widget>[
//                                                 const Text(
//                                                   'Package Expired..',
//                                                   style: TextStyle(
//                                                     fontSize: 18,
//                                                     color: Colors.red,
//                                                   ),
//                                                 ),
//                                                 Row(
//                                                   children: <Widget>[
//                                                     const Spacer(),
//                                                     TextButton(
//                                                       child: const Text(
//                                                         "UPGRADE",
//                                                       ),
//                                                       onPressed: () {
//                                                         _upgrade(context);
//                                                       },
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ],
//                                             ),
//                                           ),
//                                           Container(height: 5),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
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

//   Future<dynamic> contactPermissionDialog(BuildContext context) {
//     return showDialog(
//       context: context,
//       builder: (context) {
//         return Material(
//           type: MaterialType.transparency,
//           child: Padding(
//             padding: const EdgeInsets.only(bottom: 50),
//             child: Center(
//               child: Container(
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(10),
//                   color: Colors.white,
//                 ),
//                 width: MediaQuery.of(context).size.width * 0.9,
//                 height: MediaQuery.of(context).size.height * 0.5,
//                 child: Padding(
//                   padding: const EdgeInsets.only(left: 20, right: 20),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     children: [
//                       const Text(
//                         "Permission",
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w700,
//                           color: Colors.black,
//                           // decoration: TextDecoration.none,
//                           //fontFamily: Theme.of(context).textTheme,
//                         ),
//                       ),
//                       const Text(
//                         "Our app accesses your contact book to help you efficiently manage and organize your contacts. Specifically, we allow you to save or update contact information directly in your device’s contact list.",
//                         style: TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w500,
//                           color: Colors.black,
//                           decoration: TextDecoration.none,
//                         ),
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                         children: [
//                           InkWell(
//                             onTap: () {
//                               Navigator.pop(context);
//                             },
//                             child: Container(
//                               width: MediaQuery.of(context).size.width * 0.35,
//                               height: 30,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(5),
//                                 color: const Color(0xffe94040),
//                               ),
//                               child: const Center(
//                                 child: Text(
//                                   "Deny",
//                                   style: TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.w700,
//                                     decoration: TextDecoration.none,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                           InkWell(
//                             onTap: () async {
//                               Navigator.pop(context);
//                               contactPermission = "true";
//                               setState(() {
//                                 Common.saveSharedPref(
//                                   "getContactPermission",
//                                   'true',
//                                 );
//                                 selectContact();
//                               });
//                             },
//                             child: Container(
//                               width: MediaQuery.of(context).size.width * 0.35,
//                               height: 30,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(5),
//                                 color: Colors.green,
//                               ),
//                               child: const Center(
//                                 child: Text(
//                                   "Allow",
//                                   style: TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.w700,
//                                     decoration: TextDecoration.none,
//                                     color: Colors.white,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   void _upgrade(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (BuildContext ctx) {
//         return AlertDialog(
//           title: const Text('Upgrade Package !!!'),
//           content: const Text(
//             'Please contact the support team to upgrade your current plan',
//           ),
//           actions: [
//             // The "Yes" button
//             TextButton(
//               onPressed: () {
//                 Navigator.of(context).pop();
//               },
//               child: const Text('Close'),
//             ),
//             TextButton(
//               onPressed: () async {
//                 String url = 'tel:${configure!.data!.supportTeamNumber}';
//                 await launchUrl(Uri.parse(url));
//               },
//               child: const Text('Call'),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   Widget decriptionUi(index) {
//     _controllers.add(TextEditingController());
//     return Padding(
//       padding: const EdgeInsets.only(left: 10, right: 10),
//       child: Column(
//         children: [
//           SizedBox(
//             width: MediaQuery.of(context).size.width * 1,
//             child: TextFormField(
//               onSaved: (val) {
//                 descriptions.add("");
//                 descriptions[index] = {
//                   "id": commonDetails!.data.additionalFields[index].id,
//                   "name": commonDetails!.data.additionalFields[index].fieldName,
//                   "value": val,
//                 };
//               },
//               decoration: InputDecoration(
//                 contentPadding: const EdgeInsets.only(
//                   left: 10,
//                   top: 2,
//                   bottom: 2,
//                 ),
//                 labelText:
//                     commonDetails!.data.additionalFields[index].fieldName,
//                 fillColor: Colors.white,
//                 filled: true,
//                 prefixIcon: const Icon(
//                   Icons.arrow_drop_down_circle,
//                   color: Colors.grey,
//                 ),
//                 border: const OutlineInputBorder(),
//                 focusedBorder: const OutlineInputBorder(
//                   borderSide: BorderSide(color: Colors.grey),
//                 ),
//                 labelStyle: const TextStyle(color: Colors.grey),
//               ),
//             ),
//           ),
//           const SizedBox(height: 20),
//         ],
//       ),
//     );
//   }

//   // Future<void> selectContact() async {
//   //   // Check and request permissions
//   //   if (await FlutterContacts.requestPermission()) {
//   //     // Pick a contact
//   //     final Contact? contact = await FlutterContacts.openExternalPick();
//   //     if (contact != null && contact.phones.isNotEmpty) {
//   //       String number = contact.phones.first.number;
//   //       String name = contact.displayName;

//   //       contactNo.text = number.replaceAll(RegExp(r'[ ()-]'), '');
//   //       clientName.text = name;

//   //       setState(() {});
//   //     }
//   //   } else {
//   //     Common.toastMessaage(
//   //         "Permission denied! Please enable contacts access.", Colors.red);
//   //   }
//   // }
//   Future<void> selectContact() async {
//     if (await FlutterContacts.requestPermission()) {
//       final Contact? contact = await FlutterContacts.openExternalPick();
//       if (contact != null && contact.phones.isNotEmpty) {
//         String number = contact.phones.first.number;
//         String name = contact.displayName;
//         number = number.replaceAll(RegExp(r'[^\d+]'), '');
//         if (number.startsWith('+') && number.length > 10) {
//           number = number.substring(number.length - 10);
//         } else if (number.length > 10) {
//           number = number.substring(number.length - 10);
//         }
//         contactNo.text = number;
//         clientName.text = name;
//         setState(() {});
//       }
//     } else {
//       Common.toastMessaage(
//         "Permission denied! Please enable contacts access.",
//         Colors.red,
//       );
//     }
//   }
// }
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:login2/widgets/AddLeadSourceDialog.dart';
import 'package:login2/widgets/addLeadCateoryPopup.dart';
// import 'package:fluttercontactpicker/fluttercontactpicker.dart';
import 'package:login2/core/theme/app_colors.dart';
import 'package:lottie/lottie.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../core/common.dart';
import '../../models/commonConfigureModel.dart';
import '../../models/lead_management/addLeadCommonDataModel.dart';
import '../../models/lead_management/addLeadModel.dart';
import '../../models/lead_management/checkLeadPhoneNumberModel.dart';
import '../../models/lead_management/leadSubTypeModel.dart';
import '../../service/service.dart';

// ignore: must_be_immutable
class AddLeads extends StatefulWidget {
  String? token;
  String? page;
  String? leadMasterId;
  String? clientName;
  String? phoneNumber;
  String? fromDate;
  String? toDate;
  bool? editLead;
  bool? deleteLead;
  bool? cloudCall;
  String? countryCode;
  String? address;

  AddLeads(
    this.token, {
    super.key,
    this.page,
    this.leadMasterId,
    this.clientName,
    this.phoneNumber,
    this.fromDate,
    this.toDate,
    this.editLead,
    this.deleteLead,
    this.cloudCall,
    this.countryCode,
    this.address,
  });

  @override
  State<AddLeads> createState() => _AddLeadsState();
}

class _AddLeadsState extends State<AddLeads> {
  GlobalKey<FormState> globalKey = GlobalKey<FormState>();
  AddLeadCommonDataModel? commonDetails;
  CommonConfigureModel? configure;
  LeadSubTypeModel? leadSubTypeList;
  bool? result = true;
  bool? result1 = true;
  String leadType = 'Lead Category';
  String leadTypeId = '';
  String leadSubType = 'Lead Sub Category';
  String leadSubTypeId = '';
  String assignStaff = 'Assign Staff';
  String assignStaffId = '';
  String callResult = 'New';
  String callResultId = '1';
  String leadSource = 'Direct Entry';
  String leadSourceId = "1";
  String priority = 'Normal';
  String priorityId = '2';
  String? contactPermission = '';
  TextEditingController clientName = TextEditingController();
  TextEditingController contactNo = TextEditingController();
  TextEditingController cost = TextEditingController();
  TextEditingController address = TextEditingController();
  TextEditingController remark = TextEditingController();
  TextEditingController leadTypeVal = TextEditingController();
  TextEditingController leadSubTypeVal = TextEditingController();
  TextEditingController assignStaffVal = TextEditingController();
  TextEditingController priorityVal = TextEditingController();
  TextEditingController timeBefore = TextEditingController(text: '10');
  TextEditingController callResultVal = TextEditingController();
  TextEditingController leadSourceVal = TextEditingController();
  String? nextFollowupDate = '';
  TextEditingController nextFollowupDate1 = TextEditingController();
  final List<TextEditingController> _controllers = [];
  List descriptions = [];
  var code = '91';
  String roleId = '';
  String multiBranch = '';
  String? branch;
  bool checked = false;

  void toggleTextFieldVisibility() {
    setState(() {
      checked = !checked;
    });
  }

  @override
  void initState() {
    super.initState();
    clientName.text = widget.clientName ?? "";
    contactNo.text = trimPlus91(widget.phoneNumber ?? "");
    address.text = widget.address ?? "";
    getData();
  }

  String trimPlus91(String mobileNumber) {
    if (mobileNumber.startsWith('+91')) {
      return mobileNumber.substring(3);
    } else if (mobileNumber.startsWith('91')) {
      return mobileNumber.substring(2);
    } else {
      return mobileNumber;
    }
  }

  getData() async {
    contactPermission = await Common.getSharedPref("getContactPermission");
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
    assignStaff = await Common.getSharedPref("name");
    assignStaffId = await Common.getSharedPref("userId");
    roleId = await Common.getSharedPref("roleId");
    multiBranch = await Common.getSharedPref("multiBranch");
    setState(() {
      result = result1;
    });
    commonDetails = await HttpService.addLeadCommonData(widget.token);
    if (commonDetails != null) {
      code = commonDetails!.data.countryCode.toString();
      setState(() {});
      configure = await HttpService.configure(widget.token);
      if (configure != null) {
        setState(() {});
      }
    }
  }

  String getYmdFromDmy(String dmy) {
    if (dmy.isEmpty) return dmy;
    final split = dmy.split("-");
    return "${split[2]}-${split[1]}-${split[0]}";
  }

  Widget _groupedRow({
    required String label,
    required Widget child,
    Widget? trailing,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 132,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                color: AppColors.onSurface,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(child: child),
          if (trailing != null) ...[const SizedBox(width: 6), trailing],
        ],
      ),
    );
  }

  Widget _selectorRow({
    required String label,
    required String value,
    required bool isDefaultHint,
    required VoidCallback onTap,
    Widget? trailingAction,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            SizedBox(
              width: 132,
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w500,
                  color: AppColors.onSurface,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Flexible(
                    child: Text(
                      value,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.right,
                      style: TextStyle(
                        fontSize: 13.5,
                        fontWeight: isDefaultHint
                            ? FontWeight.w400
                            : FontWeight.w600,
                        color: isDefaultHint
                            ? AppColors.onSurfaceVariant
                            : AppColors.onSurface,
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: AppColors.onSurfaceVariant,
                  ),
                ],
              ),
            ),
            if (trailingAction != null) ...[
              const SizedBox(width: 6),
              trailingAction,
            ],
          ],
        ),
      ),
    );
  }

  Widget _groupDivider() {
    return Divider(
      height: 1,
      indent: 14,
      endIndent: 0,
      color: AppColors.outlineVariant.withValues(alpha: 0.75),
    );
  }

  Widget _groupContainer({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.8),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryColor.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(13),
        child: Column(mainAxisSize: MainAxisSize.min, children: children),
      ),
    );
  }

  Future<void> _handleSubmit() async {
    if (globalKey.currentState!.validate()) {
      globalKey.currentState!.save();
      descriptions.removeWhere((item) => ["", null, false, 0].contains(item));
      final connectivityResult = await (Connectivity().checkConnectivity());
      if (connectivityResult == ConnectivityResult.mobile ||
          connectivityResult == ConnectivityResult.wifi) {
        if (multiBranch == 'true' && roleId == '2' && branch == null) {
          Common.toastMessaage('Choose Branch', Colors.red);
        } else if (clientName.text.isEmpty) {
          Common.toastMessaage('Customer Name cannot be empty', Colors.red);
        } else if (contactNo.text.isEmpty) {
          Common.toastMessaage('Contact Number cannot be empty', Colors.red);
        } else if (code == '91' && contactNo.text.length != 10) {
          Common.toastMessaage('Phone Number must be 10 digit', Colors.red);
        } else if (priorityId == '') {
          Common.toastMessaage('Priority cannot be empty', Colors.red);
        } else if (callResultId == '') {
          Common.toastMessaage('Status cannot be empty', Colors.red);
        } else if (callResultId == '2' && nextFollowupDate1.text.isEmpty) {
          Common.toastMessaage('Choose next followup date', Colors.red);
        } else {
          if (mounted) {
            Common.showProgressDialog(context, "Loading..");
          }
          CheckLeadPhoneNumberModel checkLeadPhone =
              await HttpService.checkLeadPhoneNumber(
                widget.token,
                contactNo.text,
                code,
              );
          if (checkLeadPhone.data == true) {
            if (mounted) {
              Navigator.pop(context);
              showDialog(
                context: context,
                builder: (BuildContext ctx) {
                  return AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    title: const Text('Alert !!!'),
                    content: Text(checkLeadPhone.message.toString()),
                    actions: [
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text(
                          'Close',
                          style: TextStyle(color: AppColors.onSurfaceVariant),
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () async {
                          if (mounted) {
                            Common.showProgressDialog(context, "Loading..");
                          }
                          AddLeadModel object = await HttpService.addLeads(
                            widget.token,
                            branch,
                            clientName.text,
                            leadTypeId,
                            leadSubTypeId,
                            contactNo.text,
                            assignStaffId,
                            cost.text,
                            priorityId,
                            address.text,
                            remark.text,
                            callResultId,
                            nextFollowupDate1.text,
                            descriptions,
                            code,
                            checked,
                            timeBefore,
                            leadSourceId,
                          );
                          if (object.status == true) {
                            Common.toastMessaage(object.message, Colors.green);
                            if (mounted) {
                              Navigator.pop(context);
                              Navigator.pop(context);
                              Navigator.pop(context);
                            }
                          } else {
                            Common.toastMessaage(object.message, Colors.red);
                            if (mounted) {
                              Navigator.pop(context);
                            }
                          }
                        },
                        child: const Text('Continue'),
                      ),
                    ],
                  );
                },
              );
            }
          } else {
            AddLeadModel object = await HttpService.addLeads(
              widget.token,
              branch,
              clientName.text,
              leadTypeId,
              leadSubTypeId,
              contactNo.text,
              assignStaffId,
              cost.text,
              priorityId,
              address.text,
              remark.text,
              callResultId,
              nextFollowupDate1.text,
              descriptions,
              code,
              checked,
              timeBefore.text,
              leadSourceId,
              //  leadSourceId
            );
            if (object.status == true) {
              Common.toastMessaage(object.message, Colors.green);
              if (mounted) {
                Navigator.pop(context);
                Navigator.pop(context);
              }
            } else {
              Common.toastMessaage(object.message, Colors.red);
              if (mounted) {
                Navigator.pop(context);
              }
            }
          }
        }
      } else {
        setState(() {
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
    }
  }

  @override
  Widget build(BuildContext context) {
    leadTypeVal.text = leadType;
    leadSubTypeVal.text = leadSubType;
    assignStaffVal.text = assignStaff;
    priorityVal.text = priority;
    callResultVal.text = callResult;
    leadSourceVal.text = leadSource;
    if (widget.page == 'leadDetails') {
      clientName.text = widget.clientName.toString();
      final myString = widget.phoneNumber;
      int countryCodeLengt = widget.countryCode!.length;
      contactNo.text = myString!.substring(countryCodeLengt);
      //contactNo.text = widget.phoneNumber.toString();
    }

    return result == true
        ? Scaffold(
            backgroundColor: AppColors.screenBg,
            appBar: AppBar(
              elevation: 0,
              backgroundColor: AppColors.primaryColor,
              automaticallyImplyLeading: false,
              flexibleSpace: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.primaryGradient,
                ),
              ),
              titleSpacing: 12,
              title: Row(
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      Navigator.pop(context);
                      // if (widget.page == 'NavigationBar') {
                      //   Navigator.of(context).push(
                      //     MaterialPageRoute(
                      //         builder: (context) =>
                      //             HomePage(widget.token)),
                      //   );
                      // } else if (widget.page == 'leadDetails') {
                      //   Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //         builder: (context) => LeadDetails(
                      //               widget.token!,
                      //               widget.editLead!,
                      //               widget.deleteLead!,
                      //               widget.cloudCall!,
                      //               widget.leadMasterId!,
                      //               pageName: widget.page,
                      //               fromDate: widget.fromDate,
                      //               toDate: widget.toDate,
                      //             )),
                      //   );
                      // } else {
                      //   Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //         builder: (context) =>
                      //             Dashboard(widget.token)),
                      //   );
                      // }
                    },
                    child: Container(
                      height: 32,
                      width: 32,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.14),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.35),
                        ),
                      ),
                      child: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                        size: 15,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Add Leads',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            body: commonDetails != null && configure != null
                ? SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(14, 16, 14, 24),
                    child: configure!.data!.isExpired == false
                        ? Form(
                            key: globalKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (multiBranch == 'true' && roleId == '2')
                                  _groupContainer(
                                    children: [
                                      _groupedRow(
                                        label: 'Select Branch',
                                        child: DropdownButtonHideUnderline(
                                          child: DropdownButton<String>(
                                            value: branch,
                                            isExpanded: true,
                                            isDense: true,
                                            alignment: Alignment.centerRight,
                                            hint: const Align(
                                              alignment: Alignment.centerRight,
                                              child: Text(
                                                'Select Branch',
                                                style: TextStyle(
                                                  fontSize: 13.5,
                                                  color: AppColors
                                                      .onSurfaceVariant,
                                                ),
                                              ),
                                            ),
                                            onChanged: (value) async {
                                              setState(() {
                                                branch = value.toString();
                                              });
                                              commonDetails =
                                                  await HttpService.addLeadCommonData(
                                                    widget.token,
                                                    branchId: branch,
                                                  );
                                              setState(() {});
                                            },
                                            items: commonDetails!.data.branch
                                                .map((data) {
                                                  return DropdownMenuItem<
                                                    String
                                                  >(
                                                    value: data.branchId
                                                        .toString(),
                                                    alignment:
                                                        Alignment.centerRight,
                                                    child: Text(
                                                      data.branchName
                                                          .toString(),
                                                      style: const TextStyle(
                                                        fontSize: 13.5,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color:
                                                            AppColors.onSurface,
                                                      ),
                                                    ),
                                                  );
                                                })
                                                .toList(),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                _groupContainer(
                                  children: [
                                    _groupedRow(
                                      label: 'Customer Name *',
                                      child: TextFormField(
                                        controller: clientName,
                                        textAlign: TextAlign.right,
                                        style: const TextStyle(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.onSurface,
                                        ),
                                        decoration: const InputDecoration(
                                          hintText: 'Enter name',
                                          hintStyle: TextStyle(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.onSurfaceVariant,
                                          ),
                                          border: InputBorder.none,
                                          isDense: true,
                                          contentPadding: EdgeInsets.zero,
                                        ),
                                      ),
                                      trailing: InkWell(
                                        borderRadius: BorderRadius.circular(8),
                                        onTap: () async {
                                          if (contactPermission == 'true') {
                                            selectContact();
                                          } else {
                                            contactPermissionDialog(context);
                                          }
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(6),
                                          decoration: BoxDecoration(
                                            color: AppColors.primaryContainer,
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.contacts_outlined,
                                            size: 16,
                                            color: AppColors.primaryColor,
                                          ),
                                        ),
                                      ),
                                    ),
                                    _groupDivider(),
                                    _groupedRow(
                                      label: 'Contact Number *',
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          GestureDetector(
                                            onTap: () {
                                              showCountryPicker(
                                                context: context,
                                                searchAutofocus: false,
                                                showPhoneCode: true,
                                                onSelect: (Country country) {
                                                  setState(() {
                                                    code = country.phoneCode;
                                                  });
                                                },
                                              );
                                            },
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 7,
                                                    vertical: 2.5,
                                                  ),
                                              decoration: BoxDecoration(
                                                color: AppColors.screenBg,
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                                border: Border.all(
                                                  color:
                                                      AppColors.outlineVariant,
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text(
                                                    "+$code",
                                                    style: const TextStyle(
                                                      fontSize: 12,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color: AppColors
                                                          .primaryColor,
                                                    ),
                                                  ),
                                                  const Icon(
                                                    Icons.arrow_drop_down,
                                                    size: 16,
                                                    color:
                                                        AppColors.primaryColor,
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: TextFormField(
                                              controller: contactNo,
                                              keyboardType:
                                                  TextInputType.number,
                                              textAlign: TextAlign.right,
                                              style: const TextStyle(
                                                fontSize: 13.5,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.onSurface,
                                              ),
                                              decoration: const InputDecoration(
                                                hintText: 'Enter phone number',
                                                hintStyle: TextStyle(
                                                  fontSize: 13.5,
                                                  fontWeight: FontWeight.w400,
                                                  color: AppColors
                                                      .onSurfaceVariant,
                                                ),
                                                border: InputBorder.none,
                                                isDense: true,
                                                contentPadding: EdgeInsets.zero,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    _groupDivider(),
                                    _selectorRow(
                                      label: 'Assign Staff',
                                      value: assignStaff,
                                      isDefaultHint:
                                          assignStaff == 'Assign Staff',
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AlertDialog(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                              ),
                                              scrollable: true,
                                              title: const Text(
                                                'Assign Staff',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              content: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  SizedBox(
                                                    width: double.maxFinite,
                                                    child: ListView.separated(
                                                      shrinkWrap: true,
                                                      physics:
                                                          const NeverScrollableScrollPhysics(),
                                                      itemCount: commonDetails!
                                                          .data
                                                          .staff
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
                                                      itemBuilder: (context, ind) {
                                                        return InkWell(
                                                          onTap: () {
                                                            setState(() {
                                                              assignStaff =
                                                                  commonDetails!
                                                                      .data
                                                                      .staff[ind]
                                                                      .staffName
                                                                      .toString();
                                                              assignStaffId =
                                                                  commonDetails!
                                                                      .data
                                                                      .staff[ind]
                                                                      .userId
                                                                      .toString();
                                                              Navigator.pop(
                                                                context,
                                                                true,
                                                              );
                                                            });
                                                          },
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.symmetric(
                                                                  vertical: 12,
                                                                ),
                                                            child: Text(
                                                              commonDetails!
                                                                  .data
                                                                  .staff[ind]
                                                                  .staffName
                                                                  .toString(),
                                                              style:
                                                                  const TextStyle(
                                                                    fontSize:
                                                                        14.5,
                                                                  ),
                                                            ),
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                  InkWell(
                                                    onTap: () {
                                                      setState(() {
                                                        assignStaff =
                                                            'Un Assigned';
                                                        assignStaffId = '';
                                                        Navigator.pop(
                                                          context,
                                                          true,
                                                        );
                                                      });
                                                    },
                                                    child: const SizedBox(
                                                      height: 10,
                                                      child: Text(''),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                    _groupDivider(),
                                    _groupedRow(
                                      label: 'Cost',
                                      child: TextFormField(
                                        controller: cost,
                                        keyboardType: TextInputType.number,
                                        textAlign: TextAlign.right,
                                        style: const TextStyle(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.onSurface,
                                        ),
                                        decoration: const InputDecoration(
                                          hintText: 'Enter cost',
                                          hintStyle: TextStyle(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.onSurfaceVariant,
                                          ),
                                          border: InputBorder.none,
                                          isDense: true,
                                          contentPadding: EdgeInsets.zero,
                                        ),
                                      ),
                                    ),
                                    _groupDivider(),
                                    _selectorRow(
                                      label: 'Lead Category',
                                      value: leadType,
                                      isDefaultHint:
                                          leadType == 'Lead Category',
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AlertDialog(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                              ),
                                              scrollable: true,
                                              title: const Text(
                                                'Lead Category',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              content: SizedBox(
                                                width: double.maxFinite,
                                                height:
                                                    MediaQuery.of(
                                                      context,
                                                    ).size.height *
                                                    .45,
                                                child: ListView.separated(
                                                  shrinkWrap: true,
                                                  itemCount: commonDetails!
                                                      .data
                                                      .leadCategory
                                                      .length,
                                                  separatorBuilder: (_, __) =>
                                                      const Divider(
                                                        height: 1,
                                                        color: AppColors
                                                            .outlineVariant,
                                                      ),
                                                  itemBuilder: (context, ind) {
                                                    return InkWell(
                                                      onTap: () async {
                                                        leadSubTypeList =
                                                            await HttpService.leadSubType(
                                                              commonDetails!
                                                                  .data
                                                                  .leadCategory[ind]
                                                                  .leadCategoryId
                                                                  .toString(),
                                                            );
                                                        setState(() {
                                                          leadSubType =
                                                              'Lead Sub Category';
                                                          leadSubTypeId = '';
                                                          leadType = commonDetails!
                                                              .data
                                                              .leadCategory[ind]
                                                              .leadCategory
                                                              .toString();
                                                          leadTypeId = commonDetails!
                                                              .data
                                                              .leadCategory[ind]
                                                              .leadCategoryId
                                                              .toString();
                                                          Navigator.pop(
                                                            context,
                                                            true,
                                                          );
                                                        });
                                                      },
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets.symmetric(
                                                              vertical: 12,
                                                            ),
                                                        child: Text(
                                                          commonDetails!
                                                              .data
                                                              .leadCategory[ind]
                                                              .leadCategory
                                                              .toString(),
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 14.5,
                                                              ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            );
                                          },
                                        );
                                      },
                                      trailingAction: InkWell(
                                        borderRadius: BorderRadius.circular(12),
                                        onTap: () {
                                          final scaffoldContext = context;
                                          showDialog(
                                            context: scaffoldContext,
                                            builder:
                                                (
                                                  BuildContext dialogContext,
                                                ) => AddLeadCategoryDialog(
                                                  onSubmit: (leadName, cost, subcategory) async {
                                                    final token =
                                                        await Common.getSharedPref(
                                                          'token',
                                                        );
                                                    final response =
                                                        await HttpService.postLeadCategory(
                                                          leadName,
                                                          cost,
                                                          subcategory,
                                                        );
                                                    if (response != null &&
                                                        response.status) {
                                                      final refreshed =
                                                          await HttpService.addLeadCommonData(
                                                            token,
                                                          );
                                                      setState(() {
                                                        commonDetails =
                                                            refreshed;
                                                        final last = refreshed
                                                            .data
                                                            .leadCategory
                                                            .last;
                                                        leadType =
                                                            last.leadCategory;
                                                        leadTypeId = last
                                                            .leadCategoryId
                                                            .toString();
                                                        leadTypeVal.text =
                                                            last.leadCategory;
                                                        leadSubType =
                                                            'Lead Sub Category';
                                                        leadSubTypeId = '';
                                                      });
                                                      Navigator.pop(
                                                        dialogContext,
                                                      );
                                                      ScaffoldMessenger.of(
                                                        scaffoldContext,
                                                      ).showSnackBar(
                                                        const SnackBar(
                                                          content: Text(
                                                            "Lead category added successfully",
                                                          ),
                                                          backgroundColor:
                                                              AppColors.success,
                                                        ),
                                                      );
                                                    } else {
                                                      ScaffoldMessenger.of(
                                                        scaffoldContext,
                                                      ).showSnackBar(
                                                        const SnackBar(
                                                          content: Text(
                                                            "Failed to add lead category",
                                                          ),
                                                          backgroundColor:
                                                              AppColors.error,
                                                        ),
                                                      );
                                                    }
                                                  },
                                                ),
                                          );
                                        },
                                        child: const Icon(
                                          Icons.add_circle_outline,
                                          size: 19,
                                          color: AppColors.primaryColor,
                                        ),
                                      ),
                                    ),
                                    if (leadSubTypeList != null &&
                                        leadSubTypeList!.data!.isNotEmpty) ...[
                                      _groupDivider(),
                                      _selectorRow(
                                        label: 'Lead Sub Category',
                                        value: leadSubType,
                                        isDefaultHint:
                                            leadSubType == 'Lead Sub Category',
                                        onTap: () {
                                          showDialog(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return AlertDialog(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                ),
                                                scrollable: true,
                                                title: const Text(
                                                  'Lead Sub Category',
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                                content: SizedBox(
                                                  width: double.maxFinite,
                                                  height:
                                                      MediaQuery.of(
                                                        context,
                                                      ).size.height *
                                                      0.45,
                                                  child: ListView.separated(
                                                    shrinkWrap: true,
                                                    itemCount: leadSubTypeList!
                                                        .data!
                                                        .length,
                                                    separatorBuilder: (_, __) =>
                                                        const Divider(
                                                          height: 1,
                                                          color: AppColors
                                                              .outlineVariant,
                                                        ),
                                                    itemBuilder: (context, subIndex) {
                                                      return InkWell(
                                                        onTap: () {
                                                          setState(() {
                                                            leadSubType =
                                                                leadSubTypeList!
                                                                    .data![subIndex]
                                                                    .leadSubCategory
                                                                    .toString();
                                                            leadSubTypeId =
                                                                leadSubTypeList!
                                                                    .data![subIndex]
                                                                    .leadSubCategoryId
                                                                    .toString();
                                                            Navigator.pop(
                                                              context,
                                                              true,
                                                            );
                                                          });
                                                        },
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                vertical: 12,
                                                              ),
                                                          child: Text(
                                                            leadSubTypeList!
                                                                .data![subIndex]
                                                                .leadSubCategory
                                                                .toString(),
                                                            style:
                                                                const TextStyle(
                                                                  fontSize:
                                                                      14.5,
                                                                ),
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                              );
                                            },
                                          );
                                        },
                                      ),
                                    ],
                                    _groupDivider(),
                                    _selectorRow(
                                      label: 'Lead Source',
                                      value: leadSource,
                                      isDefaultHint: false,
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (_) {
                                            return AlertDialog(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                              ),
                                              title: const Text(
                                                'Lead Source',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              content: SizedBox(
                                                width: double.maxFinite,
                                                height:
                                                    MediaQuery.of(
                                                      context,
                                                    ).size.height *
                                                    0.45,
                                                child: ListView.separated(
                                                  itemCount: commonDetails!
                                                      .data
                                                      .leadSource
                                                      .length,
                                                  separatorBuilder: (_, __) =>
                                                      const Divider(
                                                        height: 1,
                                                        color: AppColors
                                                            .outlineVariant,
                                                      ),
                                                  itemBuilder: (context, ind) {
                                                    return InkWell(
                                                      onTap: () {
                                                        setState(() {
                                                          leadSource =
                                                              commonDetails!
                                                                  .data
                                                                  .leadSource[ind]
                                                                  .leadSource;
                                                          leadSourceId =
                                                              commonDetails!
                                                                  .data
                                                                  .leadSource[ind]
                                                                  .leadSourceId;
                                                          leadSourceVal.text =
                                                              commonDetails!
                                                                  .data
                                                                  .leadSource[ind]
                                                                  .leadSource;
                                                        });
                                                        Navigator.pop(context);
                                                      },
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets.symmetric(
                                                              vertical: 12,
                                                            ),
                                                        child: Text(
                                                          commonDetails!
                                                              .data
                                                              .leadSource[ind]
                                                              .leadSource,
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 14.5,
                                                              ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            );
                                          },
                                        );
                                      },
                                      trailingAction: InkWell(
                                        borderRadius: BorderRadius.circular(12),
                                        onTap: () {
                                          showDialog(
                                            context: context,
                                            builder: (_) => AddLeadSourceDialog(
                                              onSubmit: (leadSourceName) async {
                                                final token =
                                                    await Common.getSharedPref(
                                                      'token',
                                                    );
                                                final response =
                                                    await HttpService.postLeadSource(
                                                      leadSourceName,
                                                    );
                                                if (response != null &&
                                                    response.status) {
                                                  final refreshed =
                                                      await HttpService.addLeadCommonData(
                                                        token,
                                                      );
                                                  setState(() {
                                                    commonDetails = refreshed;
                                                  });
                                                  Navigator.pop(context);
                                                } else {
                                                  ScaffoldMessenger.of(
                                                    context,
                                                  ).showSnackBar(
                                                    const SnackBar(
                                                      content: Text(
                                                        "Failed to add lead source",
                                                      ),
                                                      backgroundColor:
                                                          AppColors.error,
                                                    ),
                                                  );
                                                }
                                              },
                                            ),
                                          );
                                        },
                                        child: const Icon(
                                          Icons.add_circle_outline,
                                          size: 19,
                                          color: AppColors.primaryColor,
                                        ),
                                      ),
                                    ),
                                    _groupDivider(),
                                    _selectorRow(
                                      label: 'Priority',
                                      value: priority,
                                      isDefaultHint: false,
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AlertDialog(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                              ),
                                              scrollable: true,
                                              title: const Text(
                                                'Priority',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              content: SizedBox(
                                                width: double.maxFinite,
                                                child: ListView.separated(
                                                  shrinkWrap: true,
                                                  physics:
                                                      const NeverScrollableScrollPhysics(),
                                                  itemCount: commonDetails!
                                                      .data
                                                      .priority
                                                      .length,
                                                  separatorBuilder: (_, __) =>
                                                      const Divider(
                                                        height: 1,
                                                        color: AppColors
                                                            .outlineVariant,
                                                      ),
                                                  itemBuilder: (context, ind) {
                                                    return InkWell(
                                                      onTap: () {
                                                        setState(() {
                                                          priority =
                                                              commonDetails!
                                                                  .data
                                                                  .priority[ind]
                                                                  .priority
                                                                  .toString();
                                                          priorityId =
                                                              commonDetails!
                                                                  .data
                                                                  .priority[ind]
                                                                  .priorityId
                                                                  .toString();
                                                          Navigator.pop(
                                                            context,
                                                            true,
                                                          );
                                                        });
                                                      },
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets.symmetric(
                                                              vertical: 12,
                                                            ),
                                                        child: Text(
                                                          commonDetails!
                                                              .data
                                                              .priority[ind]
                                                              .priority
                                                              .toString(),
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 14.5,
                                                              ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ],
                                ),

                                _groupContainer(
                                  children: [
                                    _groupedRow(
                                      label: 'Address',
                                      child: TextFormField(
                                        controller: address,
                                        maxLines: 2,
                                        minLines: 1,
                                        textAlign: TextAlign.right,
                                        style: const TextStyle(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.onSurface,
                                        ),
                                        decoration: const InputDecoration(
                                          hintText: 'Enter address',
                                          hintStyle: TextStyle(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.onSurfaceVariant,
                                          ),
                                          border: InputBorder.none,
                                          isDense: true,
                                          contentPadding: EdgeInsets.zero,
                                        ),
                                      ),
                                    ),
                                    _groupDivider(),
                                    _groupedRow(
                                      label: 'Remarks',
                                      child: TextFormField(
                                        controller: remark,
                                        maxLines: 2,
                                        minLines: 1,
                                        textAlign: TextAlign.right,
                                        style: const TextStyle(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.onSurface,
                                        ),
                                        decoration: const InputDecoration(
                                          hintText: 'Enter remarks',
                                          hintStyle: TextStyle(
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w400,
                                            color: AppColors.onSurfaceVariant,
                                          ),
                                          border: InputBorder.none,
                                          isDense: true,
                                          contentPadding: EdgeInsets.zero,
                                        ),
                                      ),
                                    ),
                                    _groupDivider(),
                                    _selectorRow(
                                      label: 'Call Result',
                                      value: callResult,
                                      isDefaultHint: false,
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AlertDialog(
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                              ),
                                              scrollable: true,
                                              title: const Text(
                                                'Status',
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              content: SizedBox(
                                                width: double.maxFinite,
                                                child: ListView.separated(
                                                  shrinkWrap: true,
                                                  physics:
                                                      const NeverScrollableScrollPhysics(),
                                                  itemCount: commonDetails!
                                                      .data
                                                      .callResult
                                                      .length,
                                                  separatorBuilder: (_, __) =>
                                                      const Divider(
                                                        height: 1,
                                                        color: AppColors
                                                            .outlineVariant,
                                                      ),
                                                  itemBuilder: (context, ind) {
                                                    return InkWell(
                                                      onTap: () {
                                                        setState(() {
                                                          callResult =
                                                              commonDetails!
                                                                  .data
                                                                  .callResult[ind]
                                                                  .callResult
                                                                  .toString();
                                                          callResultId =
                                                              commonDetails!
                                                                  .data
                                                                  .callResult[ind]
                                                                  .callResultId
                                                                  .toString();
                                                          if (callResultId !=
                                                              '2') {
                                                            nextFollowupDate =
                                                                '';
                                                          }
                                                          Navigator.pop(
                                                            context,
                                                            true,
                                                          );
                                                        });
                                                      },
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets.symmetric(
                                                              vertical: 12,
                                                            ),
                                                        child: Text(
                                                          commonDetails!
                                                              .data
                                                              .callResult[ind]
                                                              .callResult
                                                              .toString(),
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 14.5,
                                                              ),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                ),
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                    if (callResultId == '2') ...[
                                      _groupDivider(),
                                      _groupedRow(
                                        label: 'Next Followup Date',
                                        child: InkWell(
                                          onTap: () async {
                                            await showDatePicker(
                                              context: context,
                                              initialDate: DateTime.now(),
                                              firstDate: DateTime.now(),
                                              lastDate: DateTime(2100),
                                            ).then((selectedDate) {
                                              if (selectedDate != null) {
                                                showTimePicker(
                                                  context: context,
                                                  initialTime: TimeOfDay.now(),
                                                ).then((selectedTime) {
                                                  String newDate = selectedDate
                                                      .toString();
                                                  newDate = newDate.substring(
                                                    0,
                                                    newDate.indexOf(" "),
                                                  );
                                                  String convertedNewDate =
                                                      getYmdFromDmy(newDate);
                                                  if (selectedTime != null) {
                                                    setState(() {
                                                      nextFollowupDate1.text =
                                                          "$convertedNewDate ${selectedTime.format(context)}";
                                                    });
                                                  }
                                                });
                                              }
                                            });
                                          },
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              Flexible(
                                                child: Text(
                                                  nextFollowupDate1.text.isEmpty
                                                      ? 'Select date & time'
                                                      : nextFollowupDate1.text,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  textAlign: TextAlign.right,
                                                  style: TextStyle(
                                                    fontSize: 13,
                                                    fontWeight:
                                                        nextFollowupDate1
                                                            .text
                                                            .isEmpty
                                                        ? FontWeight.w400
                                                        : FontWeight.w600,
                                                    color:
                                                        nextFollowupDate1
                                                            .text
                                                            .isEmpty
                                                        ? AppColors
                                                              .onSurfaceVariant
                                                        : AppColors.onSurface,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 4),
                                              const Icon(
                                                Icons.calendar_today_outlined,
                                                size: 15,
                                                color: AppColors.primaryColor,
                                              ),
                                            ],
                                          ),
                                        ),
                                        trailing: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            if (checked)
                                              Container(
                                                width: 66,
                                                height: 30,
                                                margin: const EdgeInsets.only(
                                                  right: 6,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: AppColors.screenBg,
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  border: Border.all(
                                                    color: AppColors
                                                        .outlineVariant,
                                                  ),
                                                ),
                                                child: Row(
                                                  children: [
                                                    Expanded(
                                                      child: TextFormField(
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: const TextStyle(
                                                          fontSize: 12,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                        decoration:
                                                            const InputDecoration(
                                                              border:
                                                                  InputBorder
                                                                      .none,
                                                              isDense: true,
                                                              contentPadding:
                                                                  EdgeInsets
                                                                      .zero,
                                                            ),
                                                        controller: timeBefore,
                                                        keyboardType:
                                                            const TextInputType.numberWithOptions(
                                                              decimal: false,
                                                              signed: true,
                                                            ),
                                                      ),
                                                    ),
                                                    Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        InkWell(
                                                          onTap: () {
                                                            int currentValue =
                                                                int.parse(
                                                                  timeBefore
                                                                      .text,
                                                                );
                                                            setState(() {
                                                              currentValue++;
                                                              timeBefore.text =
                                                                  currentValue
                                                                      .toString();
                                                            });
                                                          },
                                                          child: const Icon(
                                                            Icons
                                                                .keyboard_arrow_up,
                                                            size: 14,
                                                            color: AppColors
                                                                .primaryColor,
                                                          ),
                                                        ),
                                                        InkWell(
                                                          onTap: () {
                                                            int currentValue =
                                                                int.parse(
                                                                  timeBefore
                                                                      .text,
                                                                );
                                                            setState(() {
                                                              currentValue--;
                                                              timeBefore.text =
                                                                  (currentValue >
                                                                              0
                                                                          ? currentValue
                                                                          : 0)
                                                                      .toString();
                                                            });
                                                          },
                                                          child: const Icon(
                                                            Icons
                                                                .keyboard_arrow_down,
                                                            size: 14,
                                                            color: AppColors
                                                                .primaryColor,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            InkWell(
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              onTap: toggleTextFieldVisibility,
                                              child: Container(
                                                padding: const EdgeInsets.all(
                                                  6,
                                                ),
                                                decoration: BoxDecoration(
                                                  color: checked
                                                      ? AppColors
                                                            .primaryContainer
                                                      : AppColors.screenBg,
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Icon(
                                                  checked
                                                      ? Icons
                                                            .notifications_active
                                                      : Icons
                                                            .notifications_outlined,
                                                  size: 16,
                                                  color: checked
                                                      ? AppColors.primaryColor
                                                      : AppColors
                                                            .onSurfaceVariant,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ],
                                ),

                                if (commonDetails!
                                    .data
                                    .additionalFields
                                    .isNotEmpty)
                                  _groupContainer(
                                    children: [
                                      ListView.separated(
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemCount: commonDetails!
                                            .data
                                            .additionalFields
                                            .length,
                                        separatorBuilder: (_, __) =>
                                            _groupDivider(),
                                        itemBuilder: (context, index) {
                                          return decriptionUi(index);
                                        },
                                      ),
                                    ],
                                  ),

                                const SizedBox(height: 6),

                                SizedBox(
                                  width: double.infinity,
                                  height: 46,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          AppColors.buttonPrimaryBg,
                                      foregroundColor:
                                          AppColors.buttonPrimaryFg,
                                      elevation: 1,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: _handleSubmit,
                                    child: const Text(
                                      'Submit',
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : Padding(
                            padding: const EdgeInsets.symmetric(vertical: 20),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: AppColors.outlineVariant,
                                ),
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: <Widget>[
                                  Image.asset(
                                    'assets/main/packageimage.png',
                                    height: 160,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(16),
                                    child: Column(
                                      children: [
                                        const Text(
                                          'Package Expired..',
                                          style: TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.error,
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        SizedBox(
                                          width: double.infinity,
                                          height: 42,
                                          child: ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor:
                                                  AppColors.primaryColor,
                                              foregroundColor: Colors.white,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                            ),
                                            onPressed: () => _upgrade(context),
                                            child: const Text(
                                              "UPGRADE",
                                              style: TextStyle(
                                                fontWeight: FontWeight.w700,
                                              ),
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
                        width: 140,
                        height: 40,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryColor,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          onPressed: () => getData(),
                          child: const Text(
                            'Try Again',
                            style: TextStyle(
                              fontSize: 13.5,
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

  Future<dynamic> contactPermissionDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    color: AppColors.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.contacts_outlined,
                    size: 28,
                    color: AppColors.primaryColor,
                  ),
                ),
                const SizedBox(height: 14),
                const Text(
                  "Permission",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppColors.onSurface,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Our app accesses your contact book to help you efficiently manage and organize your contacts. Specifically, we allow you to save or update contact information directly in your device’s contact list.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.4,
                    color: AppColors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.error,
                          side: const BorderSide(color: AppColors.error),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                        onPressed: () => Navigator.pop(context),
                        child: const Text(
                          "Deny",
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                        ),
                        onPressed: () async {
                          Navigator.pop(context);
                          contactPermission = "true";
                          setState(() {
                            Common.saveSharedPref(
                              "getContactPermission",
                              'true',
                            );
                            selectContact();
                          });
                        },
                        child: const Text(
                          "Allow",
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _upgrade(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Upgrade Package !!!',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          content: const Text(
            'Please contact the support team to upgrade your current plan',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                'Close',
                style: TextStyle(color: AppColors.onSurfaceVariant),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onPressed: () async {
                String url = 'tel:${configure!.data!.supportTeamNumber}';
                await launchUrl(Uri.parse(url));
              },
              child: const Text('Call'),
            ),
          ],
        );
      },
    );
  }

  Widget decriptionUi(index) {
    _controllers.add(TextEditingController());
    return _groupedRow(
      label: commonDetails!.data.additionalFields[index].fieldName,
      child: TextFormField(
        textAlign: TextAlign.right,
        style: const TextStyle(
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
          color: AppColors.onSurface,
        ),
        onSaved: (val) {
          descriptions.add("");
          descriptions[index] = {
            "id": commonDetails!.data.additionalFields[index].id,
            "name": commonDetails!.data.additionalFields[index].fieldName,
            "value": val,
          };
        },
        decoration: const InputDecoration(
          hintText: 'Enter value',
          hintStyle: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w400,
            color: AppColors.onSurfaceVariant,
          ),
          border: InputBorder.none,
          isDense: true,
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }

  // Future<void> selectContact() async {
  //   // Check and request permissions
  //   if (await FlutterContacts.requestPermission()) {
  //     // Pick a contact
  //     final Contact? contact = await FlutterContacts.openExternalPick();
  //     if (contact != null && contact.phones.isNotEmpty) {
  //       String number = contact.phones.first.number;
  //       String name = contact.displayName;

  //       contactNo.text = number.replaceAll(RegExp(r'[ ()-]'), '');
  //       clientName.text = name;

  //       setState(() {});
  //     }
  //   } else {
  //     Common.toastMessaage(
  //         "Permission denied! Please enable contacts access.", Colors.red);
  //   }
  // }
  Future<void> selectContact() async {
    if (await FlutterContacts.requestPermission()) {
      final Contact? contact = await FlutterContacts.openExternalPick();
      if (contact != null && contact.phones.isNotEmpty) {
        String number = contact.phones.first.number;
        String name = contact.displayName;
        number = number.replaceAll(RegExp(r'[^\d+]'), '');
        if (number.startsWith('+') && number.length > 10) {
          number = number.substring(number.length - 10);
        } else if (number.length > 10) {
          number = number.substring(number.length - 10);
        }
        contactNo.text = number;
        clientName.text = name;
        setState(() {});
      }
    } else {
      Common.toastMessaage(
        "Permission denied! Please enable contacts access.",
        Colors.red,
      );
    }
  }
}
