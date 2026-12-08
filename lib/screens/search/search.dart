// // ignore_for_file: must_be_immutable

// import 'dart:developer';

// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:login2/core/common.dart';
// import 'package:login2/models/search/search.dart';
// import 'package:login2/screens/accounts/clients/clientDetails.dart';
// import 'package:login2/screens/leadManagement/leadDetails.dart';
// import 'package:login2/service/service.dart';
// import 'package:login2/core/theme/app_colors.dart';
// import '../../models/lead_management/cloudCallModel.dart';
// import '../../models/lead_management/viewLeadsModel.dart';
// import '../leadManagement/add_followup.dart';

// class Search extends StatefulWidget {
//   String token;
//   bool editLead;
//   bool deleteLead;
//   bool cloudCall;
//   String? leadType;
//   String? pageName;
//   dynamic status; // Add this line
//   dynamic staff; // Add this line
//   bool? isCalled; // Add this line
//   DateTime? fromDate; // Add this line
//   DateTime? toDate; // Add this line
//   dynamic category; // Add this line

//   Search({
//     super.key,
//     required this.cloudCall,
//     required this.editLead,
//     required this.deleteLead,
//     required this.token,
//     required this.leadType,
//     this.pageName,
//     this.status, // Add this line
//     this.staff, // Add this line
//     this.isCalled, // Add this line
//     this.fromDate, // Add this line
//     this.toDate, // Add this line
//     this.category, // Add this line
//   });

//   @override
//   State<Search> createState() => _SearchState();
// }

// class _SearchState extends State<Search> {
//   TextEditingController searchController = TextEditingController();
//   SearchDataModel? response;
//   ViewLeadsModel? viewLeads;
//   bool result = true;
//   bool isLoading = false;
//   bool custSwitch = true;
//   bool leadSwitch = true;
//   String statusWise = '';
//   String statusWiseId = '';
//   String multiBranch = '';
//   String roleId = '';
//   String statusCatId = '';
//   String type = '';
//   DateTime? fromdate;
//   DateTime? todate;
//   bool isSort = true;
//   int page = 1;
//   int pageSize = 20;
//   String? branch;
//   var outputFormat = DateFormat('dd-MM-yyyy');
//   dynamic status;
//   List checkedResponseItems = [];
//   List checkedresponseItemsName = [];
//   List checkedCategoryItems = [];
//   List checkedCategoryItemsName = [];
//   List checkedPriorityItems = [];
//   List checkedPriorityItemsName = [];
//   List checkedAssignedStaffItems = [];
//   List checkedAssignedStaffItemsName = [];
//   bool? isCalled = true;
//   final List<Color> _colors = [
//     Colors.black,
//     Colors.teal,
//     Colors.amberAccent,
//     Colors.redAccent,
//     Colors.green.shade800,
//     Colors.blueAccent,
//     Colors.black,
//     Colors.teal,
//     Colors.amberAccent,
//     Colors.redAccent,
//     Colors.green.shade800,
//     Colors.blueAccent,
//     Colors.black,
//     Colors.teal,
//     Colors.amberAccent,
//     Colors.redAccent,
//     Colors.green.shade800,
//     Colors.blueAccent,
//     Colors.black,
//     Colors.teal,
//     Colors.amberAccent,
//     Colors.redAccent,
//     Colors.green.shade800,
//     Colors.blueAccent,
//     Colors.black,
//     Colors.teal,
//     Colors.amberAccent,
//     Colors.redAccent,
//     Colors.green.shade800,
//     Colors.blueAccent,
//     Colors.black,
//     Colors.teal,
//     Colors.amberAccent,
//     Colors.redAccent,
//     Colors.green.shade800,
//     Colors.blueAccent,
//     Colors.black,
//     Colors.teal,
//     Colors.amberAccent,
//     Colors.redAccent,
//     Colors.green.shade800,
//     Colors.blueAccent,
//     Colors.black,
//     Colors.teal,
//     Colors.amberAccent,
//     Colors.redAccent,
//     Colors.green.shade800,
//     Colors.blueAccent,
//     Colors.black,
//     Colors.teal,
//     Colors.amberAccent,
//     Colors.redAccent,
//     Colors.green.shade800,
//     Colors.blueAccent,
//     Colors.black,
//     Colors.teal,
//     Colors.amberAccent,
//     Colors.redAccent,
//     Colors.green.shade800,
//     Colors.blueAccent,
//     Colors.black,
//     Colors.teal,
//     Colors.amberAccent,
//     Colors.redAccent,
//     Colors.green.shade800,
//     Colors.blueAccent,
//     Colors.black,
//     Colors.teal,
//     Colors.amberAccent,
//     Colors.redAccent,
//     Colors.green.shade800,
//     Colors.blueAccent,
//   ];
//   getData(sort, isFirst, status1) async {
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
//     statusWise = await Common.getSharedPref("statusWise");
//     roleId = await Common.getSharedPref("roleId");
//     multiBranch = await Common.getSharedPref("multiBranch");
//     if (statusWise == 'yes') {
//       statusWiseId = await Common.getSharedPref("statusWisId");
//       statusCatId = await Common.getSharedPref("statusCatId");
//       type = await Common.getSharedPref("type");
//       viewLeads = await HttpService.viewLeadsSts(
//         widget.token,
//         fromdate,
//         todate,
//         type,
//         statusCatId,
//         statusWiseId,
//         sort,
//         page,
//         pageSize,
//         isFirst,
//         branch,
//       );
//       if (viewLeads != null) {
//         // fromdate = DateTime.parse(viewLeads!.data!.fromdate.toString());
//         // todate = DateTime.parse(viewLeads!.data!.todate.toString());
//         setState(() {});
//       }
//     } else {
//       try {
//         Map<String, dynamic> body = {
//           "token": widget.token,
//           if (fromdate != null) "fromDate": outputFormat.format(fromdate!),
//           if (todate != null) "toDate": outputFormat.format(todate!),
//           if (fromdate == null) "fromDate": "",
//           if (todate == null) "toDate": "",
//           "callResultId": status1 ?? "",
//           //status1 == "-1" ? "" : status1,
//           "leadCategoryId": checkedCategoryItems,
//           "callResponseId": checkedResponseItems,
//           "staffId": checkedAssignedStaffItems,
//           "isCalled": isCalled,
//           "priority": checkedPriorityItems,
//           "sort": sort,
//           "page": page,
//           "pageSize": pageSize,
//           "isFirst": isFirst,
//           "leadType": widget.leadType ?? "",
//           // "call_status": widget.callStatus ?? "",
//           "branchId": branch ?? "",
//         };
//         log(body.toString());
//         viewLeads = await HttpService.viewLeads(body);
//       } catch (e) {
//         log(e.toString());
//       }
//     }
//     // getList();
//   }

//   getList() async {
//     setState(() {
//       isLoading = true;
//     });
//     response = await HttpService.getSearchData(searchController.text);
//     if (response != null && response!.status == true) {
//       setState(() {
//         isLoading = false;
//       });
//     } else {
//       setState(() {
//         isLoading = false;
//       });
//     }
//   }

//   @override
//   void initState() {
//     getData('desc', false, status);
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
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
//                             'Search',
//                             style: TextStyle(color: Colors.white, fontSize: 18),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             body: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.all(10.0),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         SizedBox(
//                           width: MediaQuery.of(context).size.width * 0.6,
//                           child: TextFormField(
//                             autofocus: true,
//                             style: const TextStyle(color: Colors.black),
//                             controller: searchController,
//                             decoration: InputDecoration(
//                               contentPadding: const EdgeInsets.all(8),
//                               hintStyle: const TextStyle(color: Colors.black),
//                               hintText: 'Search',
//                               filled: true,
//                               fillColor: Colors.grey.shade300,
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(5),
//                                 borderSide: BorderSide
//                                     .none, // Set the border color to none
//                               ),
//                               prefixIcon: const Icon(
//                                 Icons.search,
//                                 color: Colors.black,
//                               ),
//                             ),
//                           ),
//                         ),
//                         InkWell(
//                           onTap: () {
//                             FocusScope.of(context).unfocus();
//                             setState(() {
//                               getList();
//                             });
//                           },
//                           child: Container(
//                             width: MediaQuery.of(context).size.width * 0.31,
//                             height: 45,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(4),
//                               color: AppColors.buttonPrimaryBg,
//                             ),
//                             child: const Center(
//                               child: Text(
//                                 "Search",
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   color: AppColors.buttonPrimaryFg,
//                                   fontWeight: FontWeight.w600,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   isLoading == true
//                       ? LinearProgressIndicator(color: Colors.blue.shade600)
//                       : response == null || searchController.text == ""
//                       ? noResultWidget(context, "Type to search...")
//                       : response!.data.customers.isEmpty &&
//                             response!.data.leadData.isEmpty
//                       ? noResultWidget(context, "No Result Found")
//                       : Column(
//                           children: [
//                             if (response!.data.customers.isNotEmpty)
//                               Padding(
//                                 padding: const EdgeInsets.symmetric(
//                                   vertical: 8.0,
//                                 ),
//                                 child: GestureDetector(
//                                   onTap: () {
//                                     setState(() {
//                                       custSwitch = !custSwitch;
//                                     });
//                                   },
//                                   child: Container(
//                                     width: MediaQuery.of(context).size.width,
//                                     color: Colors.grey.shade100,
//                                     child: const Padding(
//                                       padding: EdgeInsets.symmetric(
//                                         horizontal: 16.0,
//                                         vertical: 8.0,
//                                       ),
//                                       child: Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.spaceBetween,
//                                         children: [
//                                           Text(
//                                             "Customers",
//                                             style: TextStyle(
//                                               fontSize: 16,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                           Icon(
//                                             Icons
//                                                 .arrow_drop_down_circle_outlined,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             Visibility(
//                               visible: custSwitch,
//                               child: ListView.builder(
//                                 itemCount: response!.data.customers.length,
//                                 shrinkWrap: true,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 itemBuilder: (context, index) {
//                                   return Padding(
//                                     padding: const EdgeInsets.symmetric(
//                                       horizontal: 4.0,
//                                       vertical: 0,
//                                     ),
//                                     child: Card(
//                                       color: Colors.grey.shade100,
//                                       child: ListTile(
//                                         onTap: () {
//                                           Navigator.push(
//                                             context,
//                                             MaterialPageRoute(
//                                               builder: (context) =>
//                                                   ClientDetails(
//                                                     widget.token,
//                                                     response!
//                                                         .data
//                                                         .customers[index]
//                                                         .id,
//                                                   ),
//                                             ),
//                                           );
//                                         },
//                                         leading: const CircleAvatar(
//                                           backgroundColor: Colors.teal,
//                                           child: Icon(
//                                             Icons.person,
//                                             color: Colors.white,
//                                           ),
//                                         ),
//                                         title: Text(
//                                           response!.data.customers[index].name,
//                                         ),
//                                         subtitle: Text(
//                                           response!
//                                               .data
//                                               .customers[index]
//                                               .contactNo,
//                                         ),
//                                       ),
//                                     ),
//                                   );
//                                 },
//                               ),
//                             ),
//                             // if (response!.data.leadData.isNotEmpty)
//                             //   Padding(
//                             //     padding: const EdgeInsets.symmetric(
//                             //         vertical: 8.0),
//                             //     child: GestureDetector(
//                             //       onTap: () {
//                             //         setState(() {
//                             //           leadSwitch = !leadSwitch;
//                             //         });
//                             //       },
//                             //       child: Container(
//                             //           width: MediaQuery.of(context)
//                             //               .size
//                             //               .width,
//                             //           color: Colors.grey.shade100,
//                             //           child: const Padding(
//                             //             padding: EdgeInsets.symmetric(
//                             //                 horizontal: 16.0,
//                             //                 vertical: 8.0),
//                             //             child: Row(
//                             //               mainAxisAlignment:
//                             //                   MainAxisAlignment
//                             //                       .spaceBetween,
//                             //               children: [
//                             //                 Text(
//                             //                   "Leads",
//                             //                   style: TextStyle(
//                             //                       fontSize: 16,
//                             //                       fontWeight:
//                             //                           FontWeight.bold),
//                             //                 ),
//                             //                 Icon(Icons
//                             //                     .arrow_drop_down_circle_outlined)
//                             //               ],
//                             //             ),
//                             //           )),
//                             //     ),
//                             //   ),
//                             //  Visibility(
//                             //    visible: leadSwitch,
//                             //    child: ListView.builder(
//                             //      itemCount:
//                             //         response!.data.leadData.length,
//                             //     shrinkWrap: true,
//                             //      physics:
//                             //        const NeverScrollableScrollPhysics(),
//                             //     itemBuilder: (context, index) {
//                             //      return leadListWidget(context, index);
//                             //    },
//                             //    ),
//                             //  ),
//                             if (response!.data.leadData.isNotEmpty)
//                               Padding(
//                                 padding: const EdgeInsets.symmetric(
//                                   vertical: 8.0,
//                                 ),
//                                 child: GestureDetector(
//                                   onTap: () {
//                                     setState(() {
//                                       leadSwitch = !leadSwitch;
//                                     });
//                                   },
//                                   child: Container(
//                                     width: MediaQuery.of(context).size.width,
//                                     color: Colors.grey.shade100,
//                                     child: const Padding(
//                                       padding: EdgeInsets.symmetric(
//                                         horizontal: 16.0,
//                                         vertical: 8.0,
//                                       ),
//                                       child: Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.spaceBetween,
//                                         children: [
//                                           Text(
//                                             "Leads",
//                                             style: TextStyle(
//                                               fontSize: 16,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                           Icon(
//                                             Icons
//                                                 .arrow_drop_down_circle_outlined,
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             Visibility(
//                               visible: leadSwitch,
//                               child: ListView.builder(
//                                 itemCount: response!.data.leadData.length,
//                                 shrinkWrap: true,
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 itemBuilder: (context, index) {
//                                   return Dismissible(
//                                     key: Key(
//                                       response!
//                                           .data
//                                           .leadData[index]
//                                           .callMasterId
//                                           .toString(),
//                                     ),
//                                     background: Container(
//                                       color: Colors.green,
//                                       child: const Align(
//                                         alignment: Alignment.centerLeft,
//                                         child: Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.start,
//                                           children: <Widget>[
//                                             SizedBox(width: 20),
//                                             Icon(
//                                               Icons.call,
//                                               color: Colors.white,
//                                             ),
//                                             Text(
//                                               " Call",
//                                               style: TextStyle(
//                                                 color: Colors.white,
//                                                 fontWeight: FontWeight.w700,
//                                               ),
//                                             ),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                     secondaryBackground: Container(
//                                       color: Colors.blue,
//                                       child: const Align(
//                                         alignment: Alignment.centerRight,
//                                         child: Row(
//                                           mainAxisAlignment:
//                                               MainAxisAlignment.end,
//                                           children: <Widget>[
//                                             Icon(
//                                               Icons.add,
//                                               color: Colors.white,
//                                             ),
//                                             Text(
//                                               "Add Followup",
//                                               style: TextStyle(
//                                                 color: Colors.white,
//                                                 fontWeight: FontWeight.w700,
//                                               ),
//                                             ),
//                                             SizedBox(width: 20),
//                                           ],
//                                         ),
//                                       ),
//                                     ),
//                                     confirmDismiss: (direction) async {
//                                       if (direction ==
//                                           DismissDirection.endToStart) {
//                                         if (response!
//                                                 .data
//                                                 .leadData[index]
//                                                 .callResult !=
//                                             "Confirmed") {
//                                           Navigator.push(
//                                             context,
//                                             MaterialPageRoute(
//                                               builder: (context) => AddFollowup(
//                                                 widget.token,
//                                                 widget.editLead,
//                                                 widget.deleteLead,
//                                                 widget.cloudCall,
//                                                 response!
//                                                     .data
//                                                     .leadData[index]
//                                                     .callMasterId,
//                                                 pageName: widget.pageName,
//                                                 status: widget.status,
//                                                 staff: widget.staff,
//                                                 isCalled: widget.isCalled,
//                                                 fromDate: widget.fromDate
//                                                     ?.toIso8601String(),
//                                                 toDate: widget.toDate
//                                                     ?.toIso8601String(),
//                                                 category: widget.category,
//                                                 leadType: response!
//                                                     .data
//                                                     .leadData[index]
//                                                     .leadCategory,
//                                                 leadTypeId: response!
//                                                     .data
//                                                     .leadData[index]
//                                                     .leadCategoryId,
//                                                 leadSubType: response!
//                                                     .data
//                                                     .leadData[index]
//                                                     .leadSubCategory,
//                                                 leadSubTypeId: response!
//                                                     .data
//                                                     .leadData[index]
//                                                     .leadSubCategoryId,
//                                                 priorityId: response!
//                                                     .data
//                                                     .leadData[index]
//                                                     .priority,
//                                                 priority: response!
//                                                     .data
//                                                     .leadData[index]
//                                                     .priorityName,
//                                                 cost: response!
//                                                     .data
//                                                     .leadData[index]
//                                                     .cost,
//                                                 address: response!
//                                                     .data
//                                                     .leadData[index]
//                                                     .address,
//                                                 leadType1: widget.leadType,
//                                               ),
//                                             ),
//                                           );
//                                         } else {
//                                           Common.toastMessaage(
//                                             "You can't follow up on confirmed leads",
//                                             Colors.red,
//                                           );
//                                         }
//                                       } else {
//                                         if (viewLeads?.data.callPermission ==
//                                             false) {
//                                           showDialog(
//                                             context: context,
//                                             builder: (BuildContext ctx) {
//                                               return AlertDialog(
//                                                 title: const Text('Alert !!!'),
//                                                 content: Text(
//                                                   viewLeads!.data.warningMessage
//                                                       .toString(),
//                                                 ),
//                                                 actions: [
//                                                   TextButton(
//                                                     style: TextButton.styleFrom(
//                                                       foregroundColor: AppColors
//                                                           .buttonTextFg,
//                                                     ),
//                                                     onPressed: () =>
//                                                         Navigator.of(
//                                                           context,
//                                                         ).pop(),
//                                                     child: const Text('Close'),
//                                                   ),
//                                                   TextButton(
//                                                     style: TextButton.styleFrom(
//                                                       foregroundColor: AppColors
//                                                           .buttonTextFg,
//                                                     ),
//                                                     onPressed: () {
//                                                       Navigator.push(
//                                                         context,
//                                                         MaterialPageRoute(
//                                                           builder: (context) =>
//                                                               LeadDetails(
//                                                                 widget.token,
//                                                                 widget.editLead,
//                                                                 widget
//                                                                     .deleteLead,
//                                                                 widget
//                                                                     .cloudCall,
//                                                                 viewLeads!
//                                                                     .data
//                                                                     .callLeadId
//                                                                     .toString(),
//                                                                 pageName: widget
//                                                                     .pageName
//                                                                     .toString(),
//                                                                 status: widget
//                                                                     .status,
//                                                                 staff: widget
//                                                                     .staff,
//                                                                 isCalled: widget
//                                                                     .isCalled,
//                                                                 fromDate: widget
//                                                                     .fromDate
//                                                                     ?.toIso8601String(),
//                                                                 toDate: widget
//                                                                     .toDate
//                                                                     ?.toIso8601String(),
//                                                                 category: widget
//                                                                     .category,
//                                                                 leadType: widget
//                                                                     .leadType,
//                                                               ),
//                                                         ),
//                                                       );
//                                                     },
//                                                     child: const Text(
//                                                       'followup',
//                                                     ),
//                                                   ),
//                                                 ],
//                                               );
//                                             },
//                                           );
//                                         } else {
//                                           if (widget.cloudCall == true) {
//                                             chooseCallDialog(context, index);
//                                           } else {
//                                             Common.dialPad(
//                                               response!
//                                                   .data
//                                                   .leadData[index]
//                                                   .contactNumber1,
//                                             );
//                                           }
//                                         }
//                                       }
//                                       return null;
//                                     },
//                                     child: leadListWidget(context, index),
//                                   );
//                                 },
//                               ),
//                             ),
//                           ],
//                         ),
//                 ],
//               ),
//             ),
//           )
//         : noInternetWidget(context);
//   }

//   Scaffold noInternetWidget(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SizedBox(
//         width: MediaQuery.of(context).size.width * 1,
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Container(
//               width: 300,
//               height: 300,
//               decoration: const BoxDecoration(
//                 image: DecorationImage(
//                   image: AssetImage('assets/icons/noNetwork.jpg'),
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             const Text(
//               'No Network Found !',
//               style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 15),
//             InkWell(
//               onTap: () {
//                 getData('desc', true, status);
//               },
//               child: SizedBox(
//                 width: 120,
//                 height: 35,
//                 child: Padding(
//                   padding: const EdgeInsets.all(1.5),
//                   child: Container(
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade400,
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     child: const Center(
//                       child: Text(
//                         'Try Again',
//                         style: TextStyle(
//                           color: Colors.black,
//                           fontSize: 13,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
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

//   Padding leadListWidget(BuildContext context, int index) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
//       child: GestureDetector(
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (context) => LeadDetails(
//                 widget.token,
//                 widget.editLead,
//                 widget.deleteLead,
//                 widget.cloudCall,
//                 response!.data.leadData[index].callMasterId,
//                 pageName: "",
//               ),
//             ),
//           );
//         },
//         child: Container(
//           width: MediaQuery.of(context).size.width * 1,
//           decoration: BoxDecoration(
//             color: response!.data.leadData[index].isSelected == false
//                 ? Colors.grey.shade100
//                 : Colors.blue.shade100,
//             boxShadow: const [
//               BoxShadow(color: Colors.grey, offset: Offset(2.0, 2.0)),
//             ],
//             borderRadius: BorderRadius.circular(10),
//           ),
//           child: Column(
//             children: [
//               Padding(
//                 padding: const EdgeInsets.only(top: 10, right: 10, left: 10),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SingleChildScrollView(
//                       scrollDirection: Axis.horizontal,
//                       child: SizedBox(
//                         width: MediaQuery.of(context).size.width * .88,
//                         child: Stack(
//                           children: [
//                             Row(
//                               children: [
//                                 if (response!.data.leadData[index].priority ==
//                                     '1')
//                                   Container(
//                                     width: 10.0,
//                                     height: 10.0,
//                                     decoration: const BoxDecoration(
//                                       color: Colors.grey,
//                                       shape: BoxShape.circle,
//                                     ),
//                                   ),
//                                 if (response!.data.leadData[index].priority ==
//                                     '2')
//                                   Container(
//                                     width: 10.0,
//                                     height: 10.0,
//                                     decoration: const BoxDecoration(
//                                       color: Colors.green,
//                                       shape: BoxShape.circle,
//                                     ),
//                                   ),
//                                 if (response!.data.leadData[index].priority ==
//                                     '3')
//                                   Container(
//                                     width: 10.0,
//                                     height: 10.0,
//                                     decoration: const BoxDecoration(
//                                       color: Colors.red,
//                                       shape: BoxShape.circle,
//                                     ),
//                                   ),
//                                 if (response!.data.leadData[index].priority ==
//                                     '4')
//                                   Container(
//                                     width: 10.0,
//                                     height: 10.0,
//                                     decoration: const BoxDecoration(
//                                       color: Colors.black,
//                                       shape: BoxShape.circle,
//                                     ),
//                                   ),
//                                 const SizedBox(width: 5),
//                                 SizedBox(
//                                   width:
//                                       MediaQuery.of(context).size.width * .46,
//                                   child: Text(
//                                     response!.data.leadData[index].clientName
//                                         .toString(),
//                                     // response!.data.leadData.length.toString(),
//                                     style: TextStyle(
//                                       fontSize: 16,
//                                       decoration:
//                                           response!
//                                                   .data
//                                                   .leadData[index]
//                                                   .priority ==
//                                               "4"
//                                           ? TextDecoration.lineThrough
//                                           : null,
//                                       decorationThickness: 1.5,
//                                       decorationColor: Colors.red,
//                                       color:
//                                           response!
//                                               .data
//                                               .leadData[index]
//                                               .isCustomer
//                                           ? Colors.green
//                                           : Colors.black,
//                                       fontWeight: FontWeight.bold,
//                                     ),
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                 ),
//                                 Align(
//                                   alignment: Alignment.topRight,
//                                   child: Container(
//                                     decoration: BoxDecoration(
//                                       color: Colors.pink.shade100,
//                                       borderRadius: BorderRadius.circular(5),
//                                     ),
//                                     child: Padding(
//                                       padding: const EdgeInsets.only(
//                                         left: 5,
//                                         right: 5,
//                                         top: 2,
//                                         bottom: 2,
//                                       ),
//                                       child: Text(
//                                         response!
//                                             .data
//                                             .leadData[index]
//                                             .leadCategory
//                                             .toString(),
//                                         style: const TextStyle(
//                                           fontSize: 11,
//                                           color: Colors.red,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                         maxLines: 1,
//                                         overflow: TextOverflow.ellipsis,
//                                         softWrap: false,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.end,
//                               children: [
//                                 Visibility(
//                                   visible:
//                                       response!
//                                               .data
//                                               .leadData[index]
//                                               .categoryCount
//                                               .toString() !=
//                                           "1" &&
//                                       response!
//                                               .data
//                                               .leadData[index]
//                                               .categoryCount
//                                               .toString() !=
//                                           "",
//                                   child: Container(
//                                     height: 20,
//                                     width: 20,
//                                     decoration: const BoxDecoration(
//                                       color: Colors.red,
//                                       shape: BoxShape.circle,
//                                     ),
//                                     child: Center(
//                                       child: Text(
//                                         response!
//                                             .data
//                                             .leadData[index]
//                                             .categoryCount
//                                             .toString(),
//                                         // response!.data.leadData.length.toString(),
//                                         style: const TextStyle(
//                                           fontSize: 12,
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                         maxLines: 1,
//                                         overflow: TextOverflow.ellipsis,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 3),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Column(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             SizedBox(
//                               width: MediaQuery.of(context).size.width * 0.68,
//                               child: Padding(
//                                 padding: const EdgeInsets.only(left: 10),
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       response!
//                                           .data
//                                           .leadData[index]
//                                           .contactNumber1
//                                           .toString(),
//                                       style: const TextStyle(
//                                         fontSize: 13,
//                                         color: Colors.black54,
//                                         fontWeight: FontWeight.w500,
//                                       ),
//                                     ),
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         SizedBox(
//                                           width: 150,
//                                           child: Text(
//                                             'Assigned to : ${response!.data.leadData[index].staffName}',
//                                             style: const TextStyle(
//                                               fontSize: 13,
//                                               color: Colors.black54,
//                                               fontWeight: FontWeight.w500,
//                                             ),
//                                             overflow: TextOverflow.ellipsis,
//                                           ),
//                                         ),
//                                         Container(
//                                           decoration: BoxDecoration(
//                                             color:
//                                                 _colors[response!
//                                                     .data
//                                                     .leadData[index]
//                                                     .callResultId],
//                                             borderRadius: BorderRadius.circular(
//                                               5,
//                                             ),
//                                           ),
//                                           child: Padding(
//                                             padding: const EdgeInsets.only(
//                                               left: 5,
//                                               right: 5,
//                                               top: 2,
//                                               bottom: 2,
//                                             ),
//                                             child: Text(
//                                               response!
//                                                   .data
//                                                   .leadData[index]
//                                                   .callResult
//                                                   .toString(),
//                                               style: const TextStyle(
//                                                 fontSize: 13,
//                                                 color: Colors.white,
//                                                 fontWeight: FontWeight.w500,
//                                               ),
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     const SizedBox(height: 2),
//                                     response!
//                                                 .data
//                                                 .leadData[index]
//                                                 .callResultId ==
//                                             1
//                                         ? Container(
//                                             decoration: BoxDecoration(
//                                               color: const Color(0xFFd5f5f4),
//                                               borderRadius:
//                                                   BorderRadius.circular(5),
//                                             ),
//                                             child: Padding(
//                                               padding: const EdgeInsets.only(
//                                                 left: 5,
//                                                 right: 5,
//                                                 top: 5,
//                                                 bottom: 5,
//                                               ),
//                                               child: Row(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment.start,
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.center,
//                                                 children: [
//                                                   Image.asset(
//                                                     "assets/icons/calendar.png",
//                                                     width: 20,
//                                                   ),
//                                                   const SizedBox(width: 15),
//                                                   Column(
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment.start,
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .start,
//                                                     children: [
//                                                       const Text(
//                                                         'Created Time',
//                                                         style: TextStyle(
//                                                           fontSize: 13,
//                                                           color: Colors.black54,
//                                                           fontWeight:
//                                                               FontWeight.w500,
//                                                         ),
//                                                       ),
//                                                       const SizedBox(height: 3),
//                                                       Text(
//                                                         response!
//                                                             .data
//                                                             .leadData[index]
//                                                             .createdDate
//                                                             .toString(),
//                                                         style: const TextStyle(
//                                                           fontSize: 13,
//                                                           color: Colors.black,
//                                                           fontWeight:
//                                                               FontWeight.w500,
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ],
//                                               ),
//                                             ),
//                                           )
//                                         : Row(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.spaceBetween,
//                                             children: [
//                                               Container(
//                                                 decoration: BoxDecoration(
//                                                   color: const Color(
//                                                     0xFFd5f5f4,
//                                                   ),
//                                                   borderRadius:
//                                                       BorderRadius.circular(5),
//                                                 ),
//                                                 child: Padding(
//                                                   padding:
//                                                       const EdgeInsets.only(
//                                                         left: 5,
//                                                         right: 5,
//                                                         top: 5,
//                                                         bottom: 5,
//                                                       ),
//                                                   child: Row(
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment.start,
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .center,
//                                                     children: [
//                                                       Image.asset(
//                                                         "assets/icons/calendar.png",
//                                                         width: 20,
//                                                       ),
//                                                       const SizedBox(width: 5),
//                                                       Column(
//                                                         children: [
//                                                           const Text(
//                                                             'Called Date',
//                                                             style: TextStyle(
//                                                               fontSize: 13,
//                                                               color: Colors
//                                                                   .black54,
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .w500,
//                                                             ),
//                                                           ),
//                                                           const SizedBox(
//                                                             height: 3,
//                                                           ),
//                                                           Text(
//                                                             response!
//                                                                         .data
//                                                                         .leadData[index]
//                                                                         .isCalled ==
//                                                                     false
//                                                                 ? '--'
//                                                                 : response!
//                                                                       .data
//                                                                       .leadData[index]
//                                                                       .calledDate
//                                                                       .toString(),
//                                                             style:
//                                                                 const TextStyle(
//                                                                   fontSize: 13,
//                                                                   color: Colors
//                                                                       .black,
//                                                                   fontWeight:
//                                                                       FontWeight
//                                                                           .w500,
//                                                                 ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                               Container(
//                                                 decoration: BoxDecoration(
//                                                   color: const Color(
//                                                     0xFFd5f5f4,
//                                                   ),
//                                                   borderRadius:
//                                                       BorderRadius.circular(5),
//                                                 ),
//                                                 child: Padding(
//                                                   padding:
//                                                       const EdgeInsets.only(
//                                                         left: 5,
//                                                         right: 5,
//                                                         top: 5,
//                                                         bottom: 5,
//                                                       ),
//                                                   child: Row(
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment.start,
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .center,
//                                                     children: [
//                                                       Image.asset(
//                                                         "assets/icons/calendar.png",
//                                                         width: 20,
//                                                       ),
//                                                       const SizedBox(width: 5),
//                                                       Column(
//                                                         children: [
//                                                           const Text(
//                                                             'Followup Date',
//                                                             style: TextStyle(
//                                                               fontSize: 13,
//                                                               color: Colors
//                                                                   .black54,
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .w500,
//                                                             ),
//                                                           ),
//                                                           const SizedBox(
//                                                             height: 3,
//                                                           ),
//                                                           Text(
//                                                             response!
//                                                                 .data
//                                                                 .leadData[index]
//                                                                 .scheduledDate
//                                                                 .toString(),
//                                                             style:
//                                                                 const TextStyle(
//                                                                   fontSize: 13,
//                                                                   color: Colors
//                                                                       .black,
//                                                                   fontWeight:
//                                                                       FontWeight
//                                                                           .w500,
//                                                                 ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                         Column(
//                           children: [
//                             Container(
//                               constraints: const BoxConstraints(maxHeight: 60),
//                               child: Container(
//                                 constraints: const BoxConstraints(
//                                   minHeight: 20,
//                                   minWidth: 20,
//                                   maxHeight: 50,
//                                   maxWidth: 50,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: Colors.white,
//                                     width: 0,
//                                   ),
//                                   boxShadow: const [
//                                     BoxShadow(
//                                       color: Colors.grey,
//                                       blurRadius: 5,
//                                       offset: Offset(1, 1),
//                                     ),
//                                   ],
//                                   color: Colors.white,
//                                   shape: BoxShape.circle,
//                                   image: DecorationImage(
//                                     fit: BoxFit.cover,
//                                     image: NetworkImage(
//                                       response!.data.leadData[index].profilePic
//                                           .toString(),
//                                     ),
//                                   ),
//                                   // image: AssetImage(
//                                   //     'assets/images/img.jpeg')),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(height: 10),
//                             InkWell(
//                               onTap: () async {
//                                 if (response!.data.callPermission == false) {
//                                   showDialog(
//                                     context: context,
//                                     builder: (BuildContext ctx) {
//                                       return AlertDialog(
//                                         title: const Text('Alert !!!'),
//                                         content: Text(
//                                           response!.data.warningMessage
//                                               .toString(),
//                                         ),
//                                         actions: [
//                                           TextButton(
//                                             style: TextButton.styleFrom(
//                                               foregroundColor:
//                                                   AppColors.buttonTextFg,
//                                             ),
//                                             onPressed: () {
//                                               Navigator.of(context).pop();
//                                             },
//                                             child: const Text('Close'),
//                                           ),
//                                           TextButton(
//                                             style: TextButton.styleFrom(
//                                               foregroundColor:
//                                                   AppColors.buttonTextFg,
//                                             ),
//                                             onPressed: () {
//                                               Navigator.push(
//                                                 context,
//                                                 MaterialPageRoute(
//                                                   builder: (context) =>
//                                                       LeadDetails(
//                                                         widget.token,
//                                                         widget.editLead,
//                                                         widget.deleteLead,
//                                                         widget.cloudCall,
//                                                         response!
//                                                             .data
//                                                             .leadData[index]
//                                                             .callMasterId,
//                                                         pageName: "",
//                                                       ),
//                                                 ),
//                                               );
//                                             },
//                                             child: const Text('followup'),
//                                           ),
//                                         ],
//                                       );
//                                     },
//                                   );
//                                 } else {
//                                   if (widget.cloudCall == true) {
//                                     chooseCallDialog(context, index);
//                                   } else {
//                                     // String
//                                     // url =
//                                     //     'tel:+${response!.data.leadData[index].contactNumber1}';
//                                     // await launchUrl(
//                                     //     Uri.parse(url));
//                                     Common.dialPad(
//                                       response!
//                                           .data
//                                           .leadData[index]
//                                           .contactNumber1,
//                                     );
//                                   }
//                                 }
//                               },
//                               child: Container(
//                                 width: 65,
//                                 height: 30,
//                                 decoration: BoxDecoration(
//                                   color: Colors.green,
//                                   border: Border.all(
//                                     color: Colors.grey.shade300,
//                                   ),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: const Center(
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.center,
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.center,
//                                     children: [
//                                       Icon(
//                                         Icons.call,
//                                         color: Colors.white,
//                                         size: 15,
//                                       ),
//                                       SizedBox(width: 5),
//                                       Text(
//                                         'Call',
//                                         style: TextStyle(
//                                           fontFamily: "MontserratMedium",
//                                           fontSize: 14,
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.bold,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 8),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Future<dynamic> chooseCallDialog(BuildContext context, int index) {
//     return showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           scrollable: true,
//           title: const Text('Choose Call Type'),
//           content: Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               InkWell(
//                 onTap: () async {
//                   Common.showProgressDialog(context, "Loading..");
//                   CloudCallModel object1 = await HttpService.addCloudCall(
//                     widget.token,
//                     response!.data.leadData[index].callMasterId.toString(),
//                     response!.data.leadData[index].contactNumber1,
//                   );
//                   if (object1.data == true) {
//                     if (context.mounted) {
//                       Common.toastMessaage(object1.message, Colors.green);
//                       Navigator.pop(context);
//                       Navigator.pop(context);
//                     }
//                   } else {
//                     Common.toastMessaage(object1.message, Colors.red);
//                     if (context.mounted) Navigator.pop(context);
//                   }
//                 },
//                 child: SizedBox(
//                   height: 50,
//                   child: Row(
//                     children: [
//                       Container(
//                         height: 30,
//                         width: 30,
//                         decoration: BoxDecoration(
//                           color: Colors.grey.shade300,
//                           borderRadius: BorderRadius.circular(5),
//                         ),
//                         child: const Icon(
//                           Icons.cloud_circle_rounded,
//                           color: Colors.black,
//                         ),
//                       ),
//                       const SizedBox(width: 20),
//                       const Text('Cloud Call', style: TextStyle(fontSize: 18)),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 10),
//               InkWell(
//                 onTap: () async {
//                   Navigator.pop(context);
//                   Common.dialPad(response!.data.leadData[index].contactNumber1);
//                 },
//                 child: SizedBox(
//                   height: 50,
//                   child: Row(
//                     children: [
//                       Container(
//                         height: 30,
//                         width: 30,
//                         decoration: BoxDecoration(
//                           color: Colors.grey.shade300,
//                           borderRadius: BorderRadius.circular(5),
//                         ),
//                         child: const Icon(Icons.call, color: Colors.black),
//                       ),
//                       const SizedBox(width: 20),
//                       const Text('Phone Call', style: TextStyle(fontSize: 18)),
//                     ],
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
// }
// ignore_for_file: must_be_immutable

import 'dart:developer';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:login2/core/common.dart';
import 'package:login2/models/search/search.dart';
import 'package:login2/screens/accounts/clients/clientDetails.dart';
import 'package:login2/screens/leadManagement/leadDetails.dart';
import 'package:login2/service/service.dart';
import 'package:login2/core/theme/app_colors.dart';
import '../../models/lead_management/cloudCallModel.dart';
import '../../models/lead_management/viewLeadsModel.dart';
import '../leadManagement/add_followup.dart';

class Search extends StatefulWidget {
  String token;
  bool editLead;
  bool deleteLead;
  bool cloudCall;
  String? leadType;
  String? pageName;
  dynamic status; // Add this line
  dynamic staff; // Add this line
  bool? isCalled; // Add this line
  DateTime? fromDate; // Add this line
  DateTime? toDate; // Add this line
  dynamic category; // Add this line

  Search({
    super.key,
    required this.cloudCall,
    required this.editLead,
    required this.deleteLead,
    required this.token,
    required this.leadType,
    this.pageName,
    this.status, // Add this line
    this.staff, // Add this line
    this.isCalled, // Add this line
    this.fromDate, // Add this line
    this.toDate, // Add this line
    this.category, // Add this line
  });

  @override
  State<Search> createState() => _SearchState();
}

class _SearchState extends State<Search> {
  TextEditingController searchController = TextEditingController();
  SearchDataModel? response;
  ViewLeadsModel? viewLeads;
  bool result = true;
  bool isLoading = false;
  bool custSwitch = true;
  bool leadSwitch = true;
  String statusWise = '';
  String statusWiseId = '';
  String multiBranch = '';
  String roleId = '';
  String statusCatId = '';
  String type = '';
  DateTime? fromdate;
  DateTime? todate;
  bool isSort = true;
  int page = 1;
  int pageSize = 20;
  String? branch;
  var outputFormat = DateFormat('dd-MM-yyyy');
  dynamic status;
  List checkedResponseItems = [];
  List checkedresponseItemsName = [];
  List checkedCategoryItems = [];
  List checkedCategoryItemsName = [];
  List checkedPriorityItems = [];
  List checkedPriorityItemsName = [];
  List checkedAssignedStaffItems = [];
  List checkedAssignedStaffItemsName = [];
  bool? isCalled = true;
  final List<Color> _colors = [
    Colors.black,
    Colors.teal,
    Colors.amberAccent,
    Colors.redAccent,
    Colors.green.shade800,
    Colors.blueAccent,
    Colors.black,
    Colors.teal,
    Colors.amberAccent,
    Colors.redAccent,
    Colors.green.shade800,
    Colors.blueAccent,
    Colors.black,
    Colors.teal,
    Colors.amberAccent,
    Colors.redAccent,
    Colors.green.shade800,
    Colors.blueAccent,
    Colors.black,
    Colors.teal,
    Colors.amberAccent,
    Colors.redAccent,
    Colors.green.shade800,
    Colors.blueAccent,
    Colors.black,
    Colors.teal,
    Colors.amberAccent,
    Colors.redAccent,
    Colors.green.shade800,
    Colors.blueAccent,
    Colors.black,
    Colors.teal,
    Colors.amberAccent,
    Colors.redAccent,
    Colors.green.shade800,
    Colors.blueAccent,
    Colors.black,
    Colors.teal,
    Colors.amberAccent,
    Colors.redAccent,
    Colors.green.shade800,
    Colors.blueAccent,
    Colors.black,
    Colors.teal,
    Colors.amberAccent,
    Colors.redAccent,
    Colors.green.shade800,
    Colors.blueAccent,
    Colors.black,
    Colors.teal,
    Colors.amberAccent,
    Colors.redAccent,
    Colors.green.shade800,
    Colors.blueAccent,
    Colors.black,
    Colors.teal,
    Colors.amberAccent,
    Colors.redAccent,
    Colors.green.shade800,
    Colors.blueAccent,
    Colors.black,
    Colors.teal,
    Colors.amberAccent,
    Colors.redAccent,
    Colors.green.shade800,
    Colors.blueAccent,
    Colors.black,
    Colors.teal,
    Colors.amberAccent,
    Colors.redAccent,
    Colors.green.shade800,
    Colors.blueAccent,
  ];

  getData(sort, isFirst, status1) async {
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
    statusWise = await Common.getSharedPref("statusWise");
    roleId = await Common.getSharedPref("roleId");
    multiBranch = await Common.getSharedPref("multiBranch");
    if (statusWise == 'yes') {
      statusWiseId = await Common.getSharedPref("statusWisId");
      statusCatId = await Common.getSharedPref("statusCatId");
      type = await Common.getSharedPref("type");
      viewLeads = await HttpService.viewLeadsSts(
        widget.token,
        fromdate,
        todate,
        type,
        statusCatId,
        statusWiseId,
        sort,
        page,
        pageSize,
        isFirst,
        branch,
      );
      if (viewLeads != null) {
        // fromdate = DateTime.parse(viewLeads!.data!.fromdate.toString());
        // todate = DateTime.parse(viewLeads!.data!.todate.toString());
        setState(() {});
      }
    } else {
      try {
        Map<String, dynamic> body = {
          "token": widget.token,
          if (fromdate != null) "fromDate": outputFormat.format(fromdate!),
          if (todate != null) "toDate": outputFormat.format(todate!),
          if (fromdate == null) "fromDate": "",
          if (todate == null) "toDate": "",
          "callResultId": status1 ?? "",
          //status1 == "-1" ? "" : status1,
          "leadCategoryId": checkedCategoryItems,
          "callResponseId": checkedResponseItems,
          "staffId": checkedAssignedStaffItems,
          "isCalled": isCalled,
          "priority": checkedPriorityItems,
          "sort": sort,
          "page": page,
          "pageSize": pageSize,
          "isFirst": isFirst,
          "leadType": widget.leadType ?? "",
          // "call_status": widget.callStatus ?? "",
          "branchId": branch ?? "",
        };
        log(body.toString());
        viewLeads = await HttpService.viewLeads(body);
      } catch (e) {
        log(e.toString());
      }
    }
    // getList();
  }

  getList() async {
    setState(() {
      isLoading = true;
    });
    response = await HttpService.getSearchData(searchController.text);
    if (response != null && response!.status == true) {
      setState(() {
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
    }
  }

  Color _priorityColor(dynamic priority) {
    switch (priority.toString()) {
      case '1':
        return Colors.grey;
      case '2':
        return AppColors.success;
      case '3':
        return AppColors.error;
      case '4':
        return AppColors.onSurface;
      default:
        return AppColors.secondaryColor;
    }
  }

  Widget _sectionHeader({
    required String title,
    required int count,
    required bool expanded,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.primaryContainer.withValues(alpha: 0.65),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: AppColors.outlineVariant.withValues(alpha: 0.8),
            ),
          ),
          child: Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryDark,
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  count.toString(),
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
              const Spacer(),
              Icon(
                expanded
                    ? Icons.keyboard_arrow_up_rounded
                    : Icons.keyboard_arrow_down_rounded,
                size: 20,
                color: AppColors.primaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget noResultWidget(BuildContext context, String message) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 64),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.outlineVariant.withValues(alpha: 0.8),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: const BoxDecoration(
                color: AppColors.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.search_rounded,
                size: 22,
                color: AppColors.primaryColor,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    getData('desc', false, status);
    super.initState();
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
                            'Search',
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
              padding: const EdgeInsets.only(bottom: 20),
              child: Column(
                children: [
                  // SEARCH BAR CARD
                  Container(
                    color: Colors.white,
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            autofocus: true,
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w500,
                              color: AppColors.onSurface,
                            ),
                            controller: searchController,
                            onFieldSubmitted: (_) {
                              FocusScope.of(context).unfocus();
                              getList();
                            },
                            decoration: InputDecoration(
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 11,
                              ),
                              hintStyle: const TextStyle(
                                fontSize: 13.5,
                                color: AppColors.onSurfaceVariant,
                              ),
                              hintText: 'Search leads or customers...',
                              filled: true,
                              fillColor: AppColors.screenBg,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(11),
                                borderSide: const BorderSide(
                                  color: AppColors.outlineVariant,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(11),
                                borderSide: const BorderSide(
                                  color: AppColors.primaryColor,
                                  width: 1.4,
                                ),
                              ),
                              prefixIcon: const Icon(
                                Icons.search,
                                size: 20,
                                color: AppColors.secondaryColor,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          height: 42,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.buttonPrimaryBg,
                              foregroundColor: AppColors.buttonPrimaryFg,
                              elevation: 0,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(11),
                              ),
                            ),
                            onPressed: () {
                              FocusScope.of(context).unfocus();
                              setState(() {
                                getList();
                              });
                            },
                            child: const Text(
                              "Search",
                              style: TextStyle(
                                fontSize: 13.5,
                                color: AppColors.buttonPrimaryFg,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(
                    height: 1,
                    color: AppColors.outlineVariant,
                  ),
                  const SizedBox(height: 6),

                  isLoading == true
                      ? const LinearProgressIndicator(
                          color: AppColors.primaryColor,
                          backgroundColor: AppColors.primaryContainer,
                        )
                      : response == null || searchController.text == ""
                          ? noResultWidget(context, "Type to search...")
                          : response!.data.customers.isEmpty &&
                                  response!.data.leadData.isEmpty
                              ? noResultWidget(context, "No Result Found")
                              : Column(
                                  children: [
                                    if (response!.data.customers.isNotEmpty)
                                      _sectionHeader(
                                        title: "Customers",
                                        count: response!.data.customers.length,
                                        expanded: custSwitch,
                                        onTap: () {
                                          setState(() {
                                            custSwitch = !custSwitch;
                                          });
                                        },
                                      ),
                                    Visibility(
                                      visible: custSwitch,
                                      child: ListView.builder(
                                        itemCount:
                                            response!.data.customers.length,
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemBuilder: (context, index) {
                                          final customer =
                                              response!.data.customers[index];
                                          return Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              12,
                                              0,
                                              12,
                                              8,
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
                                              child: ListTile(
                                                contentPadding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 12,
                                                  vertical: 4,
                                                ),
                                                onTap: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          ClientDetails(
                                                        widget.token,
                                                        customer.id,
                                                      ),
                                                    ),
                                                  );
                                                },
                                                leading: Container(
                                                  width: 38,
                                                  height: 38,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                    color: AppColors
                                                        .primaryContainer,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                  child: Text(
                                                    customer.name
                                                            .toString()
                                                            .trim()
                                                            .isNotEmpty
                                                        ? customer.name
                                                            .toString()
                                                            .trim()[0]
                                                            .toUpperCase()
                                                        : 'C',
                                                    style: const TextStyle(
                                                      color:
                                                          AppColors.primaryColor,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      fontSize: 15,
                                                    ),
                                                  ),
                                                ),
                                                title: Text(
                                                  customer.name,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 14.5,
                                                    fontWeight: FontWeight.w700,
                                                    color: AppColors.onSurface,
                                                  ),
                                                ),
                                                subtitle: Text(
                                                  customer.contactNo,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 12.5,
                                                    fontWeight: FontWeight.w500,
                                                    color: AppColors
                                                        .onSurfaceVariant,
                                                  ),
                                                ),
                                                trailing: const Icon(
                                                  Icons.chevron_right_rounded,
                                                  color: AppColors
                                                      .onSurfaceVariant,
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                    if (response!.data.leadData.isNotEmpty)
                                      _sectionHeader(
                                        title: "Leads",
                                        count: response!.data.leadData.length,
                                        expanded: leadSwitch,
                                        onTap: () {
                                          setState(() {
                                            leadSwitch = !leadSwitch;
                                          });
                                        },
                                      ),
                                    Visibility(
                                      visible: leadSwitch,
                                      child: ListView.builder(
                                        itemCount:
                                            response!.data.leadData.length,
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemBuilder: (context, index) {
                                          final lead =
                                              response!.data.leadData[index];
                                          return Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                              12,
                                              0,
                                              12,
                                              8,
                                            ),
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                              child: Dismissible(
                                                key: Key(
                                                  lead.callMasterId.toString(),
                                                ),
                                                background: Container(
                                                  color: AppColors.success,
                                                  child: const Align(
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      children: <Widget>[
                                                        SizedBox(width: 18),
                                                        Icon(
                                                          Icons.call,
                                                          color: Colors.white,
                                                          size: 18,
                                                        ),
                                                        Text(
                                                          " Call",
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight.w700,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                secondaryBackground: Container(
                                                  color: AppColors.info,
                                                  child: const Align(
                                                    alignment:
                                                        Alignment.centerRight,
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .end,
                                                      children: <Widget>[
                                                        Icon(
                                                          Icons.add,
                                                          color: Colors.white,
                                                          size: 18,
                                                        ),
                                                        Text(
                                                          " Add Followup",
                                                          style: TextStyle(
                                                            color: Colors.white,
                                                            fontWeight:
                                                                FontWeight.w700,
                                                          ),
                                                        ),
                                                        SizedBox(width: 18),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                confirmDismiss: (direction) async {
                                                  if (direction ==
                                                      DismissDirection
                                                          .endToStart) {
                                                    if (lead.callResult !=
                                                        "Confirmed") {
                                                      Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                          builder: (context) =>
                                                              AddFollowup(
                                                            widget.token,
                                                            widget.editLead,
                                                            widget.deleteLead,
                                                            widget.cloudCall,
                                                            lead.callMasterId,
                                                            pageName:
                                                                widget.pageName,
                                                            status:
                                                                widget.status,
                                                            staff: widget.staff,
                                                            isCalled:
                                                                widget.isCalled,
                                                            fromDate: widget
                                                                .fromDate
                                                                ?.toIso8601String(),
                                                            toDate: widget
                                                                .toDate
                                                                ?.toIso8601String(),
                                                            category:
                                                                widget.category,
                                                            leadType:
                                                                lead.leadCategory,
                                                            leadTypeId: lead
                                                                .leadCategoryId,
                                                            leadSubType: lead
                                                                .leadSubCategory,
                                                            leadSubTypeId: lead
                                                                .leadSubCategoryId,
                                                            priorityId:
                                                                lead.priority,
                                                            priority:
                                                                lead.priorityName,
                                                            cost: lead.cost,
                                                            address:
                                                                lead.address,
                                                            leadType1:
                                                                widget.leadType,
                                                          ),
                                                        ),
                                                      );
                                                    } else {
                                                      Common.toastMessaage(
                                                        "You can't follow up on confirmed leads",
                                                        Colors.red,
                                                      );
                                                    }
                                                  } else {
                                                    if (viewLeads
                                                            ?.data.callPermission ==
                                                        false) {
                                                      showDialog(
                                                        context: context,
                                                        builder:
                                                            (BuildContext ctx) {
                                                          return AlertDialog(
                                                            shape:
                                                                RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                16,
                                                              ),
                                                            ),
                                                            title: const Text(
                                                              'Alert !!!',
                                                            ),
                                                            content: Text(
                                                              viewLeads!.data
                                                                  .warningMessage
                                                                  .toString(),
                                                            ),
                                                            actions: [
                                                              TextButton(
                                                                style: TextButton
                                                                    .styleFrom(
                                                                  foregroundColor:
                                                                      AppColors
                                                                          .buttonTextFg,
                                                                ),
                                                                onPressed: () =>
                                                                    Navigator
                                                                        .of(
                                                                          context,
                                                                        )
                                                                        .pop(),
                                                                child: const Text(
                                                                    'Close'),
                                                              ),
                                                              TextButton(
                                                                style: TextButton
                                                                    .styleFrom(
                                                                  foregroundColor:
                                                                      AppColors
                                                                          .buttonTextFg,
                                                                ),
                                                                onPressed: () {
                                                                  Navigator
                                                                      .push(
                                                                    context,
                                                                    MaterialPageRoute(
                                                                      builder:
                                                                          (context) =>
                                                                              LeadDetails(
                                                                        widget
                                                                            .token,
                                                                        widget
                                                                            .editLead,
                                                                        widget
                                                                            .deleteLead,
                                                                        widget
                                                                            .cloudCall,
                                                                        viewLeads!
                                                                            .data
                                                                            .callLeadId
                                                                            .toString(),
                                                                        pageName: widget
                                                                            .pageName
                                                                            .toString(),
                                                                        status:
                                                                            widget.status,
                                                                        staff:
                                                                            widget.staff,
                                                                        isCalled:
                                                                            widget.isCalled,
                                                                        fromDate: widget.fromDate?.toIso8601String(),
                                                                        toDate: widget.toDate?.toIso8601String(),
                                                                        category:
                                                                            widget.category,
                                                                        leadType:
                                                                            widget.leadType,
                                                                      ),
                                                                    ),
                                                                  );
                                                                },
                                                                child: const Text(
                                                                    'followup'),
                                                              ),
                                                            ],
                                                          );
                                                        },
                                                      );
                                                    } else {
                                                      if (widget.cloudCall ==
                                                          true) {
                                                        chooseCallDialog(
                                                          context,
                                                          index,
                                                        );
                                                      } else {
                                                        Common.dialPad(
                                                          lead.contactNumber1,
                                                        );
                                                      }
                                                    }
                                                  }
                                                  return null;
                                                },
                                                child: leadListWidget(
                                                  context,
                                                  index,
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                ],
              ),
            ),
          )
        : noInternetWidget(context);
  }

  Scaffold noInternetWidget(BuildContext context) {
    return Scaffold(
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
                      getData('desc', true, status);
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

  Widget leadListWidget(BuildContext context, int index) {
    final item = response!.data.leadData[index];
    final bool selected = item.isSelected == true;
    final bool showCount = item.categoryCount.toString() != "1" &&
        item.categoryCount.toString() != "";

    final int? statusIdx = int.tryParse(item.callResultId.toString());
    final Color resultColor =
        (statusIdx != null && statusIdx >= 0 && statusIdx < _colors.length)
            ? _colors[statusIdx]
            : AppColors.warning;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LeadDetails(
              widget.token,
              widget.editLead,
              widget.deleteLead,
              widget.cloudCall,
              item.callMasterId,
              pageName: "",
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryContainer : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? AppColors.primaryColor : AppColors.outlineVariant,
            width: selected ? 1.5 : 1,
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
            // 1. HEADER: Avatar + Priority/Name/Phone + Call CTA
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primaryContainer,
                    border: Border.all(color: AppColors.outline, width: 1),
                  ),
                  child: ClipOval(
                    child: Image.network(
                      item.profilePic.toString(),
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.person,
                        color: AppColors.secondaryColor,
                        size: 22,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: _priorityColor(item.priority),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              item.clientName.toString(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: item.isCustomer
                                    ? AppColors.success
                                    : AppColors.onSurface,
                                decoration: item.priority.toString() == "4"
                                    ? TextDecoration.lineThrough
                                    : null,
                                decorationColor: AppColors.error,
                                decorationThickness: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          const Icon(
                            Icons.phone_outlined,
                            size: 13,
                            color: AppColors.onSurfaceVariant,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              item.contactNumber1.toString(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w500,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Material(
                  color: AppColors.buttonPrimaryBg,
                  borderRadius: BorderRadius.circular(9),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(9),
                    onTap: () async {
                      if (response!.data.callPermission == false) {
                        showDialog(
                          context: context,
                          builder: (BuildContext ctx) {
                            return AlertDialog(
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                              title: const Text('Alert !!!'),
                              content: Text(
                                response!.data.warningMessage.toString(),
                              ),
                              actions: [
                                TextButton(
                                  style: TextButton.styleFrom(
                                    foregroundColor: AppColors.buttonTextFg,
                                  ),
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                  },
                                  child: const Text('Close'),
                                ),
                                TextButton(
                                  style: TextButton.styleFrom(
                                    foregroundColor: AppColors.buttonTextFg,
                                  ),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => LeadDetails(
                                          widget.token,
                                          widget.editLead,
                                          widget.deleteLead,
                                          widget.cloudCall,
                                          item.callMasterId,
                                          pageName: "",
                                        ),
                                      ),
                                    );
                                  },
                                  child: const Text('followup'),
                                ),
                              ],
                            );
                          },
                        );
                      } else {
                        if (widget.cloudCall == true) {
                          chooseCallDialog(context, index);
                        } else {
                          Common.dialPad(item.contactNumber1);
                        }
                      }
                    },
                    child: const Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.call,
                            size: 14,
                            color: AppColors.buttonPrimaryFg,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Call',
                            style: TextStyle(
                              fontFamily: "MontserratMedium",
                              fontSize: 12.5,
                              fontWeight: FontWeight.bold,
                              color: AppColors.buttonPrimaryFg,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // 2. CATEGORY + COUNT + STATUS PILL
            Row(
              children: [
                Flexible(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                    decoration: BoxDecoration(
                      color: AppColors.primaryContainer,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.label_outline,
                          size: 12.5,
                          color: AppColors.primaryColor,
                        ),
                        const SizedBox(width: 4),
                        Flexible(
                          child: Text(
                            item.leadCategory.toString(),
                            maxLines: 1,
                            softWrap: false,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ),
                        if (showCount) ...[
                          const SizedBox(width: 5),
                          Container(
                            constraints: const BoxConstraints(minWidth: 16),
                            height: 16,
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                              color: AppColors.primaryColor,
                              borderRadius:
                                  BorderRadius.all(Radius.circular(8)),
                            ),
                            child: Text(
                              item.categoryCount.toString(),
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                  decoration: BoxDecoration(
                    color: resultColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    item.callResult.toString(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            // 3. ASSIGNED STAFF ROW
            Row(
              children: [
                const Icon(
                  Icons.person_outline,
                  size: 15,
                  color: AppColors.secondaryColor,
                ),
                const SizedBox(width: 5),
                const Text(
                  'Assigned to : ',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: AppColors.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Expanded(
                  child: Text(
                    item.staffName.toString(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: AppColors.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),
            const Divider(
              height: 1,
              thickness: 1,
              color: AppColors.outlineVariant,
            ),
            const SizedBox(height: 7),

            // 4. COMPACT DATES ROW
            if (item.callResultId.toString() == '1')
              _compactDateChip('Created Time', item.createdDate.toString())
            else
              Row(
                children: [
                  Expanded(
                    child: _compactDateChip(
                      'Called Date',
                      item.isCalled == false
                          ? '--'
                          : item.calledDate.toString(),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: _compactDateChip(
                      'Followup Date',
                      item.scheduledDate.toString(),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _compactDateChip(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.screenBg,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.calendar_today_outlined,
            size: 12.5,
            color: AppColors.primaryColor,
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '$label: ',
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                  TextSpan(
                    text: value,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: AppColors.onSurface,
                    ),
                  ),
                ],
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Future<dynamic> chooseCallDialog(BuildContext context, int index) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          scrollable: true,
          title: const Text(
            'Choose Call Type',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          content: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () async {
                  Common.showProgressDialog(context, "Loading..");
                  CloudCallModel object1 = await HttpService.addCloudCall(
                    widget.token,
                    response!.data.leadData[index].callMasterId.toString(),
                    response!.data.leadData[index].contactNumber1,
                  );
                  if (object1.data == true) {
                    if (context.mounted) {
                      Common.toastMessaage(object1.message, Colors.green);
                      Navigator.pop(context);
                      Navigator.pop(context);
                    }
                  } else {
                    Common.toastMessaage(object1.message, Colors.red);
                    if (context.mounted) Navigator.pop(context);
                  }
                },
                child: SizedBox(
                  height: 50,
                  child: Row(
                    children: [
                      Container(
                        height: 34,
                        width: 34,
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: const Icon(
                          Icons.cloud_circle_rounded,
                          color: AppColors.primaryColor,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Text(
                        'Cloud Call',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () async {
                  Navigator.pop(context);
                  Common.dialPad(response!.data.leadData[index].contactNumber1);
                },
                child: SizedBox(
                  height: 50,
                  child: Row(
                    children: [
                      Container(
                        height: 34,
                        width: 34,
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: const Icon(
                          Icons.call,
                          color: AppColors.primaryColor,
                          size: 19,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Text(
                        'Phone Call',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}