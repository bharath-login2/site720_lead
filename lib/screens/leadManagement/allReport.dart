// // ignore_for_file: must_be_immutable

// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:date_time_picker/date_time_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:login2/models/lead_management/leadSubTypeModel.dart';
// import 'package:login2/screens/leadManagement/add_followup.dart';
// import 'package:lottie/lottie.dart';
// import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
// import 'package:shimmer/shimmer.dart';
// import 'package:login2/core/theme/app_colors.dart';
// import '../../core/common.dart';
// import '../../models/commonConfigureModel.dart';
// import '../../models/lead_management/addLeadCommonDataModel.dart';
// import '../../models/lead_management/cloudCallModel.dart';
// import '../../models/lead_management/viewLeadsModel.dart';
// import '../../service/service.dart';
// import 'dashboard.dart';
// import 'leadDetails.dart';

// class AllReport extends StatefulWidget {
//   String? token;
//   bool editLead;
//   bool deleteLead;
//   bool cloudCall;
//   String? pageName;
//   int? page;
//   int? pageSize;
//   List? checkedCategoryItems;
//   List? checkedCategoryItemsName;
//   List? checkedCallResultItems;
//   List? checkedCallResultItemsName;
//   List? checkedPriorityItems;
//   List? checkedPriorityItemsName;
//   List? checkedAssignedStaffItems;
//   List? checkedAssignedStaffItemsName;
//   List? checkedCreatedStaffItems;
//   List? checkedCreatedStaffItemsName;
//   AllReport(
//     this.token,
//     this.editLead,
//     this.deleteLead,
//     this.cloudCall, {
//     this.pageName,
//     this.page,
//     this.pageSize,
//     this.checkedCategoryItems,
//     this.checkedCategoryItemsName,
//     this.checkedCallResultItems,
//     this.checkedCallResultItemsName,
//     this.checkedPriorityItems,
//     this.checkedPriorityItemsName,
//     this.checkedAssignedStaffItems,
//     this.checkedAssignedStaffItemsName,
//     this.checkedCreatedStaffItems,
//     this.checkedCreatedStaffItemsName,
//     super.key,
//   });

//   @override
//   State<AllReport> createState() => _AllReportState();
// }

// class _AllReportState extends State<AllReport> {
//   ViewLeadsModel? viewLeads;
//   AddLeadCommonDataModel? commonDetails;
//   LeadSubTypeModel? leadSubTypeList;
//   Map<String, String?> selectedSubCategories = {};
//   bool? result = true;
//   bool? result1 = true;
//   String fromdate = DateTime.now().toString();
//   String todate = DateTime.now().toString();
//   var outputFormat = DateFormat('dd-MM-yyyy');
//   bool? isCalled = true;
//   List selectedIUsers = [];
//   List selectedUserNumbers = [];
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
//   ];
//   CommonConfigureModel? configure;
//   bool isSort = true;
//   final ItemScrollController itemScrollController = ItemScrollController();
//   final ItemPositionsListener itemPositionsListener =
//       ItemPositionsListener.create();
//   List<dynamic> items = [];
//   int page = 1;
//   int pageSize = 20;
//   bool isLoading = false;
//   List checkedCategoryItems = [];
//   List checkedCategoryItemsName = [];
//   List checkedCallResultItems = [];
//   List checkedCallResultItemsName = [];
//   List checkedPriorityItems = [];
//   List checkedPriorityItemsName = [];
//   List checkedAssignedStaffItems = [];
//   List checkedAssignedStaffItemsName = [];
//   List checkedCreatedStaffItems = [];
//   List checkedCreatedStaffItemsName = [];
//   List checkedLeadSource = [];
//   List checkedLeadSourceName = [];
//   String? branch;
//   String roleId = '';
//   String multiBranch = '';
//   @override
//   void initState() {
//     // TODO: implement initState
//     super.initState();
//     getData();
//     itemPositionsListener.itemPositions.addListener(() {
//       if (itemPositionsListener.itemPositions.value.last.index ==
//           items.length - 1) {
//         if (items.length < viewLeads!.data.totalLeads) {
//           getData();
//         }
//       }
//     });
//   }

//   void getData() async {
//     //print('scrollIndex1:${widget.scrollToIndex}');

//     if (!isLoading) {
//       setState(() {
//         isLoading = true;
//       });
//       // selectedIUsers.clear();
//       // selectedUserNumbers.clear();
//       final connectivityResult = await (Connectivity().checkConnectivity());
//       if (connectivityResult == ConnectivityResult.mobile ||
//           connectivityResult == ConnectivityResult.wifi) {
//         setState(() {
//           result = true;
//         });
//       } else {
//         setState(() {
//           result = false;
//         });
//       }

//       roleId = await Common.getSharedPref("roleId");
//       multiBranch = await Common.getSharedPref("multiBranch");
//       Map<String, dynamic> body = {
//         "token": widget.token,
//         "fromDate": fromdate != ""
//             ? outputFormat.format(DateTime.parse(fromdate))
//             : "",
//         "toDate": todate != ""
//             ? outputFormat.format(DateTime.parse(todate))
//             : "",
//         "page": page,
//         "pageSize": pageSize,
//         "callResultId": checkedCallResultItems,
//         "leadCategoryId": checkedCategoryItems,
//         "priority": checkedPriorityItems,
//         "staffId": checkedAssignedStaffItems,
//         "createdBy": checkedCreatedStaffItems,
//         "branchId": branch,
//         "lead_source_id": checkedLeadSource,
//       };
//       //print(body);
//       viewLeads = await HttpService.allViewLeads(body);
//       if (viewLeads != null) {
//         setState(() {});
//       }

//       commonDetails = await HttpService.addLeadCommonData(widget.token);
//       if (commonDetails != null) {
//         setState(() {});
//       }
//       configure = await HttpService.configure(widget.token);
//       setState(() {
//         items.addAll(viewLeads!.data.details as Iterable);
//         page++;
//         isLoading = false;
//       });
//     } else {
//       // Handle error
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.screenBg,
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
//                       'All Report',
//                       style: TextStyle(color: Colors.white, fontSize: 18),
//                     ),
//                   ],
//                 ),
//                 InkWell(
//                   onTap: () {
//                     fromdate = "";
//                     todate = "";
//                     filtrationSheet(context);
//                   },
//                   child: Container(
//                     width: 30,
//                     height: 30,
//                     decoration: BoxDecoration(
//                       border: Border.all(color: Colors.grey),
//                       color: const Color(0xFFd5f5f4),
//                       borderRadius: BorderRadius.circular(5),
//                     ),
//                     child: Center(
//                       child: Image.asset("assets/icons/filter.png", width: 20),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//       body: viewLeads != null && configure != null
//           ? Column(
//               children: [
//                 if (fromdate != "" && todate != "")
//                   Padding(
//                     padding: const EdgeInsets.only(
//                       left: 50,
//                       right: 50,
//                       top: 15,
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         const Text(
//                           'Date from ',
//                           style: TextStyle(fontSize: 14),
//                         ),
//                         Text(
//                           outputFormat.format(DateTime.parse(fromdate)),
//                           style: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         const Text(' to ', style: TextStyle(fontSize: 14)),
//                         Text(
//                           outputFormat.format(DateTime.parse(todate)),
//                           style: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 Text(
//                   'Total Leads : ${viewLeads!.data.totalLeads}',
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 const SizedBox(height: 10),
//                 viewLeads!.data.details.isNotEmpty
//                     ? Expanded(
//                         child: ScrollablePositionedList.builder(
//                           //reverse: true,
//                           initialScrollIndex: 0,
//                           //you can pass the desired index here//
//                           itemCount: items.length + (isLoading ? 1 : 0),
//                           itemBuilder: (context, index) {
//                             if (index == items.length) {
//                               // When reaching the end of the list, show a loader
//                               return _buildLoaderListItem();
//                             }
//                             return Dismissible(
//                               key: const Key('0'),
//                               background: Container(
//                                 color: Colors.green,
//                                 child: const Align(
//                                   alignment: Alignment.centerLeft,
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.start,
//                                     children: <Widget>[
//                                       SizedBox(width: 20),
//                                       Icon(Icons.call, color: Colors.white),
//                                       Text(
//                                         " Call",
//                                         style: TextStyle(
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.w700,
//                                         ),
//                                         textAlign: TextAlign.left,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                               secondaryBackground: Container(
//                                 color: Colors.blue,
//                                 child: const Align(
//                                   alignment: Alignment.centerRight,
//                                   child: Row(
//                                     mainAxisAlignment: MainAxisAlignment.end,
//                                     children: <Widget>[
//                                       Icon(Icons.add, color: Colors.white),
//                                       Text(
//                                         "Add Followup",
//                                         style: TextStyle(
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.w700,
//                                         ),
//                                         textAlign: TextAlign.right,
//                                       ),
//                                       SizedBox(width: 20),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                               confirmDismiss: (direction) async {
//                                 if (direction == DismissDirection.endToStart) {
//                                   if (items[index].callResult != "Confirmed") {
//                                     Navigator.push(
//                                       context,
//                                       MaterialPageRoute(
//                                         builder: (context) => AddFollowup(
//                                           widget.token,
//                                           widget.editLead,
//                                           widget.deleteLead,
//                                           widget.cloudCall,
//                                           items[index].callMasterId,
//                                           pageName: widget.pageName,
//                                           leadType: items[index].leadCategory,
//                                           leadTypeId:
//                                               items[index].leadCategoryId,
//                                           leadSubType:
//                                               items[index].leadSubCategory,
//                                           leadSubTypeId:
//                                               items[index].leadSubCategoryId,
//                                           priorityId: items[index].priority,
//                                           priority: items[index].priorityName,
//                                           cost: items[index].cost,
//                                           address: items[index].address,
//                                         ),
//                                       ),
//                                     ).then((value) {
//                                       items.clear();
//                                       page = 1;
//                                       getData();
//                                     });
//                                   } else {
//                                     Common.toastMessaage(
//                                       "You can't follow up on confirmed leads",
//                                       Colors.red,
//                                     );
//                                   }
//                                 } else {
//                                   if (widget.cloudCall == false) {
//                                     showDialog(
//                                       context: context,
//                                       builder: (BuildContext ctx) {
//                                         return AlertDialog(
//                                           title: const Text('Alert !!!'),
//                                           content: const Text(""),
//                                           actions: [
//                                             TextButton(
//                                               onPressed: () {
//                                                 Navigator.of(context).pop();
//                                               },
//                                               child: const Text('Close'),
//                                             ),
//                                             TextButton(
//                                               onPressed: () {
//                                                 Navigator.push(
//                                                   context,
//                                                   MaterialPageRoute(
//                                                     builder: (context) =>
//                                                         LeadDetails(
//                                                           widget.token!,
//                                                           widget.editLead,
//                                                           widget.deleteLead,
//                                                           widget.cloudCall,
//                                                           viewLeads!
//                                                               .data
//                                                               .details[index]
//                                                               .callMasterId
//                                                               .toString(),
//                                                           pageName: widget
//                                                               .pageName
//                                                               .toString(),
//                                                           page: page,
//                                                           pageSize:
//                                                               page * pageSize,
//                                                           fromDate: fromdate
//                                                               .toString(),
//                                                           toDate: todate
//                                                               .toString(),
//                                                         ),
//                                                   ),
//                                                 ).then((r) {
//                                                   items.clear();
//                                                   page = 1;
//                                                   getData();
//                                                 });
//                                               },
//                                               child: const Text('followup'),
//                                             ),
//                                           ],
//                                         );
//                                       },
//                                     );
//                                   } else {
//                                     if (widget.cloudCall == true) {
//                                       chooseCallDialog(context, index);
//                                     } else {
//                                       Common.dialPad(
//                                         items[index].contactNumber1,
//                                       );
//                                     }
//                                   }
//                                 }
//                                 return null;
//                               },
//                               child: InkWell(
//                                 onTap: () {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (context) => LeadDetails(
//                                         widget.token!,
//                                         widget.editLead,
//                                         widget.deleteLead,
//                                         widget.cloudCall,
//                                         items[index].callMasterId.toString(),
//                                         pageName: widget.pageName.toString(),
//                                         page: page,
//                                         pageSize: page * pageSize,
//                                         fromDate: fromdate.toString(),
//                                         toDate: todate.toString(),
//                                       ),
//                                     ),
//                                   ).then((r) {
//                                     items.clear();
//                                     page = 1;
//                                     getData();
//                                   });
//                                 },
//                                 child: Padding(
//                                   padding: const EdgeInsets.only(
//                                     left: 10,
//                                     right: 10,
//                                     bottom: 10,
//                                   ),
//                                   child: Container(
//                                     width:
//                                         MediaQuery.of(context).size.width * 1,
//                                     decoration: BoxDecoration(
//                                       color: items[index].isSelected == false
//                                           ? Colors.white
//                                           : Colors.blue.shade100,
//                                       boxShadow: const [
//                                         BoxShadow(
//                                           color: Colors.grey,
//                                           offset: Offset(2.0, 2.0),
//                                         ),
//                                       ],
//                                       borderRadius: BorderRadius.circular(10),
//                                     ),
//                                     child: Column(
//                                       children: [
//                                         Padding(
//                                           padding: const EdgeInsets.only(
//                                             top: 10,
//                                             right: 10,
//                                             left: 10,
//                                           ),
//                                           child: Column(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.start,
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             children: [
//                                               SingleChildScrollView(
//                                                 scrollDirection:
//                                                     Axis.horizontal,
//                                                 child: SizedBox(
//                                                   width:
//                                                       MediaQuery.of(
//                                                         context,
//                                                       ).size.width *
//                                                       .88,
//                                                   child: Stack(
//                                                     children: [
//                                                       Row(
//                                                         children: [
//                                                           if (items[index]
//                                                                   .priority ==
//                                                               '1')
//                                                             Container(
//                                                               width: 10.0,
//                                                               height: 10.0,
//                                                               decoration:
//                                                                   const BoxDecoration(
//                                                                     color: Colors
//                                                                         .grey,
//                                                                     shape: BoxShape
//                                                                         .circle,
//                                                                   ),
//                                                             ),
//                                                           if (items[index]
//                                                                   .priority ==
//                                                               '2')
//                                                             Container(
//                                                               width: 10.0,
//                                                               height: 10.0,
//                                                               decoration:
//                                                                   const BoxDecoration(
//                                                                     color: Colors
//                                                                         .green,
//                                                                     shape: BoxShape
//                                                                         .circle,
//                                                                   ),
//                                                             ),
//                                                           if (items[index]
//                                                                   .priority ==
//                                                               '3')
//                                                             Container(
//                                                               width: 10.0,
//                                                               height: 10.0,
//                                                               decoration:
//                                                                   const BoxDecoration(
//                                                                     color: Colors
//                                                                         .red,
//                                                                     shape: BoxShape
//                                                                         .circle,
//                                                                   ),
//                                                             ),
//                                                           if (items[index]
//                                                                   .priority ==
//                                                               '4')
//                                                             Container(
//                                                               width: 10.0,
//                                                               height: 10.0,
//                                                               decoration:
//                                                                   const BoxDecoration(
//                                                                     color: Colors
//                                                                         .black,
//                                                                     shape: BoxShape
//                                                                         .circle,
//                                                                   ),
//                                                             ),
//                                                           const SizedBox(
//                                                             width: 5,
//                                                           ),
//                                                           SizedBox(
//                                                             width:
//                                                                 MediaQuery.of(
//                                                                   context,
//                                                                 ).size.width *
//                                                                 .46,
//                                                             child: Text(
//                                                               items[index]
//                                                                   .clientName
//                                                                   .toString(),
//                                                               // items.length.toString(),
//                                                               style: TextStyle(
//                                                                 fontSize: 16,
//                                                                 decoration:
//                                                                     items[index]
//                                                                             .priority ==
//                                                                         "4"
//                                                                     ? TextDecoration
//                                                                           .lineThrough
//                                                                     : null,
//                                                                 decorationThickness:
//                                                                     1.5,
//                                                                 decorationColor:
//                                                                     Colors.red,
//                                                                 color:
//                                                                     items[index]
//                                                                         .isCustomer
//                                                                     ? Colors
//                                                                           .green
//                                                                     : Colors
//                                                                           .black,
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .bold,
//                                                               ),
//                                                               maxLines: 1,
//                                                               overflow:
//                                                                   TextOverflow
//                                                                       .ellipsis,
//                                                             ),
//                                                           ),
//                                                           Align(
//                                                             alignment: Alignment
//                                                                 .topRight,
//                                                             child: Container(
//                                                               decoration: BoxDecoration(
//                                                                 color: Colors
//                                                                     .pink
//                                                                     .shade100,
//                                                                 borderRadius:
//                                                                     BorderRadius.circular(
//                                                                       5,
//                                                                     ),
//                                                               ),
//                                                               child: Padding(
//                                                                 padding:
//                                                                     const EdgeInsets.only(
//                                                                       left: 5,
//                                                                       right: 5,
//                                                                       top: 2,
//                                                                       bottom: 2,
//                                                                     ),
//                                                                 child: Text(
//                                                                   items[index]
//                                                                       .leadCategory
//                                                                       .toString(),
//                                                                   style: const TextStyle(
//                                                                     fontSize:
//                                                                         13,
//                                                                     color: Colors
//                                                                         .red,
//                                                                     fontWeight:
//                                                                         FontWeight
//                                                                             .w500,
//                                                                   ),
//                                                                   maxLines: 1,
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                   softWrap:
//                                                                       false,
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                       Row(
//                                                         mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .end,
//                                                         children: [
//                                                           Visibility(
//                                                             visible:
//                                                                 items[index]
//                                                                         .categoryCount
//                                                                         .toString() !=
//                                                                     "1" &&
//                                                                 items[index]
//                                                                         .categoryCount
//                                                                         .toString() !=
//                                                                     "",
//                                                             child: Container(
//                                                               height: 20,
//                                                               width: 20,
//                                                               decoration:
//                                                                   const BoxDecoration(
//                                                                     color: Colors
//                                                                         .red,
//                                                                     shape: BoxShape
//                                                                         .circle,
//                                                                   ),
//                                                               child: Center(
//                                                                 child: Text(
//                                                                   items[index]
//                                                                       .categoryCount
//                                                                       .toString(),
//                                                                   // items.length.toString(),
//                                                                   style: const TextStyle(
//                                                                     fontSize:
//                                                                         12,
//                                                                     color: Colors
//                                                                         .white,
//                                                                     fontWeight:
//                                                                         FontWeight
//                                                                             .bold,
//                                                                   ),
//                                                                   maxLines: 1,
//                                                                   overflow:
//                                                                       TextOverflow
//                                                                           .ellipsis,
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                               const SizedBox(height: 3),
//                                               Row(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment
//                                                         .spaceBetween,
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.start,
//                                                 children: [
//                                                   Column(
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
//                                                             ).size.width *
//                                                             0.68,
//                                                         child: Padding(
//                                                           padding:
//                                                               const EdgeInsets.only(
//                                                                 left: 10,
//                                                               ),
//                                                           child: Column(
//                                                             mainAxisAlignment:
//                                                                 MainAxisAlignment
//                                                                     .start,
//                                                             crossAxisAlignment:
//                                                                 CrossAxisAlignment
//                                                                     .start,
//                                                             children: [
//                                                               Text(
//                                                                 items[index]
//                                                                     .contactNumber1
//                                                                     .toString(),
//                                                                 style: const TextStyle(
//                                                                   fontSize: 13,
//                                                                   color: Colors
//                                                                       .black54,
//                                                                   fontWeight:
//                                                                       FontWeight
//                                                                           .w500,
//                                                                 ),
//                                                               ),
//                                                               Row(
//                                                                 mainAxisAlignment:
//                                                                     MainAxisAlignment
//                                                                         .spaceBetween,
//                                                                 children: [
//                                                                   SizedBox(
//                                                                     width: 150,
//                                                                     child: Text(
//                                                                       'Assigned to : ${items[index].staffName}',
//                                                                       style: const TextStyle(
//                                                                         fontSize:
//                                                                             13,
//                                                                         color: Colors
//                                                                             .black54,
//                                                                         fontWeight:
//                                                                             FontWeight.w500,
//                                                                       ),
//                                                                       overflow:
//                                                                           TextOverflow
//                                                                               .ellipsis,
//                                                                     ),
//                                                                   ),
//                                                                   Container(
//                                                                     decoration: BoxDecoration(
//                                                                       // color: _colors[items[index]
//                                                                       //     .callResultId!],
//                                                                       color:
//                                                                           items[index].callResultId >=
//                                                                                   0 &&
//                                                                               items[index].callResultId <
//                                                                                   _colors.length
//                                                                           ? _colors[items[index].callResultId]
//                                                                           : const Color.fromARGB(
//                                                                               255,
//                                                                               245,
//                                                                               160,
//                                                                               34,
//                                                                             ),
//                                                                       borderRadius:
//                                                                           BorderRadius.circular(
//                                                                             5,
//                                                                           ),
//                                                                     ),
//                                                                     child: Padding(
//                                                                       padding: const EdgeInsets.only(
//                                                                         left: 5,
//                                                                         right:
//                                                                             5,
//                                                                         top: 2,
//                                                                         bottom:
//                                                                             2,
//                                                                       ),
//                                                                       child: Text(
//                                                                         items[index]
//                                                                             .callResult
//                                                                             .toString(),
//                                                                         style: const TextStyle(
//                                                                           fontSize:
//                                                                               13,
//                                                                           color:
//                                                                               Colors.white,
//                                                                           fontWeight:
//                                                                               FontWeight.w500,
//                                                                         ),
//                                                                       ),
//                                                                     ),
//                                                                   ),
//                                                                 ],
//                                                               ),
//                                                               const SizedBox(
//                                                                 height: 2,
//                                                               ),
//                                                               items[index].callResultId ==
//                                                                       1
//                                                                   ? Container(
//                                                                       decoration: BoxDecoration(
//                                                                         color: const Color(
//                                                                           0xFFd5f5f4,
//                                                                         ),
//                                                                         borderRadius:
//                                                                             BorderRadius.circular(
//                                                                               5,
//                                                                             ),
//                                                                       ),
//                                                                       child: Padding(
//                                                                         padding: const EdgeInsets.only(
//                                                                           left:
//                                                                               5,
//                                                                           right:
//                                                                               5,
//                                                                           top:
//                                                                               5,
//                                                                           bottom:
//                                                                               5,
//                                                                         ),
//                                                                         child: Row(
//                                                                           mainAxisAlignment:
//                                                                               MainAxisAlignment.start,
//                                                                           crossAxisAlignment:
//                                                                               CrossAxisAlignment.center,
//                                                                           children: [
//                                                                             Image.asset(
//                                                                               "assets/icons/calendar.png",
//                                                                               width: 20,
//                                                                             ),
//                                                                             const SizedBox(
//                                                                               width: 15,
//                                                                             ),
//                                                                             Column(
//                                                                               mainAxisAlignment: MainAxisAlignment.start,
//                                                                               crossAxisAlignment: CrossAxisAlignment.start,
//                                                                               children: [
//                                                                                 const Text(
//                                                                                   'Created Time',
//                                                                                   style: TextStyle(
//                                                                                     fontSize: 13,
//                                                                                     color: Colors.black54,
//                                                                                     fontWeight: FontWeight.w500,
//                                                                                   ),
//                                                                                 ),
//                                                                                 const SizedBox(
//                                                                                   height: 3,
//                                                                                 ),
//                                                                                 Text(
//                                                                                   items[index].createdDate.toString(),
//                                                                                   style: const TextStyle(
//                                                                                     fontSize: 13,
//                                                                                     color: Colors.black,
//                                                                                     fontWeight: FontWeight.w500,
//                                                                                   ),
//                                                                                 ),
//                                                                               ],
//                                                                             ),
//                                                                           ],
//                                                                         ),
//                                                                       ),
//                                                                     )
//                                                                   : Row(
//                                                                       mainAxisAlignment:
//                                                                           MainAxisAlignment
//                                                                               .spaceBetween,
//                                                                       children: [
//                                                                         Container(
//                                                                           decoration: BoxDecoration(
//                                                                             color: const Color(
//                                                                               0xFFd5f5f4,
//                                                                             ),
//                                                                             borderRadius: BorderRadius.circular(
//                                                                               5,
//                                                                             ),
//                                                                           ),
//                                                                           child: Padding(
//                                                                             padding: const EdgeInsets.only(
//                                                                               left: 5,
//                                                                               right: 5,
//                                                                               top: 5,
//                                                                               bottom: 5,
//                                                                             ),
//                                                                             child: Row(
//                                                                               mainAxisAlignment: MainAxisAlignment.start,
//                                                                               crossAxisAlignment: CrossAxisAlignment.center,
//                                                                               children: [
//                                                                                 Image.asset(
//                                                                                   "assets/icons/calendar.png",
//                                                                                   width: 20,
//                                                                                 ),
//                                                                                 const SizedBox(
//                                                                                   width: 5,
//                                                                                 ),
//                                                                                 Column(
//                                                                                   children: [
//                                                                                     const Text(
//                                                                                       'Called Date',
//                                                                                       style: TextStyle(
//                                                                                         fontSize: 13,
//                                                                                         color: Colors.black54,
//                                                                                         fontWeight: FontWeight.w500,
//                                                                                       ),
//                                                                                     ),
//                                                                                     const SizedBox(
//                                                                                       height: 3,
//                                                                                     ),
//                                                                                     Text(
//                                                                                       items[index].isCalled ==
//                                                                                               false
//                                                                                           ? '--'
//                                                                                           : items[index].calledDate.toString(),
//                                                                                       style: const TextStyle(
//                                                                                         fontSize: 13,
//                                                                                         color: Colors.black,
//                                                                                         fontWeight: FontWeight.w500,
//                                                                                       ),
//                                                                                     ),
//                                                                                   ],
//                                                                                 ),
//                                                                               ],
//                                                                             ),
//                                                                           ),
//                                                                         ),
//                                                                         Container(
//                                                                           decoration: BoxDecoration(
//                                                                             color: const Color(
//                                                                               0xFFd5f5f4,
//                                                                             ),
//                                                                             borderRadius: BorderRadius.circular(
//                                                                               5,
//                                                                             ),
//                                                                           ),
//                                                                           child: Padding(
//                                                                             padding: const EdgeInsets.only(
//                                                                               left: 5,
//                                                                               right: 5,
//                                                                               top: 5,
//                                                                               bottom: 5,
//                                                                             ),
//                                                                             child: Row(
//                                                                               mainAxisAlignment: MainAxisAlignment.start,
//                                                                               crossAxisAlignment: CrossAxisAlignment.center,
//                                                                               children: [
//                                                                                 Image.asset(
//                                                                                   "assets/icons/calendar.png",
//                                                                                   width: 20,
//                                                                                 ),
//                                                                                 const SizedBox(
//                                                                                   width: 5,
//                                                                                 ),
//                                                                                 Column(
//                                                                                   children: [
//                                                                                     const Text(
//                                                                                       'Followup Date',
//                                                                                       style: TextStyle(
//                                                                                         fontSize: 13,
//                                                                                         color: Colors.black54,
//                                                                                         fontWeight: FontWeight.w500,
//                                                                                       ),
//                                                                                     ),
//                                                                                     const SizedBox(
//                                                                                       height: 3,
//                                                                                     ),
//                                                                                     Text(
//                                                                                       items[index].scheduledDate.toString(),
//                                                                                       style: const TextStyle(
//                                                                                         fontSize: 13,
//                                                                                         color: Colors.black,
//                                                                                         fontWeight: FontWeight.w500,
//                                                                                       ),
//                                                                                     ),
//                                                                                   ],
//                                                                                 ),
//                                                                               ],
//                                                                             ),
//                                                                           ),
//                                                                         ),
//                                                                       ],
//                                                                     ),
//                                                             ],
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                   Column(
//                                                     children: [
//                                                       Container(
//                                                         constraints:
//                                                             const BoxConstraints(
//                                                               maxHeight: 60,
//                                                             ),
//                                                         child: Container(
//                                                           constraints:
//                                                               const BoxConstraints(
//                                                                 minHeight: 20,
//                                                                 minWidth: 20,
//                                                                 maxHeight: 50,
//                                                                 maxWidth: 50,
//                                                               ),
//                                                           decoration: BoxDecoration(
//                                                             border: Border.all(
//                                                               color:
//                                                                   Colors.white,
//                                                               width: 0,
//                                                             ),
//                                                             boxShadow: const [
//                                                               BoxShadow(
//                                                                 color:
//                                                                     Colors.grey,
//                                                                 blurRadius: 5,
//                                                                 offset: Offset(
//                                                                   1,
//                                                                   1,
//                                                                 ),
//                                                               ),
//                                                             ],
//                                                             color: Colors.white,
//                                                             shape:
//                                                                 BoxShape.circle,
//                                                             image: DecorationImage(
//                                                               fit: BoxFit.cover,
//                                                               image: NetworkImage(
//                                                                 items[index]
//                                                                     .profilePic
//                                                                     .toString(),
//                                                               ),
//                                                             ),
//                                                             // image: AssetImage(
//                                                             //     'assets/images/img.jpeg')),
//                                                           ),
//                                                         ),
//                                                       ),
//                                                       const SizedBox(
//                                                         height: 10,
//                                                       ),
//                                                       InkWell(
//                                                         onTap: () async {
//                                                           if (widget
//                                                                   .cloudCall ==
//                                                               false) {
//                                                             showDialog(
//                                                               context: context,
//                                                               builder: (BuildContext ctx) {
//                                                                 return AlertDialog(
//                                                                   title: const Text(
//                                                                     'Alert !!!',
//                                                                   ),
//                                                                   content:
//                                                                       const Text(
//                                                                         "",
//                                                                       ),
//                                                                   actions: [
//                                                                     TextButton(
//                                                                       onPressed: () {
//                                                                         Navigator.of(
//                                                                           context,
//                                                                         ).pop();
//                                                                       },
//                                                                       child: const Text(
//                                                                         'Close',
//                                                                       ),
//                                                                     ),
//                                                                     TextButton(
//                                                                       onPressed: () {
//                                                                         Navigator.push(
//                                                                           context,
//                                                                           MaterialPageRoute(
//                                                                             builder:
//                                                                                 (
//                                                                                   context,
//                                                                                 ) => LeadDetails(
//                                                                                   widget.token!,
//                                                                                   widget.editLead,
//                                                                                   widget.deleteLead,
//                                                                                   widget.cloudCall,
//                                                                                   viewLeads!.data.details[index].callMasterId.toString(),
//                                                                                   pageName: widget.pageName.toString(),
//                                                                                   page: page,
//                                                                                   pageSize:
//                                                                                       page *
//                                                                                       pageSize,
//                                                                                   fromDate: fromdate.toString(),
//                                                                                   toDate: todate.toString(),
//                                                                                 ),
//                                                                           ),
//                                                                         ).then((
//                                                                           r,
//                                                                         ) {
//                                                                           items
//                                                                               .clear();
//                                                                           page =
//                                                                               1;
//                                                                           getData();
//                                                                           itemPositionsListener.itemPositions.addListener(() {
//                                                                             if (itemPositionsListener.itemPositions.value.last.index ==
//                                                                                 items.length -
//                                                                                     1) {
//                                                                               if (items.length <
//                                                                                   viewLeads!.data.totalLeads) {
//                                                                                 getData();
//                                                                               }
//                                                                             }
//                                                                           });
//                                                                         });
//                                                                       },
//                                                                       child: const Text(
//                                                                         'followup',
//                                                                       ),
//                                                                     ),
//                                                                   ],
//                                                                 );
//                                                               },
//                                                             );
//                                                           } else {
//                                                             if (widget
//                                                                     .cloudCall ==
//                                                                 true) {
//                                                               chooseCallDialog(
//                                                                 context,
//                                                                 index,
//                                                               );
//                                                             } else {
//                                                               Common.dialPad(
//                                                                 items[index]
//                                                                     .contactNumber1,
//                                                               );
//                                                               Common.dialPad(
//                                                                 items[index]
//                                                                     .contactNumber1,
//                                                               );
//                                                             }
//                                                           }
//                                                         },
//                                                         child: Container(
//                                                           width: 65,
//                                                           height: 30,
//                                                           decoration: BoxDecoration(
//                                                             color: Colors.green,
//                                                             border: Border.all(
//                                                               color: Colors
//                                                                   .grey
//                                                                   .shade300,
//                                                             ),
//                                                             borderRadius:
//                                                                 BorderRadius.circular(
//                                                                   8,
//                                                                 ),
//                                                           ),
//                                                           child: const Center(
//                                                             child: Row(
//                                                               mainAxisAlignment:
//                                                                   MainAxisAlignment
//                                                                       .center,
//                                                               crossAxisAlignment:
//                                                                   CrossAxisAlignment
//                                                                       .center,
//                                                               children: [
//                                                                 Icon(
//                                                                   Icons.call,
//                                                                   color: Colors
//                                                                       .white,
//                                                                   size: 15,
//                                                                 ),
//                                                                 SizedBox(
//                                                                   width: 5,
//                                                                 ),
//                                                                 Text(
//                                                                   'Call',
//                                                                   style: TextStyle(
//                                                                     fontFamily:
//                                                                         "MontserratMedium",
//                                                                     fontSize:
//                                                                         14,
//                                                                     color: Colors
//                                                                         .white,
//                                                                     fontWeight:
//                                                                         FontWeight
//                                                                             .bold,
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ],
//                                               ),
//                                               const SizedBox(height: 8),
//                                             ],
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             );
//                           },
//                           itemScrollController: itemScrollController,
//                           itemPositionsListener: itemPositionsListener,
//                         ),
//                       )
//                     : SizedBox(
//                         height: MediaQuery.of(context).size.height * 0.6,
//                         width: MediaQuery.of(context).size.width,
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             SizedBox(
//                               width: 200,
//                               height: 200,
//                               child: Image.asset(
//                                 "assets/icons/nodatafound.png",
//                               ),
//                             ),
//                             const Text(
//                               'Result Not Found',
//                               style: TextStyle(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const SizedBox(height: 10),
//                             const Text(
//                               'Whoops... this information is \n not available for a moment',
//                               style: TextStyle(fontSize: 15),
//                             ),
//                             const SizedBox(height: 25),
//                             InkWell(
//                               onTap: () {
//                                 Navigator.of(context).push(
//                                   MaterialPageRoute(
//                                     builder: (context) =>
//                                         Dashboard(widget.token),
//                                   ),
//                                 );
//                               },
//                               child: Container(
//                                 width: MediaQuery.of(context).size.width * 0.4,
//                                 height: 40,
//                                 decoration: BoxDecoration(
//                                   color: Colors.black,
//                                   borderRadius: BorderRadius.circular(10),
//                                 ),
//                                 child: const Center(
//                                   child: Text(
//                                     'Go Back',
//                                     style: TextStyle(
//                                       fontSize: 15,
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//               ],
//             )
//           : Center(
//               child: Lottie.asset('assets/main/loading.json', fit: BoxFit.fill),
//             ),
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
//                     items[index].callMasterId,
//                     items[index].contactNumber1,
//                   );
//                   if (object1.data == true) {
//                     if (context.mounted) {
//                       Common.toastMessaage(object1.message, Colors.green);
//                       Navigator.pop(context);
//                       Navigator.pop(context);
//                     }
//                   } else {
//                     Common.toastMessaage(object1.message, Colors.red);
//                     if (context.mounted) {
//                       Navigator.pop(context);
//                     }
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
//                   // String url =
//                   //     'tel:${'+${items[index].contactNumber1}'}';
//                   // await launchUrl(Uri.parse(url));
//                   Navigator.pop(context);
//                   Common.dialPad(items[index].contactNumber1);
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

//   Future<dynamic> filtrationSheet(BuildContext context) {
//     return showModalBottomSheet(
//       isScrollControlled: true,
//       context: context,
//       builder: (BuildContext context) {
//         return StatefulBuilder(
//           builder: (context, setState) {
//             return Container(
//               height: MediaQuery.of(context).size.height * 0.7,
//               width: double.maxFinite,
//               clipBehavior: Clip.antiAlias,
//               padding: const EdgeInsets.all(16),
//               decoration: const BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(16),
//                   topRight: Radius.circular(16),
//                 ),
//               ),
//               child: Material(
//                 color: Colors.white,
//                 child: SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       const SizedBox(height: 20),
//                       const Text(
//                         'Filtration',
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       Row(
//                         children: [
//                           Column(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 'From Date',
//                                 style: TextStyle(
//                                   fontSize: 15,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                               const SizedBox(height: 5),
//                               SizedBox(
//                                 width: MediaQuery.of(context).size.width * 0.43,
//                                 child: Center(
//                                   child: DateTimePicker(
//                                     decoration: InputDecoration(
//                                       filled: true,
//                                       //<-- SEE HERE
//                                       fillColor: Colors.white,
//                                       prefixIcon: const Icon(
//                                         Icons.arrow_right,
//                                         color: Colors.grey,
//                                       ),
//                                       counterText: "",
//                                       hintText: 'From Date',
//                                       isDense: true,
//                                       border: OutlineInputBorder(
//                                         borderSide: BorderSide(
//                                           color: Colors.purple.shade100,
//                                         ),
//                                         borderRadius: BorderRadius.circular(5),
//                                       ),
//                                     ),
//                                     initialValue: fromdate.toString(),
//                                     type: DateTimePickerType.date,

//                                     //controller: fromDate,
//                                     firstDate: DateTime(1995),
//                                     lastDate: DateTime.now().add(
//                                       const Duration(days: 365),
//                                     ),
//                                     // This will add one year from current date
//                                     validator: (value) {
//                                       return null;
//                                     },
//                                     onChanged: (value) {
//                                       if (value.isNotEmpty) {
//                                         setState(() {
//                                           fromdate = DateTime.parse(
//                                             value,
//                                           ).toString();
//                                         });
//                                       }
//                                     },
//                                     // We can also use onSaved
//                                     onSaved: (value) {
//                                       if (value!.isNotEmpty) {
//                                         fromdate = DateTime.parse(
//                                           value,
//                                         ).toString();
//                                       }
//                                     },
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(width: 12),
//                           Column(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text(
//                                 'To Date',
//                                 style: TextStyle(
//                                   fontSize: 15,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                               const SizedBox(height: 5),
//                               SizedBox(
//                                 width: MediaQuery.of(context).size.width * 0.43,
//                                 child: Center(
//                                   child: DateTimePicker(
//                                     decoration: InputDecoration(
//                                       filled: true,
//                                       //<-- SEE HERE
//                                       fillColor: Colors.white,
//                                       prefixIcon: const Icon(
//                                         Icons.arrow_right,
//                                         color: Colors.grey,
//                                       ),
//                                       counterText: "",
//                                       hintText: 'From Date',
//                                       isDense: true,
//                                       border: OutlineInputBorder(
//                                         borderSide: BorderSide(
//                                           color: Colors.purple.shade100,
//                                         ),
//                                         borderRadius: BorderRadius.circular(5),
//                                       ),
//                                     ),
//                                     initialValue: todate.toString(),
//                                     type: DateTimePickerType.date,

//                                     //controller: fromDate,
//                                     firstDate: DateTime(1995),
//                                     lastDate: DateTime.now().add(
//                                       const Duration(days: 365),
//                                     ),
//                                     validator: (value) {
//                                       return null;
//                                     },
//                                     onChanged: (value) {
//                                       if (value.isNotEmpty) {
//                                         setState(() {
//                                           todate = DateTime.parse(
//                                             value,
//                                           ).toString();
//                                         });
//                                       }
//                                     },
//                                     onSaved: (value) {
//                                       if (value!.isNotEmpty) {
//                                         todate = DateTime.parse(
//                                           value,
//                                         ).toString();
//                                       }
//                                     },
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 13),
//                       multiBranch == 'true' && roleId == '2'
//                           ? Padding(
//                               padding: const EdgeInsets.only(bottom: 13),
//                               child: Column(
//                                 mainAxisAlignment: MainAxisAlignment.start,
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   const Text(
//                                     'Branch',
//                                     style: TextStyle(
//                                       fontSize: 15,
//                                       fontWeight: FontWeight.w500,
//                                     ),
//                                   ),
//                                   const SizedBox(height: 5),
//                                   SizedBox(
//                                     width:
//                                         MediaQuery.of(context).size.width *
//                                         0.95,
//                                     child: FormField<String>(
//                                       builder: (FormFieldState<String> state) {
//                                         return Container(
//                                           width:
//                                               MediaQuery.of(
//                                                 context,
//                                               ).size.width *
//                                               0.9,
//                                           decoration: BoxDecoration(
//                                             border: Border.all(
//                                               color: Colors.black,
//                                               width: 1,
//                                             ),
//                                             color: Colors.white,
//                                             borderRadius:
//                                                 const BorderRadius.all(
//                                                   Radius.circular(5),
//                                                 ),
//                                           ),
//                                           child: DropdownButtonHideUnderline(
//                                             child: DropdownButton<String>(
//                                               isExpanded: true,
//                                               hint: const Padding(
//                                                 padding: EdgeInsets.only(
//                                                   left: 20,
//                                                 ),
//                                                 child: Text('Branch'),
//                                               ),
//                                               value: branch,
//                                               items: commonDetails!.data.branch
//                                                   .map((data) {
//                                                     return DropdownMenuItem(
//                                                       value: data.branchId
//                                                           .toString(),
//                                                       child: Padding(
//                                                         padding:
//                                                             const EdgeInsets.only(
//                                                               left: 20,
//                                                             ),
//                                                         child: Text(
//                                                           data.branchName
//                                                               .toString(),
//                                                         ),
//                                                       ),
//                                                     );
//                                                   })
//                                                   .toList(),
//                                               onChanged: (newValue1) async {
//                                                 setState(() {
//                                                   branch = newValue1;
//                                                 });
//                                                 commonDetails =
//                                                     await HttpService.addLeadCommonData(
//                                                       widget.token,
//                                                       branchId: branch,
//                                                     );
//                                                 setState(() {});
//                                               },
//                                             ),
//                                           ),
//                                         );
//                                       },
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             )
//                           : const SizedBox(),
//                       Column(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text('Lead Category'),
//                           const SizedBox(height: 10),
//                           // InkWell(
//                           //   onTap: () {
//                           //     showDialog(
//                           //         context: context,
//                           //         builder: (BuildContext context) {
//                           //           return AlertDialog(
//                           //             scrollable: true,
//                           //             title: const Text('Lead Category'),
//                           //             content: SizedBox(
//                           //               height: MediaQuery.of(context)
//                           //                       .size
//                           //                       .height *
//                           //                   .32,
//                           //               width: MediaQuery.of(context)
//                           //                       .size
//                           //                       .height *
//                           //                   .8,
//                           //               child: ListView.builder(
//                           //                 shrinkWrap: true,
//                           //                 itemCount: commonDetails!
//                           //                     .data.leadCategory.length,
//                           //                 itemBuilder: (context, ind) {
//                           //                   return CheckboxListTile(
//                           //                     title: SizedBox(
//                           //                       width: 200,
//                           //                       child: Text(
//                           //                         commonDetails!
//                           //                             .data
//                           //                             .leadCategory[ind]
//                           //                             .leadCategory
//                           //                             .toString(),
//                           //                         style: const TextStyle(
//                           //                             color: Colors.black,
//                           //                             fontWeight:
//                           //                                 FontWeight.w400,
//                           //                             fontSize: 14),
//                           //                       ),
//                           //                     ),
//                           //                     value: checkedCategoryItems
//                           //                             .contains(commonDetails!
//                           //                                 .data
//                           //                                 .leadCategory[ind]
//                           //                                 .leadCategoryId
//                           //                                 .toString())
//                           //                         ? true
//                           //                         : false,
//                           //                     onChanged: (bool? value) {
//                           //                       if (value == true) {
//                           //                         setState(() {
//                           //                           checkedCategoryItems.add(
//                           //                               commonDetails!
//                           //                                   .data
//                           //                                   .leadCategory[ind]
//                           //                                   .leadCategoryId
//                           //                                   .toString());
//                           //                           checkedCategoryItemsName
//                           //                               .add(commonDetails!
//                           //                                   .data
//                           //                                   .leadCategory[ind]
//                           //                                   .leadCategory
//                           //                                   .toString());

//                           //                           Navigator.pop(
//                           //                               context, true);
//                           //                         });
//                           //                       } else {
//                           //                         setState(() {
//                           //                           checkedCategoryItems
//                           //                               .remove(commonDetails!
//                           //                                   .data
//                           //                                   .leadCategory[ind]
//                           //                                   .leadCategoryId
//                           //                                   .toString());
//                           //                           checkedCategoryItemsName
//                           //                               .remove(commonDetails!
//                           //                                   .data
//                           //                                   .leadCategory[ind]
//                           //                                   .leadCategory
//                           //                                   .toString());

//                           //                           Navigator.pop(
//                           //                               context, true);
//                           //                         });
//                           //                       }
//                           //                     },
//                           //                     controlAffinity:
//                           //                         ListTileControlAffinity
//                           //                             .leading,
//                           //                   );
//                           //                 },
//                           //               ),
//                           //             ),
//                           //           );
//                           //         });
//                           //   },
//                           //   child: Container(
//                           //     width: MediaQuery.of(context).size.width * 1,
//                           //     height: 50,
//                           //     decoration: BoxDecoration(
//                           //       border: Border.all(),
//                           //       borderRadius: BorderRadius.circular(5),
//                           //     ),
//                           //     child: checkedCategoryItems.isEmpty
//                           //         ? const Padding(
//                           //             padding: EdgeInsets.only(
//                           //                 left: 10, top: 15, bottom: 10),
//                           //             child: Text('Lead Category'))
//                           //         : Padding(
//                           //             padding:
//                           //                 const EdgeInsets.only(right: 40),
//                           //             child: SizedBox(
//                           //               height: 35,
//                           //               child: ListView.builder(
//                           //                 scrollDirection: Axis.horizontal,
//                           //                 itemCount:
//                           //                     checkedCategoryItemsName.length,
//                           //                 itemBuilder: (context, i) {
//                           //                   return Padding(
//                           //                     padding: const EdgeInsets.only(
//                           //                         left: 5, right: 5),
//                           //                     child: InkWell(
//                           //                       onTap: () async {
//                           //                         leadSubTypeList =
//                           //                             await HttpService.leadSubType(
//                           //                           commonDetails!
//                           //                               .data
//                           //                               .leadCategory[i]
//                           //                               .leadCategoryId
//                           //                               .toString(),
//                           //                         );
//                           //                         setState(() {});
//                           //                       },
//                           //                       child: Row(
//                           //                         children: [
//                           //                           Container(
//                           //                             height: 35,
//                           //                             decoration: BoxDecoration(
//                           //                                 border: Border.all(
//                           //                                     color:
//                           //                                         Colors.grey,
//                           //                                     width: 0),
//                           //                                 color: Colors.white,
//                           //                                 borderRadius: const BorderRadius
//                           //                                     .only(
//                           //                                     topLeft: Radius
//                           //                                         .circular(
//                           //                                             6),
//                           //                                     bottomLeft: Radius
//                           //                                         .circular(
//                           //                                             6))),
//                           //                             child: Center(
//                           //                               child: Row(
//                           //                                 mainAxisAlignment:
//                           //                                     MainAxisAlignment
//                           //                                         .center,
//                           //                                 children: [
//                           //                                   Padding(
//                           //                                     padding:
//                           //                                         const EdgeInsets
//                           //                                             .all(
//                           //                                             10),
//                           //                                     child: Text(
//                           //                                       checkedCategoryItemsName[
//                           //                                           i],
//                           //                                       style:
//                           //                                           const TextStyle(
//                           //                                         color: Colors
//                           //                                             .black,
//                           //                                       ),
//                           //                                     ),
//                           //                                   ),
//                           //                                 ],
//                           //                               ),
//                           //                             ),
//                           //                           ),
//                           //                           InkWell(
//                           //                             onTap: () {
//                           //                               showDialog(
//                           //                                   context: context,
//                           //                                   builder:
//                           //                                       (BuildContext
//                           //                                           context) {
//                           //                                     return AlertDialog(
//                           //                                       title: const Text(
//                           //                                           'Please Confirm'),
//                           //                                       content:
//                           //                                           const Text(
//                           //                                               'Are you sure to Remove this Number?'),
//                           //                                       actions: [
//                           //                                         TextButton(
//                           //                                             onPressed:
//                           //                                                 () {
//                           //                                               Navigator.of(context)
//                           //                                                   .pop();
//                           //                                             },
//                           //                                             child: const Text(
//                           //                                                 'No')),
//                           //                                         TextButton(
//                           //                                             onPressed:
//                           //                                                 () async {
//                           //                                               setState(
//                           //                                                   () {
//                           //                                                 checkedCategoryItemsName.remove(checkedCategoryItemsName[i]);
//                           //                                                 checkedCategoryItems.remove(checkedCategoryItems[i]);
//                           //                                               });

//                           //                                               Navigator.of(context)
//                           //                                                   .pop();
//                           //                                             },
//                           //                                             child: const Text(
//                           //                                                 'Yes')),
//                           //                                       ],
//                           //                                     );
//                           //                                   });
//                           //                             },
//                           //                             child: Container(
//                           //                               height: 35,
//                           //                               width: 30,
//                           //                               decoration: BoxDecoration(
//                           //                                   border: Border.all(
//                           //                                       color: Colors
//                           //                                           .grey,
//                           //                                       width: 0),
//                           //                                   color: Colors.grey
//                           //                                       .shade100,
//                           //                                   borderRadius: const BorderRadius
//                           //                                       .only(
//                           //                                       topRight: Radius
//                           //                                           .circular(
//                           //                                               6),
//                           //                                       bottomRight: Radius
//                           //                                           .circular(
//                           //                                               6))),
//                           //                               child: const Icon(
//                           //                                 Icons.close,
//                           //                                 color: Colors.red,
//                           //                               ),
//                           //                             ),
//                           //                           ),
//                           //                         ],
//                           //                       ),
//                           //                     ),
//                           //                   );
//                           //                 },
//                           //               ),
//                           //             ),
//                           //           ),
//                           //   ),
//                           // ),
//                           InkWell(
//                             onTap: () {
//                               showDialog(
//                                 context: context,
//                                 builder: (BuildContext context) {
//                                   return AlertDialog(
//                                     scrollable: true,
//                                     title: const Text('Lead Category'),
//                                     content: SizedBox(
//                                       height:
//                                           MediaQuery.of(context).size.height *
//                                           .32,
//                                       width:
//                                           MediaQuery.of(context).size.height *
//                                           .8,
//                                       child: ListView.builder(
//                                         shrinkWrap: true,
//                                         itemCount: commonDetails!
//                                             .data
//                                             .leadCategory
//                                             .length,
//                                         itemBuilder: (context, ind) {
//                                           return CheckboxListTile(
//                                             title: SizedBox(
//                                               width: 200,
//                                               child: Text(
//                                                 commonDetails!
//                                                     .data
//                                                     .leadCategory[ind]
//                                                     .leadCategory
//                                                     .toString(),
//                                                 style: const TextStyle(
//                                                   color: Colors.black,
//                                                   fontWeight: FontWeight.w400,
//                                                   fontSize: 14,
//                                                 ),
//                                               ),
//                                             ),
//                                             value:
//                                                 checkedCategoryItems.contains(
//                                                   commonDetails!
//                                                       .data
//                                                       .leadCategory[ind]
//                                                       .leadCategoryId
//                                                       .toString(),
//                                                 )
//                                                 ? true
//                                                 : false,
//                                             onChanged: (bool? value) {
//                                               if (value == true) {
//                                                 setState(() {
//                                                   checkedCategoryItems.add(
//                                                     commonDetails!
//                                                         .data
//                                                         .leadCategory[ind]
//                                                         .leadCategoryId
//                                                         .toString(),
//                                                   );
//                                                   checkedCategoryItemsName.add(
//                                                     commonDetails!
//                                                         .data
//                                                         .leadCategory[ind]
//                                                         .leadCategory
//                                                         .toString(),
//                                                   );
//                                                   selectedSubCategories
//                                                       .removeWhere(
//                                                         (key, value) =>
//                                                             key ==
//                                                             commonDetails!
//                                                                 .data
//                                                                 .leadCategory[ind]
//                                                                 .leadCategoryId
//                                                                 .toString(),
//                                                       );
//                                                   Navigator.pop(context, true);
//                                                 });
//                                               } else {
//                                                 setState(() {
//                                                   checkedCategoryItems.remove(
//                                                     commonDetails!
//                                                         .data
//                                                         .leadCategory[ind]
//                                                         .leadCategoryId
//                                                         .toString(),
//                                                   );
//                                                   checkedCategoryItemsName
//                                                       .remove(
//                                                         commonDetails!
//                                                             .data
//                                                             .leadCategory[ind]
//                                                             .leadCategory
//                                                             .toString(),
//                                                       );
//                                                   selectedSubCategories.remove(
//                                                     commonDetails!
//                                                         .data
//                                                         .leadCategory[ind]
//                                                         .leadCategoryId
//                                                         .toString(),
//                                                   );
//                                                   Navigator.pop(context, true);
//                                                 });
//                                               }
//                                             },
//                                             controlAffinity:
//                                                 ListTileControlAffinity.leading,
//                                           );
//                                         },
//                                       ),
//                                     ),
//                                   );
//                                 },
//                               );
//                             },
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Container(
//                                   width: MediaQuery.of(context).size.width * 1,
//                                   height: 50,
//                                   decoration: BoxDecoration(
//                                     border: Border.all(),
//                                     borderRadius: BorderRadius.circular(5),
//                                   ),
//                                   child: checkedCategoryItems.isEmpty
//                                       ? const Padding(
//                                           padding: EdgeInsets.only(
//                                             left: 10,
//                                             top: 15,
//                                             bottom: 10,
//                                           ),
//                                           child: Text('Lead Category'),
//                                         )
//                                       : Padding(
//                                           padding: const EdgeInsets.only(
//                                             right: 40,
//                                           ),
//                                           child: SizedBox(
//                                             height: 35,
//                                             child: ListView.builder(
//                                               scrollDirection: Axis.horizontal,
//                                               itemCount:
//                                                   checkedCategoryItemsName
//                                                       .length,
//                                               itemBuilder: (context, i) {
//                                                 return Padding(
//                                                   padding:
//                                                       const EdgeInsets.only(
//                                                         left: 5,
//                                                         right: 5,
//                                                       ),
//                                                   child: InkWell(
//                                                     onTap: () async {
//                                                       leadSubTypeList =
//                                                           await HttpService.leadSubType(
//                                                             commonDetails!
//                                                                 .data
//                                                                 .leadCategory[i]
//                                                                 .leadCategoryId
//                                                                 .toString(),
//                                                           );
//                                                       setState(() {});
//                                                     },
//                                                     child: Row(
//                                                       children: [
//                                                         Container(
//                                                           height: 35,
//                                                           decoration: BoxDecoration(
//                                                             border: Border.all(
//                                                               color:
//                                                                   Colors.grey,
//                                                               width: 0,
//                                                             ),
//                                                             color: Colors.white,
//                                                             borderRadius:
//                                                                 const BorderRadius.only(
//                                                                   topLeft:
//                                                                       Radius.circular(
//                                                                         6,
//                                                                       ),
//                                                                   bottomLeft:
//                                                                       Radius.circular(
//                                                                         6,
//                                                                       ),
//                                                                 ),
//                                                           ),
//                                                           child: Center(
//                                                             child: Row(
//                                                               mainAxisAlignment:
//                                                                   MainAxisAlignment
//                                                                       .center,
//                                                               children: [
//                                                                 Padding(
//                                                                   padding:
//                                                                       const EdgeInsets.all(
//                                                                         10,
//                                                                       ),
//                                                                   child: Text(
//                                                                     checkedCategoryItemsName[i],
//                                                                     style: const TextStyle(
//                                                                       color: Colors
//                                                                           .black,
//                                                                     ),
//                                                                   ),
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                           ),
//                                                         ),
//                                                         InkWell(
//                                                           onTap: () {
//                                                             showDialog(
//                                                               context: context,
//                                                               builder:
//                                                                   (
//                                                                     BuildContext
//                                                                     context,
//                                                                   ) {
//                                                                     return AlertDialog(
//                                                                       title: const Text(
//                                                                         'Please Confirm',
//                                                                       ),
//                                                                       content:
//                                                                           const Text(
//                                                                             'Are you sure to Remove this Number?',
//                                                                           ),
//                                                                       actions: [
//                                                                         TextButton(
//                                                                           onPressed: () {
//                                                                             Navigator.of(
//                                                                               context,
//                                                                             ).pop();
//                                                                           },
//                                                                           child: const Text(
//                                                                             'No',
//                                                                           ),
//                                                                         ),
//                                                                         TextButton(
//                                                                           onPressed: () async {
//                                                                             setState(() {
//                                                                               // Remove the category and its subcategories
//                                                                               String
//                                                                               categoryId = checkedCategoryItems[i];
//                                                                               checkedCategoryItemsName.removeAt(
//                                                                                 i,
//                                                                               );
//                                                                               checkedCategoryItems.removeAt(
//                                                                                 i,
//                                                                               );
//                                                                               selectedSubCategories.remove(
//                                                                                 categoryId,
//                                                                               );
//                                                                             });
//                                                                             Navigator.of(
//                                                                               context,
//                                                                             ).pop();
//                                                                           },
//                                                                           child: const Text(
//                                                                             'Yes',
//                                                                           ),
//                                                                         ),
//                                                                       ],
//                                                                     );
//                                                                   },
//                                                             );
//                                                           },
//                                                           child: Container(
//                                                             height: 35,
//                                                             width: 30,
//                                                             decoration: BoxDecoration(
//                                                               border: Border.all(
//                                                                 color:
//                                                                     Colors.grey,
//                                                                 width: 0,
//                                                               ),
//                                                               color: Colors
//                                                                   .grey
//                                                                   .shade100,
//                                                               borderRadius:
//                                                                   const BorderRadius.only(
//                                                                     topRight:
//                                                                         Radius.circular(
//                                                                           6,
//                                                                         ),
//                                                                     bottomRight:
//                                                                         Radius.circular(
//                                                                           6,
//                                                                         ),
//                                                                   ),
//                                                             ),
//                                                             child: const Icon(
//                                                               Icons.close,
//                                                               color: Colors.red,
//                                                             ),
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 );
//                                               },
//                                             ),
//                                           ),
//                                         ),
//                                 ),
//                                 ...checkedCategoryItems.map((categoryId) {
//                                   int index = checkedCategoryItems.indexOf(
//                                     categoryId,
//                                   );
//                                   String categoryName =
//                                       checkedCategoryItemsName[index];

//                                   return FutureBuilder(
//                                     future: HttpService.leadSubType(categoryId),
//                                     builder: (context, snapshot) {
//                                       if (snapshot.connectionState ==
//                                           ConnectionState.waiting) {
//                                         return const CircularProgressIndicator();
//                                       } else if (snapshot.hasError) {
//                                         return Text('Error: ${snapshot.error}');
//                                       } else {
//                                         LeadSubTypeModel? subTypeData =
//                                             snapshot.data;
//                                         if (subTypeData?.data?.isEmpty ??
//                                             true) {
//                                           return Container();
//                                         }

//                                         return Padding(
//                                           padding: const EdgeInsets.only(
//                                             top: 8.0,
//                                           ),
//                                           child: Column(
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.start,
//                                             children: [
//                                               const Text('Lead Sub Category'),
//                                               DropdownButtonFormField<String>(
//                                                 value:
//                                                     selectedSubCategories[categoryId],
//                                                 decoration: InputDecoration(
//                                                   border: OutlineInputBorder(
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                           5,
//                                                         ),
//                                                   ),
//                                                   contentPadding:
//                                                       const EdgeInsets.symmetric(
//                                                         horizontal: 10,
//                                                         vertical: 5,
//                                                       ),
//                                                 ),
//                                                 items: subTypeData!.data!.map((
//                                                   subCategory,
//                                                 ) {
//                                                   return DropdownMenuItem<
//                                                     String
//                                                   >(
//                                                     value: subCategory
//                                                         .leadSubCategoryId,
//                                                     child: Text(
//                                                       subCategory
//                                                               .leadSubCategory ??
//                                                           '',
//                                                     ),
//                                                   );
//                                                 }).toList(),
//                                                 onChanged: (String? newValue) {
//                                                   setState(() {
//                                                     selectedSubCategories[categoryId] =
//                                                         newValue;
//                                                   });
//                                                 },
//                                                 hint: const Text(
//                                                   'Select Subcategory',
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         );
//                                       }
//                                     },
//                                   );
//                                 }),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 13),
//                       Column(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text('Lead Status'),
//                           const SizedBox(height: 10),
//                           InkWell(
//                             onTap: () {
//                               showDialog(
//                                 context: context,
//                                 builder: (BuildContext context) {
//                                   return AlertDialog(
//                                     scrollable: true,
//                                     title: const Text('Lead Status'),
//                                     content: SizedBox(
//                                       height:
//                                           MediaQuery.of(context).size.height *
//                                           .32,
//                                       width:
//                                           MediaQuery.of(context).size.height *
//                                           .8,
//                                       child: ListView.builder(
//                                         shrinkWrap: true,
//                                         itemCount: commonDetails!
//                                             .data
//                                             .callResult
//                                             .length,
//                                         itemBuilder: (context, ind) {
//                                           return CheckboxListTile(
//                                             title: SizedBox(
//                                               width: 200,
//                                               child: Text(
//                                                 commonDetails!
//                                                     .data
//                                                     .callResult[ind]
//                                                     .callResult
//                                                     .toString(),
//                                                 style: const TextStyle(
//                                                   color: Colors.black,
//                                                   fontWeight: FontWeight.w400,
//                                                   fontSize: 14,
//                                                 ),
//                                               ),
//                                             ),
//                                             value:
//                                                 checkedCallResultItems.contains(
//                                                   commonDetails!
//                                                       .data
//                                                       .callResult[ind]
//                                                       .callResultId
//                                                       .toString(),
//                                                 )
//                                                 ? true
//                                                 : false,
//                                             onChanged: (bool? value) {
//                                               if (value == true) {
//                                                 setState(() {
//                                                   checkedCallResultItems.add(
//                                                     commonDetails!
//                                                         .data
//                                                         .callResult[ind]
//                                                         .callResultId
//                                                         .toString(),
//                                                   );
//                                                   checkedCallResultItemsName
//                                                       .add(
//                                                         commonDetails!
//                                                             .data
//                                                             .callResult[ind]
//                                                             .callResult
//                                                             .toString(),
//                                                       );

//                                                   Navigator.pop(context, true);
//                                                 });
//                                               } else {
//                                                 setState(() {
//                                                   checkedCallResultItems.remove(
//                                                     commonDetails!
//                                                         .data
//                                                         .callResult[ind]
//                                                         .callResultId
//                                                         .toString(),
//                                                   );
//                                                   checkedCallResultItemsName
//                                                       .remove(
//                                                         commonDetails!
//                                                             .data
//                                                             .callResult[ind]
//                                                             .callResult
//                                                             .toString(),
//                                                       );

//                                                   Navigator.pop(context, true);
//                                                 });
//                                               }
//                                             },
//                                             controlAffinity:
//                                                 ListTileControlAffinity.leading,
//                                           );
//                                         },
//                                       ),
//                                     ),
//                                   );
//                                 },
//                               );
//                             },
//                             child: Container(
//                               width: MediaQuery.of(context).size.width * 1,
//                               height: 50,
//                               decoration: BoxDecoration(
//                                 border: Border.all(),
//                                 borderRadius: BorderRadius.circular(5),
//                               ),
//                               child: checkedCallResultItems.isEmpty
//                                   ? const Padding(
//                                       padding: EdgeInsets.only(
//                                         left: 10,
//                                         top: 15,
//                                         bottom: 10,
//                                       ),
//                                       child: Text('Lead Status'),
//                                     )
//                                   : Padding(
//                                       padding: const EdgeInsets.only(right: 40),
//                                       child: SizedBox(
//                                         height: 35,
//                                         child: ListView.builder(
//                                           scrollDirection: Axis.horizontal,
//                                           itemCount:
//                                               checkedCallResultItemsName.length,
//                                           itemBuilder: (context, i) {
//                                             return Padding(
//                                               padding: const EdgeInsets.only(
//                                                 left: 5,
//                                                 right: 5,
//                                               ),
//                                               child: InkWell(
//                                                 onTap: () {
//                                                   setState(() {});
//                                                 },
//                                                 child: Row(
//                                                   children: [
//                                                     Container(
//                                                       height: 35,
//                                                       decoration: BoxDecoration(
//                                                         border: Border.all(
//                                                           color: Colors.grey,
//                                                           width: 0,
//                                                         ),
//                                                         color: Colors.white,
//                                                         borderRadius:
//                                                             const BorderRadius.only(
//                                                               topLeft:
//                                                                   Radius.circular(
//                                                                     6,
//                                                                   ),
//                                                               bottomLeft:
//                                                                   Radius.circular(
//                                                                     6,
//                                                                   ),
//                                                             ),
//                                                       ),
//                                                       child: Center(
//                                                         child: Row(
//                                                           mainAxisAlignment:
//                                                               MainAxisAlignment
//                                                                   .center,
//                                                           children: [
//                                                             Padding(
//                                                               padding:
//                                                                   const EdgeInsets.all(
//                                                                     10,
//                                                                   ),
//                                                               child: Text(
//                                                                 checkedCallResultItemsName[i],
//                                                                 style: const TextStyle(
//                                                                   color: Colors
//                                                                       .black,
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     InkWell(
//                                                       onTap: () {
//                                                         showDialog(
//                                                           context: context,
//                                                           builder: (BuildContext context) {
//                                                             return AlertDialog(
//                                                               title: const Text(
//                                                                 'Please Confirm',
//                                                               ),
//                                                               content: const Text(
//                                                                 'Are you sure to Remove this Number?',
//                                                               ),
//                                                               actions: [
//                                                                 TextButton(
//                                                                   onPressed: () {
//                                                                     Navigator.of(
//                                                                       context,
//                                                                     ).pop();
//                                                                   },
//                                                                   child:
//                                                                       const Text(
//                                                                         'No',
//                                                                       ),
//                                                                 ),
//                                                                 TextButton(
//                                                                   onPressed: () async {
//                                                                     setState(() {
//                                                                       checkedCallResultItemsName
//                                                                           .remove(
//                                                                             checkedCallResultItemsName[i],
//                                                                           );
//                                                                       checkedCallResultItems
//                                                                           .remove(
//                                                                             checkedCallResultItems[i],
//                                                                           );
//                                                                     });
//                                                                     Navigator.of(
//                                                                       context,
//                                                                     ).pop();
//                                                                   },
//                                                                   child:
//                                                                       const Text(
//                                                                         'Yes',
//                                                                       ),
//                                                                 ),
//                                                               ],
//                                                             );
//                                                           },
//                                                         );
//                                                       },
//                                                       child: Container(
//                                                         height: 35,
//                                                         width: 30,
//                                                         decoration: BoxDecoration(
//                                                           border: Border.all(
//                                                             color: Colors.grey,
//                                                             width: 0,
//                                                           ),
//                                                           color: Colors
//                                                               .grey
//                                                               .shade100,
//                                                           borderRadius:
//                                                               const BorderRadius.only(
//                                                                 topRight:
//                                                                     Radius.circular(
//                                                                       6,
//                                                                     ),
//                                                                 bottomRight:
//                                                                     Radius.circular(
//                                                                       6,
//                                                                     ),
//                                                               ),
//                                                         ),
//                                                         child: const Icon(
//                                                           Icons.close,
//                                                           color: Colors.red,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             );
//                                           },
//                                         ),
//                                       ),
//                                     ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 13),
//                       Column(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text('Priority'),
//                           const SizedBox(height: 10),
//                           InkWell(
//                             onTap: () {
//                               showDialog(
//                                 context: context,
//                                 builder: (BuildContext context) {
//                                   return AlertDialog(
//                                     scrollable: true,
//                                     title: const Text('Priority'),
//                                     content: SizedBox(
//                                       height:
//                                           MediaQuery.of(context).size.height *
//                                           .3,
//                                       width:
//                                           MediaQuery.of(context).size.height *
//                                           .8,
//                                       child: ListView.builder(
//                                         shrinkWrap: true,
//                                         itemCount:
//                                             commonDetails!.data.priority.length,
//                                         itemBuilder: (context, ind) {
//                                           return CheckboxListTile(
//                                             title: SizedBox(
//                                               width: 200,
//                                               child: Text(
//                                                 commonDetails!
//                                                     .data
//                                                     .priority[ind]
//                                                     .priority
//                                                     .toString(),
//                                                 style: const TextStyle(
//                                                   color: Colors.black,
//                                                   fontWeight: FontWeight.w400,
//                                                   fontSize: 14,
//                                                 ),
//                                               ),
//                                             ),
//                                             value:
//                                                 checkedPriorityItems.contains(
//                                                   commonDetails!
//                                                       .data
//                                                       .priority[ind]
//                                                       .priorityId
//                                                       .toString(),
//                                                 )
//                                                 ? true
//                                                 : false,
//                                             onChanged: (bool? value) {
//                                               if (value == true) {
//                                                 setState(() {
//                                                   checkedPriorityItems.add(
//                                                     commonDetails!
//                                                         .data
//                                                         .priority[ind]
//                                                         .priorityId
//                                                         .toString(),
//                                                   );
//                                                   checkedPriorityItemsName.add(
//                                                     commonDetails!
//                                                         .data
//                                                         .priority[ind]
//                                                         .priority
//                                                         .toString(),
//                                                   );
//                                                   Navigator.pop(context, true);
//                                                 });
//                                               } else {
//                                                 setState(() {
//                                                   checkedPriorityItems.remove(
//                                                     commonDetails!
//                                                         .data
//                                                         .priority[ind]
//                                                         .priorityId
//                                                         .toString(),
//                                                   );
//                                                   checkedPriorityItemsName
//                                                       .remove(
//                                                         commonDetails!
//                                                             .data
//                                                             .priority[ind]
//                                                             .priority
//                                                             .toString(),
//                                                       );

//                                                   Navigator.pop(context, true);
//                                                 });
//                                               }
//                                             },
//                                             controlAffinity:
//                                                 ListTileControlAffinity.leading,
//                                           );
//                                         },
//                                       ),
//                                     ),
//                                   );
//                                 },
//                               );
//                             },
//                             child: Container(
//                               width: MediaQuery.of(context).size.width * 1,
//                               height: 50,
//                               decoration: BoxDecoration(
//                                 border: Border.all(),
//                                 borderRadius: BorderRadius.circular(5),
//                               ),
//                               child: checkedPriorityItems.isEmpty
//                                   ? const Padding(
//                                       padding: EdgeInsets.only(
//                                         left: 10,
//                                         top: 15,
//                                         bottom: 10,
//                                       ),
//                                       child: Text('Priority'),
//                                     )
//                                   : Padding(
//                                       padding: const EdgeInsets.only(right: 40),
//                                       child: SizedBox(
//                                         height: 35,
//                                         child: ListView.builder(
//                                           scrollDirection: Axis.horizontal,
//                                           itemCount:
//                                               checkedPriorityItemsName.length,
//                                           itemBuilder: (context, i) {
//                                             return Padding(
//                                               padding: const EdgeInsets.only(
//                                                 left: 5,
//                                                 right: 5,
//                                               ),
//                                               child: InkWell(
//                                                 onTap: () {
//                                                   setState(() {});
//                                                 },
//                                                 child: Row(
//                                                   children: [
//                                                     Container(
//                                                       height: 35,
//                                                       decoration: BoxDecoration(
//                                                         border: Border.all(
//                                                           color: Colors.grey,
//                                                           width: 0,
//                                                         ),
//                                                         color: Colors.white,
//                                                         borderRadius:
//                                                             const BorderRadius.only(
//                                                               topLeft:
//                                                                   Radius.circular(
//                                                                     6,
//                                                                   ),
//                                                               bottomLeft:
//                                                                   Radius.circular(
//                                                                     6,
//                                                                   ),
//                                                             ),
//                                                       ),
//                                                       child: Center(
//                                                         child: Row(
//                                                           mainAxisAlignment:
//                                                               MainAxisAlignment
//                                                                   .center,
//                                                           children: [
//                                                             Padding(
//                                                               padding:
//                                                                   const EdgeInsets.all(
//                                                                     10,
//                                                                   ),
//                                                               child: Text(
//                                                                 checkedPriorityItemsName[i],
//                                                                 style: const TextStyle(
//                                                                   color: Colors
//                                                                       .black,
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     InkWell(
//                                                       onTap: () {
//                                                         showDialog(
//                                                           context: context,
//                                                           builder: (BuildContext context) {
//                                                             return AlertDialog(
//                                                               title: const Text(
//                                                                 'Please Confirm',
//                                                               ),
//                                                               content: const Text(
//                                                                 'Are you sure to Remove this Number?',
//                                                               ),
//                                                               actions: [
//                                                                 TextButton(
//                                                                   onPressed: () {
//                                                                     Navigator.of(
//                                                                       context,
//                                                                     ).pop();
//                                                                   },
//                                                                   child:
//                                                                       const Text(
//                                                                         'No',
//                                                                       ),
//                                                                 ),
//                                                                 TextButton(
//                                                                   onPressed: () async {
//                                                                     setState(() {
//                                                                       checkedPriorityItemsName
//                                                                           .remove(
//                                                                             checkedPriorityItemsName[i],
//                                                                           );
//                                                                       checkedPriorityItems
//                                                                           .remove(
//                                                                             checkedPriorityItems[i],
//                                                                           );
//                                                                     });

//                                                                     Navigator.of(
//                                                                       context,
//                                                                     ).pop();
//                                                                   },
//                                                                   child:
//                                                                       const Text(
//                                                                         'Yes',
//                                                                       ),
//                                                                 ),
//                                                               ],
//                                                             );
//                                                           },
//                                                         );
//                                                       },
//                                                       child: Container(
//                                                         height: 35,
//                                                         width: 30,
//                                                         decoration: BoxDecoration(
//                                                           border: Border.all(
//                                                             color: Colors.grey,
//                                                             width: 0,
//                                                           ),
//                                                           color: Colors
//                                                               .grey
//                                                               .shade100,
//                                                           borderRadius:
//                                                               const BorderRadius.only(
//                                                                 topRight:
//                                                                     Radius.circular(
//                                                                       6,
//                                                                     ),
//                                                                 bottomRight:
//                                                                     Radius.circular(
//                                                                       6,
//                                                                     ),
//                                                               ),
//                                                         ),
//                                                         child: const Icon(
//                                                           Icons.close,
//                                                           color: Colors.red,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             );
//                                           },
//                                         ),
//                                       ),
//                                     ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 13),
//                       Column(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text('Assigned Staff'),
//                           const SizedBox(height: 10),
//                           InkWell(
//                             onTap: () {
//                               showDialog(
//                                 context: context,
//                                 builder: (BuildContext context) {
//                                   return AlertDialog(
//                                     scrollable: true,
//                                     title: const Text('Assign Staff'),
//                                     content: SizedBox(
//                                       height:
//                                           MediaQuery.of(context).size.height *
//                                           .32,
//                                       width:
//                                           MediaQuery.of(context).size.height *
//                                           .8,
//                                       child: ListView.builder(
//                                         shrinkWrap: true,
//                                         itemCount:
//                                             commonDetails!.data.staff.length,
//                                         itemBuilder: (context, ind) {
//                                           return CheckboxListTile(
//                                             title: SizedBox(
//                                               width: 200,
//                                               child: Text(
//                                                 commonDetails!
//                                                     .data
//                                                     .staff[ind]
//                                                     .staffName
//                                                     .toString(),
//                                                 style: const TextStyle(
//                                                   color: Colors.black,
//                                                   fontWeight: FontWeight.w400,
//                                                   fontSize: 14,
//                                                 ),
//                                               ),
//                                             ),
//                                             value:
//                                                 checkedAssignedStaffItems
//                                                     .contains(
//                                                       commonDetails!
//                                                           .data
//                                                           .staff[ind]
//                                                           .userId
//                                                           .toString(),
//                                                     )
//                                                 ? true
//                                                 : false,
//                                             onChanged: (bool? value) {
//                                               if (value == true) {
//                                                 setState(() {
//                                                   checkedAssignedStaffItems.add(
//                                                     commonDetails!
//                                                         .data
//                                                         .staff[ind]
//                                                         .userId
//                                                         .toString(),
//                                                   );
//                                                   checkedAssignedStaffItemsName
//                                                       .add(
//                                                         commonDetails!
//                                                             .data
//                                                             .staff[ind]
//                                                             .staffName
//                                                             .toString(),
//                                                       );

//                                                   Navigator.pop(context, true);
//                                                 });
//                                               } else {
//                                                 setState(() {
//                                                   checkedAssignedStaffItems
//                                                       .remove(
//                                                         commonDetails!
//                                                             .data
//                                                             .staff[ind]
//                                                             .userId
//                                                             .toString(),
//                                                       );
//                                                   checkedAssignedStaffItemsName
//                                                       .remove(
//                                                         commonDetails!
//                                                             .data
//                                                             .staff[ind]
//                                                             .staffName
//                                                             .toString(),
//                                                       );

//                                                   Navigator.pop(context, true);
//                                                 });
//                                               }
//                                             },
//                                             controlAffinity:
//                                                 ListTileControlAffinity.leading,
//                                           );
//                                         },
//                                       ),
//                                     ),
//                                   );
//                                 },
//                               );
//                             },
//                             child: Container(
//                               width: MediaQuery.of(context).size.width * 1,
//                               height: 50,
//                               decoration: BoxDecoration(
//                                 border: Border.all(),
//                                 borderRadius: BorderRadius.circular(5),
//                               ),
//                               child: checkedAssignedStaffItems.isEmpty
//                                   ? const Padding(
//                                       padding: EdgeInsets.only(
//                                         left: 10,
//                                         top: 15,
//                                         bottom: 10,
//                                       ),
//                                       child: Text('Assigned Staff'),
//                                     )
//                                   : Padding(
//                                       padding: const EdgeInsets.only(right: 40),
//                                       child: SizedBox(
//                                         height: 35,
//                                         child: ListView.builder(
//                                           scrollDirection: Axis.horizontal,
//                                           itemCount:
//                                               checkedAssignedStaffItemsName
//                                                   .length,
//                                           itemBuilder: (context, i) {
//                                             return Padding(
//                                               padding: const EdgeInsets.only(
//                                                 left: 5,
//                                                 right: 5,
//                                               ),
//                                               child: InkWell(
//                                                 onTap: () {
//                                                   setState(() {});
//                                                 },
//                                                 child: Row(
//                                                   children: [
//                                                     Container(
//                                                       height: 35,
//                                                       decoration: BoxDecoration(
//                                                         border: Border.all(
//                                                           color: Colors.grey,
//                                                           width: 0,
//                                                         ),
//                                                         color: Colors.white,
//                                                         borderRadius:
//                                                             const BorderRadius.only(
//                                                               topLeft:
//                                                                   Radius.circular(
//                                                                     6,
//                                                                   ),
//                                                               bottomLeft:
//                                                                   Radius.circular(
//                                                                     6,
//                                                                   ),
//                                                             ),
//                                                       ),
//                                                       child: Center(
//                                                         child: Row(
//                                                           mainAxisAlignment:
//                                                               MainAxisAlignment
//                                                                   .center,
//                                                           children: [
//                                                             Padding(
//                                                               padding:
//                                                                   const EdgeInsets.all(
//                                                                     10,
//                                                                   ),
//                                                               child: Text(
//                                                                 checkedAssignedStaffItemsName[i],
//                                                                 style: const TextStyle(
//                                                                   color: Colors
//                                                                       .black,
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     InkWell(
//                                                       onTap: () {
//                                                         showDialog(
//                                                           context: context,
//                                                           builder: (BuildContext context) {
//                                                             return AlertDialog(
//                                                               title: const Text(
//                                                                 'Please Confirm',
//                                                               ),
//                                                               content: const Text(
//                                                                 'Are you sure to Remove this Number?',
//                                                               ),
//                                                               actions: [
//                                                                 TextButton(
//                                                                   onPressed: () {
//                                                                     Navigator.of(
//                                                                       context,
//                                                                     ).pop();
//                                                                   },
//                                                                   child:
//                                                                       const Text(
//                                                                         'No',
//                                                                       ),
//                                                                 ),
//                                                                 TextButton(
//                                                                   onPressed: () async {
//                                                                     setState(() {
//                                                                       checkedAssignedStaffItemsName
//                                                                           .remove(
//                                                                             checkedAssignedStaffItemsName[i],
//                                                                           );
//                                                                       checkedAssignedStaffItems
//                                                                           .remove(
//                                                                             checkedAssignedStaffItems[i],
//                                                                           );
//                                                                     });
//                                                                     Navigator.of(
//                                                                       context,
//                                                                     ).pop();
//                                                                   },
//                                                                   child:
//                                                                       const Text(
//                                                                         'Yes',
//                                                                       ),
//                                                                 ),
//                                                               ],
//                                                             );
//                                                           },
//                                                         );
//                                                       },
//                                                       child: Container(
//                                                         height: 35,
//                                                         width: 30,
//                                                         decoration: BoxDecoration(
//                                                           border: Border.all(
//                                                             color: Colors.grey,
//                                                             width: 0,
//                                                           ),
//                                                           color: Colors
//                                                               .grey
//                                                               .shade100,
//                                                           borderRadius:
//                                                               const BorderRadius.only(
//                                                                 topRight:
//                                                                     Radius.circular(
//                                                                       6,
//                                                                     ),
//                                                                 bottomRight:
//                                                                     Radius.circular(
//                                                                       6,
//                                                                     ),
//                                                               ),
//                                                         ),
//                                                         child: const Icon(
//                                                           Icons.close,
//                                                           color: Colors.red,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             );
//                                           },
//                                         ),
//                                       ),
//                                     ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 13),
//                       Column(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text('Created By'),
//                           const SizedBox(height: 10),
//                           InkWell(
//                             onTap: () {
//                               showDialog(
//                                 context: context,
//                                 builder: (BuildContext context) {
//                                   return AlertDialog(
//                                     scrollable: true,
//                                     title: const Text('Created By'),
//                                     content: SizedBox(
//                                       height:
//                                           MediaQuery.of(context).size.height *
//                                           .32,
//                                       width:
//                                           MediaQuery.of(context).size.height *
//                                           .8,
//                                       child: ListView.builder(
//                                         shrinkWrap: true,
//                                         itemCount: commonDetails!
//                                             .data
//                                             .transferStaffs
//                                             .length,
//                                         itemBuilder: (context, ind) {
//                                           return CheckboxListTile(
//                                             title: SizedBox(
//                                               width: 200,
//                                               child: Text(
//                                                 commonDetails!
//                                                     .data
//                                                     .transferStaffs[ind]
//                                                     .tranStaffName
//                                                     .toString(),
//                                                 style: const TextStyle(
//                                                   color: Colors.black,
//                                                   fontWeight: FontWeight.w400,
//                                                   fontSize: 14,
//                                                 ),
//                                               ),
//                                             ),
//                                             value:
//                                                 checkedCreatedStaffItems
//                                                     .contains(
//                                                       commonDetails!
//                                                           .data
//                                                           .transferStaffs[ind]
//                                                           .tranStaffId
//                                                           .toString(),
//                                                     )
//                                                 ? true
//                                                 : false,
//                                             onChanged: (bool? value) {
//                                               if (value == true) {
//                                                 setState(() {
//                                                   checkedCreatedStaffItems.add(
//                                                     commonDetails!
//                                                         .data
//                                                         .transferStaffs[ind]
//                                                         .tranStaffId
//                                                         .toString(),
//                                                   );
//                                                   checkedCreatedStaffItemsName
//                                                       .add(
//                                                         commonDetails!
//                                                             .data
//                                                             .transferStaffs[ind]
//                                                             .tranStaffName
//                                                             .toString(),
//                                                       );

//                                                   Navigator.pop(context, true);
//                                                 });
//                                               } else {
//                                                 setState(() {
//                                                   checkedCreatedStaffItems
//                                                       .remove(
//                                                         commonDetails!
//                                                             .data
//                                                             .transferStaffs[ind]
//                                                             .tranStaffId
//                                                             .toString(),
//                                                       );
//                                                   checkedCreatedStaffItemsName
//                                                       .remove(
//                                                         commonDetails!
//                                                             .data
//                                                             .transferStaffs[ind]
//                                                             .tranStaffName
//                                                             .toString(),
//                                                       );

//                                                   Navigator.pop(context, true);
//                                                 });
//                                               }
//                                             },
//                                             controlAffinity:
//                                                 ListTileControlAffinity.leading,
//                                           );
//                                         },
//                                       ),
//                                     ),
//                                   );
//                                 },
//                               );
//                             },
//                             child: Container(
//                               width: MediaQuery.of(context).size.width * 1,
//                               height: 50,
//                               decoration: BoxDecoration(
//                                 border: Border.all(),
//                                 borderRadius: BorderRadius.circular(5),
//                               ),
//                               child: checkedCreatedStaffItems.isEmpty
//                                   ? const Padding(
//                                       padding: EdgeInsets.only(
//                                         left: 10,
//                                         top: 15,
//                                         bottom: 10,
//                                       ),
//                                       child: Text('Created By'),
//                                     )
//                                   : Padding(
//                                       padding: const EdgeInsets.only(right: 40),
//                                       child: SizedBox(
//                                         height: 35,
//                                         child: ListView.builder(
//                                           scrollDirection: Axis.horizontal,
//                                           itemCount:
//                                               checkedCreatedStaffItemsName
//                                                   .length,
//                                           itemBuilder: (context, i) {
//                                             return Padding(
//                                               padding: const EdgeInsets.only(
//                                                 left: 5,
//                                                 right: 5,
//                                               ),
//                                               child: InkWell(
//                                                 onTap: () {
//                                                   setState(() {});
//                                                 },
//                                                 child: Row(
//                                                   children: [
//                                                     Container(
//                                                       height: 35,
//                                                       decoration: BoxDecoration(
//                                                         border: Border.all(
//                                                           color: Colors.grey,
//                                                           width: 0,
//                                                         ),
//                                                         color: Colors.white,
//                                                         borderRadius:
//                                                             const BorderRadius.only(
//                                                               topLeft:
//                                                                   Radius.circular(
//                                                                     6,
//                                                                   ),
//                                                               bottomLeft:
//                                                                   Radius.circular(
//                                                                     6,
//                                                                   ),
//                                                             ),
//                                                       ),
//                                                       child: Center(
//                                                         child: Row(
//                                                           mainAxisAlignment:
//                                                               MainAxisAlignment
//                                                                   .center,
//                                                           children: [
//                                                             Padding(
//                                                               padding:
//                                                                   const EdgeInsets.all(
//                                                                     10,
//                                                                   ),
//                                                               child: Text(
//                                                                 checkedCreatedStaffItemsName[i],
//                                                                 style: const TextStyle(
//                                                                   color: Colors
//                                                                       .black,
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     InkWell(
//                                                       onTap: () {
//                                                         showDialog(
//                                                           context: context,
//                                                           builder: (BuildContext context) {
//                                                             return AlertDialog(
//                                                               title: const Text(
//                                                                 'Please Confirm',
//                                                               ),
//                                                               content: const Text(
//                                                                 'Are you sure to Remove this Number?',
//                                                               ),
//                                                               actions: [
//                                                                 TextButton(
//                                                                   onPressed: () {
//                                                                     Navigator.of(
//                                                                       context,
//                                                                     ).pop();
//                                                                   },
//                                                                   child:
//                                                                       const Text(
//                                                                         'No',
//                                                                       ),
//                                                                 ),
//                                                                 TextButton(
//                                                                   onPressed: () async {
//                                                                     setState(() {
//                                                                       checkedCreatedStaffItemsName
//                                                                           .remove(
//                                                                             checkedCreatedStaffItemsName[i],
//                                                                           );
//                                                                       checkedCreatedStaffItems
//                                                                           .remove(
//                                                                             checkedCreatedStaffItems[i],
//                                                                           );
//                                                                     });
//                                                                     Navigator.of(
//                                                                       context,
//                                                                     ).pop();
//                                                                   },
//                                                                   child:
//                                                                       const Text(
//                                                                         'Yes',
//                                                                       ),
//                                                                 ),
//                                                               ],
//                                                             );
//                                                           },
//                                                         );
//                                                       },
//                                                       child: Container(
//                                                         height: 35,
//                                                         width: 30,
//                                                         decoration: BoxDecoration(
//                                                           border: Border.all(
//                                                             color: Colors.grey,
//                                                             width: 0,
//                                                           ),
//                                                           color: Colors
//                                                               .grey
//                                                               .shade100,
//                                                           borderRadius:
//                                                               const BorderRadius.only(
//                                                                 topRight:
//                                                                     Radius.circular(
//                                                                       6,
//                                                                     ),
//                                                                 bottomRight:
//                                                                     Radius.circular(
//                                                                       6,
//                                                                     ),
//                                                               ),
//                                                         ),
//                                                         child: const Icon(
//                                                           Icons.close,
//                                                           color: Colors.red,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             );
//                                           },
//                                         ),
//                                       ),
//                                     ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 13),
//                       Column(
//                         mainAxisAlignment: MainAxisAlignment.start,
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           const Text('Lead Source'),
//                           const SizedBox(height: 10),
//                           InkWell(
//                             onTap: () {
//                               showDialog(
//                                 context: context,
//                                 builder: (BuildContext context) {
//                                   return AlertDialog(
//                                     scrollable: true,
//                                     title: const Text('Lead Source'),
//                                     content: SizedBox(
//                                       height:
//                                           MediaQuery.of(context).size.height *
//                                           .32,
//                                       width:
//                                           MediaQuery.of(context).size.height *
//                                           .8,
//                                       child: ListView.builder(
//                                         shrinkWrap: true,
//                                         itemCount: commonDetails!
//                                             .data
//                                             .leadSource
//                                             .length,
//                                         itemBuilder: (context, ind) {
//                                           return CheckboxListTile(
//                                             title: SizedBox(
//                                               width: 200,
//                                               child: Text(
//                                                 commonDetails!
//                                                     .data
//                                                     .leadSource[ind]
//                                                     .leadSource
//                                                     .toString(),
//                                                 style: const TextStyle(
//                                                   color: Colors.black,
//                                                   fontWeight: FontWeight.w400,
//                                                   fontSize: 14,
//                                                 ),
//                                               ),
//                                             ),
//                                             value:
//                                                 checkedCallResultItems.contains(
//                                                   commonDetails!
//                                                       .data
//                                                       .leadSource[ind]
//                                                       .leadSourceId
//                                                       .toString(),
//                                                 )
//                                                 ? true
//                                                 : false,
//                                             onChanged: (bool? value) {
//                                               if (value == true) {
//                                                 setState(() {
//                                                   checkedLeadSource.add(
//                                                     commonDetails!
//                                                         .data
//                                                         .leadSource[ind]
//                                                         .leadSourceId
//                                                         .toString(),
//                                                   );
//                                                   checkedLeadSourceName.add(
//                                                     commonDetails!
//                                                         .data
//                                                         .leadSource[ind]
//                                                         .leadSource
//                                                         .toString(),
//                                                   );

//                                                   Navigator.pop(context, true);
//                                                 });
//                                               } else {
//                                                 setState(() {
//                                                   checkedLeadSource.remove(
//                                                     commonDetails!
//                                                         .data
//                                                         .leadSource[ind]
//                                                         .leadSource
//                                                         .toString(),
//                                                   );
//                                                   checkedLeadSourceName.remove(
//                                                     commonDetails!
//                                                         .data
//                                                         .leadSource[ind]
//                                                         .leadSourceId
//                                                         .toString(),
//                                                   );

//                                                   Navigator.pop(context, true);
//                                                 });
//                                               }
//                                             },
//                                             controlAffinity:
//                                                 ListTileControlAffinity.leading,
//                                           );
//                                         },
//                                       ),
//                                     ),
//                                   );
//                                 },
//                               );
//                             },
//                             child: Container(
//                               width: MediaQuery.of(context).size.width * 1,
//                               height: 50,
//                               decoration: BoxDecoration(
//                                 border: Border.all(),
//                                 borderRadius: BorderRadius.circular(5),
//                               ),
//                               child: checkedLeadSource.isEmpty
//                                   ? const Padding(
//                                       padding: EdgeInsets.only(
//                                         left: 10,
//                                         top: 15,
//                                         bottom: 10,
//                                       ),
//                                       child: Text('Lead Source'),
//                                     )
//                                   : Padding(
//                                       padding: const EdgeInsets.only(right: 40),
//                                       child: SizedBox(
//                                         height: 35,
//                                         child: ListView.builder(
//                                           scrollDirection: Axis.horizontal,
//                                           itemCount:
//                                               checkedLeadSourceName.length,
//                                           itemBuilder: (context, i) {
//                                             return Padding(
//                                               padding: const EdgeInsets.only(
//                                                 left: 5,
//                                                 right: 5,
//                                               ),
//                                               child: InkWell(
//                                                 onTap: () {
//                                                   setState(() {});
//                                                 },
//                                                 child: Row(
//                                                   children: [
//                                                     Container(
//                                                       height: 35,
//                                                       decoration: BoxDecoration(
//                                                         border: Border.all(
//                                                           color: Colors.grey,
//                                                           width: 0,
//                                                         ),
//                                                         color: Colors.white,
//                                                         borderRadius:
//                                                             const BorderRadius.only(
//                                                               topLeft:
//                                                                   Radius.circular(
//                                                                     6,
//                                                                   ),
//                                                               bottomLeft:
//                                                                   Radius.circular(
//                                                                     6,
//                                                                   ),
//                                                             ),
//                                                       ),
//                                                       child: Center(
//                                                         child: Row(
//                                                           mainAxisAlignment:
//                                                               MainAxisAlignment
//                                                                   .center,
//                                                           children: [
//                                                             Padding(
//                                                               padding:
//                                                                   const EdgeInsets.all(
//                                                                     10,
//                                                                   ),
//                                                               child: Text(
//                                                                 checkedLeadSourceName[i],
//                                                                 style: const TextStyle(
//                                                                   color: Colors
//                                                                       .black,
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ],
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     InkWell(
//                                                       onTap: () {
//                                                         showDialog(
//                                                           context: context,
//                                                           builder: (BuildContext context) {
//                                                             return AlertDialog(
//                                                               title: const Text(
//                                                                 'Please Confirm',
//                                                               ),
//                                                               content: const Text(
//                                                                 'Are you sure to Remove this Number?',
//                                                               ),
//                                                               actions: [
//                                                                 TextButton(
//                                                                   onPressed: () {
//                                                                     Navigator.of(
//                                                                       context,
//                                                                     ).pop();
//                                                                   },
//                                                                   child:
//                                                                       const Text(
//                                                                         'No',
//                                                                       ),
//                                                                 ),
//                                                                 TextButton(
//                                                                   onPressed: () async {
//                                                                     setState(() {
//                                                                       checkedLeadSourceName
//                                                                           .remove(
//                                                                             checkedLeadSourceName[i],
//                                                                           );
//                                                                       checkedLeadSource
//                                                                           .remove(
//                                                                             checkedLeadSource[i],
//                                                                           );
//                                                                     });
//                                                                     Navigator.of(
//                                                                       context,
//                                                                     ).pop();
//                                                                   },
//                                                                   child:
//                                                                       const Text(
//                                                                         'Yes',
//                                                                       ),
//                                                                 ),
//                                                               ],
//                                                             );
//                                                           },
//                                                         );
//                                                       },
//                                                       child: Container(
//                                                         height: 35,
//                                                         width: 30,
//                                                         decoration: BoxDecoration(
//                                                           border: Border.all(
//                                                             color: Colors.grey,
//                                                             width: 0,
//                                                           ),
//                                                           color: Colors
//                                                               .grey
//                                                               .shade100,
//                                                           borderRadius:
//                                                               const BorderRadius.only(
//                                                                 topRight:
//                                                                     Radius.circular(
//                                                                       6,
//                                                                     ),
//                                                                 bottomRight:
//                                                                     Radius.circular(
//                                                                       6,
//                                                                     ),
//                                                               ),
//                                                         ),
//                                                         child: const Icon(
//                                                           Icons.close,
//                                                           color: Colors.red,
//                                                         ),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             );
//                                           },
//                                         ),
//                                       ),
//                                     ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 13),
//                       Container(
//                         height: 40,
//                         width: double.maxFinite,
//                         decoration: const BoxDecoration(
//                           color: AppColors.buttonPrimaryBg,
//                           borderRadius: BorderRadius.all(Radius.circular(8)),
//                         ),
//                         child: RawMaterialButton(
//                           onPressed: () {
//                             setState(() {
//                               items.clear();
//                               page = 1;
//                               getData();
//                               Navigator.pop(context);
//                             });
//                           },
//                           child: const Center(
//                             child: Text(
//                               'Continue',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }

//   Widget _buildLoaderListItem() {
//     return Shimmer.fromColors(
//       enabled: true,
//       baseColor: Colors.grey.shade300,
//       highlightColor: Colors.grey.shade100,
//       child: SingleChildScrollView(
//         physics: const NeverScrollableScrollPhysics(),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           mainAxisSize: MainAxisSize.max,
//           children: [
//             const SizedBox(height: 10),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Container(
//                     width: double.infinity,
//                     height: 12.0,
//                     color: Colors.white,
//                   ),
//                   const SizedBox(height: 8.0),
//                   Container(
//                     width: double.infinity,
//                     height: 12.0,
//                     color: Colors.white,
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 16.0),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               child: Row(
//                 mainAxisSize: MainAxisSize.max,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Container(
//                     width: 96.0,
//                     height: 72.0,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(12.0),
//                       color: Colors.white,
//                     ),
//                   ),
//                   const SizedBox(width: 12.0),
//                   Expanded(
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Container(
//                           width: double.infinity,
//                           height: 10.0,
//                           color: Colors.white,
//                           margin: const EdgeInsets.only(bottom: 8.0),
//                         ),
//                         Container(
//                           width: double.infinity,
//                           height: 10.0,
//                           color: Colors.white,
//                           margin: const EdgeInsets.only(bottom: 8.0),
//                         ),
//                         Container(
//                           width: 100.0,
//                           height: 10.0,
//                           color: Colors.white,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 16.0),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Container(
//                     width: double.infinity,
//                     height: 12.0,
//                     color: Colors.white,
//                   ),
//                   const SizedBox(height: 8.0),
//                   Container(
//                     width: double.infinity,
//                     height: 12.0,
//                     color: Colors.white,
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 16.0),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               child: Row(
//                 mainAxisSize: MainAxisSize.max,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Container(
//                     width: 96.0,
//                     height: 72.0,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(12.0),
//                       color: Colors.white,
//                     ),
//                   ),
//                   const SizedBox(width: 12.0),
//                   Expanded(
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Container(
//                           width: 200,
//                           height: 10.0,
//                           color: Colors.white,
//                           margin: const EdgeInsets.only(bottom: 8.0),
//                         ),
//                         Container(
//                           width: double.infinity,
//                           height: 10.0,
//                           color: Colors.white,
//                           margin: const EdgeInsets.only(bottom: 8.0),
//                         ),
//                         Container(
//                           width: 100.0,
//                           height: 10.0,
//                           color: Colors.white,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 16.0),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Container(width: 200, height: 12.0, color: Colors.white),
//                   const SizedBox(height: 8.0),
//                   Container(
//                     width: double.infinity,
//                     height: 12.0,
//                     color: Colors.white,
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 16.0),
//             Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 16.0),
//               child: Row(
//                 mainAxisSize: MainAxisSize.max,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: [
//                   Container(
//                     width: 96.0,
//                     height: 72.0,
//                     decoration: BoxDecoration(
//                       borderRadius: BorderRadius.circular(12.0),
//                       color: Colors.white,
//                     ),
//                   ),
//                   const SizedBox(width: 12.0),
//                   Expanded(
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Container(
//                           width: double.infinity,
//                           height: 10.0,
//                           color: Colors.white,
//                           margin: const EdgeInsets.only(bottom: 8.0),
//                         ),
//                         Container(
//                           width: double.infinity,
//                           height: 10.0,
//                           color: Colors.white,
//                           margin: const EdgeInsets.only(bottom: 8.0),
//                         ),
//                         Container(
//                           width: 100.0,
//                           height: 10.0,
//                           color: Colors.white,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
///above is old call
// ignore_for_file: must_be_immutable

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:date_time_picker/date_time_picker.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:login2/models/lead_management/leadSubTypeModel.dart';
import 'package:login2/screens/leadManagement/add_followup.dart';
import 'package:lottie/lottie.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:shimmer/shimmer.dart';
import 'package:login2/core/theme/app_colors.dart';
import '../../core/common.dart';
import '../../models/commonConfigureModel.dart';
import '../../models/lead_management/addLeadCommonDataModel.dart';
import '../../models/lead_management/cloudCallModel.dart';
import '../../models/lead_management/viewLeadsModel.dart';
import '../../service/service.dart';
import 'dashboard.dart';
import 'leadDetails.dart';

class AllReport extends StatefulWidget {
  String? token;
  bool editLead;
  bool deleteLead;
  bool cloudCall;
  String? pageName;
  int? page;
  int? pageSize;
  List? checkedCategoryItems;
  List? checkedCategoryItemsName;
  List? checkedCallResultItems;
  List? checkedCallResultItemsName;
  List? checkedPriorityItems;
  List? checkedPriorityItemsName;
  List? checkedAssignedStaffItems;
  List? checkedAssignedStaffItemsName;
  List? checkedCreatedStaffItems;
  List? checkedCreatedStaffItemsName;
  AllReport(
    this.token,
    this.editLead,
    this.deleteLead,
    this.cloudCall, {
    this.pageName,
    this.page,
    this.pageSize,
    this.checkedCategoryItems,
    this.checkedCategoryItemsName,
    this.checkedCallResultItems,
    this.checkedCallResultItemsName,
    this.checkedPriorityItems,
    this.checkedPriorityItemsName,
    this.checkedAssignedStaffItems,
    this.checkedAssignedStaffItemsName,
    this.checkedCreatedStaffItems,
    this.checkedCreatedStaffItemsName,
    super.key,
  });

  @override
  State<AllReport> createState() => _AllReportState();
}

class _AllReportState extends State<AllReport> {
  ViewLeadsModel? viewLeads;
  AddLeadCommonDataModel? commonDetails;
  LeadSubTypeModel? leadSubTypeList;
  Map<String, String?> selectedSubCategories = {};
  bool? result = true;
  bool? result1 = true;
  String fromdate = DateTime.now().toString();
  String todate = DateTime.now().toString();
  var outputFormat = DateFormat('dd-MM-yyyy');
  bool? isCalled = true;
  List selectedIUsers = [];
  List selectedUserNumbers = [];
  final List<Color> _colors = [
    AppColors.primaryDark,
    AppColors.primaryColor,
    AppColors.secondaryColor,
    AppColors.success,
    AppColors.error,
    AppColors.warning,
    Colors.teal,
    Colors.blueGrey,
    Colors.indigo,
    Colors.deepOrange,
    Colors.purple,
    Colors.blueAccent,
    Colors.amber.shade700,
    Colors.pinkAccent,
    Colors.green.shade700,
    AppColors.primaryDark,
    AppColors.primaryColor,
    AppColors.secondaryColor,
    AppColors.success,
    AppColors.error,
    AppColors.warning,
    Colors.teal,
    Colors.blueGrey,
    Colors.indigo,
  ];
  CommonConfigureModel? configure;
  bool isSort = true;
  final ItemScrollController itemScrollController = ItemScrollController();
  final ItemPositionsListener itemPositionsListener =
      ItemPositionsListener.create();
  List<dynamic> items = [];
  int page = 1;
  int pageSize = 20;
  bool isLoading = false;
  List checkedCategoryItems = [];
  List checkedCategoryItemsName = [];
  List checkedCallResultItems = [];
  List checkedCallResultItemsName = [];
  List checkedPriorityItems = [];
  List checkedPriorityItemsName = [];
  List checkedAssignedStaffItems = [];
  List checkedAssignedStaffItemsName = [];
  List checkedCreatedStaffItems = [];
  List checkedCreatedStaffItemsName = [];
  List checkedLeadSource = [];
  List checkedLeadSourceName = [];
  String? branch;
  String roleId = '';
  String multiBranch = '';
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getData();
    itemPositionsListener.itemPositions.addListener(() {
      if (itemPositionsListener.itemPositions.value.last.index ==
          items.length - 1) {
        if (items.length < viewLeads!.data.totalLeads) {
          getData();
        }
      }
    });
  }

  void getData() async {
    //print('scrollIndex1:${widget.scrollToIndex}');

    if (!isLoading) {
      setState(() {
        isLoading = true;
      });
      // selectedIUsers.clear();
      // selectedUserNumbers.clear();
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

      roleId = await Common.getSharedPref("roleId");
      multiBranch = await Common.getSharedPref("multiBranch");
      Map<String, dynamic> body = {
        "token": widget.token,
        "fromDate": fromdate != ""
            ? outputFormat.format(DateTime.parse(fromdate))
            : "",
        "toDate": todate != ""
            ? outputFormat.format(DateTime.parse(todate))
            : "",
        "page": page,
        "pageSize": pageSize,
        "callResultId": checkedCallResultItems,
        "leadCategoryId": checkedCategoryItems,
        "priority": checkedPriorityItems,
        "staffId": checkedAssignedStaffItems,
        "createdBy": checkedCreatedStaffItems,
        "branchId": branch,
        "lead_source_id": checkedLeadSource,
      };
      //print(body);
      viewLeads = await HttpService.allViewLeads(body);
      if (viewLeads != null) {
        setState(() {});
      }

      commonDetails = await HttpService.addLeadCommonData(widget.token);
      if (commonDetails != null) {
        setState(() {});
      }
      configure = await HttpService.configure(widget.token);
      setState(() {
        items.addAll(viewLeads!.data.details as Iterable);
        page++;
        isLoading = false;
      });
    } else {
      // Handle error
    }
  }

  Widget _dismissActionBg({
    required Color color,
    required Alignment alignment,
    required IconData icon,
    required String label,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Align(
        alignment: alignment,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: Colors.white, size: 19),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _emptyStateView(BuildContext context, {required VoidCallback onBack}) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.outlineVariant),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryColor.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 170,
                height: 170,
                child: Image.asset("assets/icons/nodatafound.png"),
              ),
              const SizedBox(height: 10),
              const Text(
                'Result Not Found',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: AppColors.onSurface,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Whoops... this information is \n not available for a moment',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13.5,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.45,
                height: 42,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonPrimaryBg,
                    foregroundColor: AppColors.buttonPrimaryFg,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                  ),
                  onPressed: onBack,
                  child: const Text(
                    'Go Back',
                    style: TextStyle(
                      fontSize: 14.5,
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
                      'All Report',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                InkWell(
                  borderRadius: BorderRadius.circular(9),
                  onTap: () {
                    fromdate = "";
                    todate = "";
                    filtrationSheet(context);
                  },
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.35),
                      ),
                      color: AppColors.primaryContainer,
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Center(
                      child: Image.asset("assets/icons/filter.png", width: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: viewLeads != null && configure != null
          ? Column(
              children: [
                // SUMMARY STRIP
                Container(
                  width: double.infinity,
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                  child: Column(
                    children: [
                      if (fromdate != "" && todate != "") ...[
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.primaryContainer.withValues(
                              alpha: 0.55,
                            ),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: AppColors.outlineVariant),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Date from ',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.onSurfaceVariant,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                outputFormat.format(DateTime.parse(fromdate)),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primaryDark,
                                ),
                              ),
                              const Text(
                                ' to ',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.onSurfaceVariant,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              Text(
                                outputFormat.format(DateTime.parse(todate)),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primaryDark,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                      ],
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.screenBg,
                              borderRadius: BorderRadius.circular(9),
                              border: Border.all(
                                color: AppColors.outlineVariant,
                              ),
                            ),
                            child: Text(
                              'Total Leads : ${viewLeads!.data.totalLeads}',
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primaryDark,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, color: AppColors.outlineVariant),
                const SizedBox(height: 8),

                viewLeads!.data.details.isNotEmpty
                    ? Expanded(
                        child: ScrollablePositionedList.builder(
                          //reverse: true,
                          initialScrollIndex: 0,
                          //you can pass the desired index here//
                          itemCount: items.length + (isLoading ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index == items.length) {
                              // When reaching the end of the list, show a loader
                              return _buildLoaderListItem();
                            }
                            final rowItem = items[index];
                            final bool isRowSelected =
                                rowItem.isSelected != false;

                            return Padding(
                              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                              child: Dismissible(
                                key: ValueKey(rowItem.callMasterId ?? index),
                                background: _dismissActionBg(
                                  color: AppColors.success,
                                  alignment: Alignment.centerLeft,
                                  icon: Icons.call,
                                  label: "Call",
                                ),
                                secondaryBackground: _dismissActionBg(
                                  color: AppColors.primaryColor,
                                  alignment: Alignment.centerRight,
                                  icon: Icons.add,
                                  label: "Add Followup",
                                ),
                                confirmDismiss: (direction) async {
                                  if (direction ==
                                      DismissDirection.endToStart) {
                                    if (rowItem.callResult != "Confirmed") {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => AddFollowup(
                                            widget.token,
                                            widget.editLead,
                                            widget.deleteLead,
                                            widget.cloudCall,
                                            rowItem.callMasterId,
                                            pageName: widget.pageName,
                                            leadType: rowItem.leadCategory,
                                            leadTypeId: rowItem.leadCategoryId,
                                            leadSubType:
                                                rowItem.leadSubCategory,
                                            leadSubTypeId:
                                                rowItem.leadSubCategoryId,
                                            priorityId: rowItem.priority,
                                            priority: rowItem.priorityName,
                                            cost: rowItem.cost,
                                            address: rowItem.address,
                                          ),
                                        ),
                                      ).then((value) {
                                        items.clear();
                                        page = 1;
                                        getData();
                                      });
                                    } else {
                                      Common.toastMessaage(
                                        "You can't follow up on confirmed leads",
                                        Colors.red,
                                      );
                                    }
                                  } else {
                                    if (widget.cloudCall == false) {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext ctx) {
                                          return AlertDialog(
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                            ),
                                            title: const Text(
                                              'Alert !!!',
                                              style: TextStyle(
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                            content: const Text(""),
                                            actions: [
                                              TextButton(
                                                onPressed: () {
                                                  Navigator.of(ctx).pop();
                                                },
                                                child: const Text(
                                                  'Close',
                                                  style: TextStyle(
                                                    color: AppColors
                                                        .onSurfaceVariant,
                                                  ),
                                                ),
                                              ),
                                              ElevatedButton(
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      AppColors.buttonPrimaryBg,
                                                  foregroundColor:
                                                      AppColors.buttonPrimaryFg,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8,
                                                        ),
                                                  ),
                                                ),
                                                onPressed: () {
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          LeadDetails(
                                                            widget.token!,
                                                            widget.editLead,
                                                            widget.deleteLead,
                                                            widget.cloudCall,
                                                            viewLeads!
                                                                .data
                                                                .details[index]
                                                                .callMasterId
                                                                .toString(),
                                                            pageName: widget
                                                                .pageName
                                                                .toString(),
                                                            page: page,
                                                            pageSize:
                                                                page * pageSize,
                                                            fromDate: fromdate
                                                                .toString(),
                                                            toDate: todate
                                                                .toString(),
                                                          ),
                                                    ),
                                                  ).then((r) {
                                                    items.clear();
                                                    page = 1;
                                                    getData();
                                                  });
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
                                        Common.dialPad(rowItem.contactNumber1);
                                      }
                                    }
                                  }
                                  return null;
                                },
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(14),
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => LeadDetails(
                                          widget.token!,
                                          widget.editLead,
                                          widget.deleteLead,
                                          widget.cloudCall,
                                          rowItem.callMasterId.toString(),
                                          pageName: widget.pageName.toString(),
                                          page: page,
                                          pageSize: page * pageSize,
                                          fromDate: fromdate.toString(),
                                          toDate: todate.toString(),
                                        ),
                                      ),
                                    ).then((r) {
                                      items.clear();
                                      page = 1;
                                      getData();
                                    });
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: isRowSelected
                                          ? AppColors.primaryContainer
                                                .withValues(alpha: 0.35)
                                          : Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: AppColors.primaryColor
                                              .withValues(alpha: 0.04),
                                          blurRadius: 8,
                                          offset: const Offset(0, 2),
                                        ),
                                      ],
                                      border: Border.all(
                                        color: isRowSelected
                                            ? AppColors.primaryColor.withValues(
                                                alpha: 0.4,
                                              )
                                            : AppColors.outlineVariant
                                                  .withValues(alpha: 0.8),
                                      ),
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            if (rowItem.priority == '1')
                                              Container(
                                                width: 9.0,
                                                height: 9.0,
                                                decoration: const BoxDecoration(
                                                  color: Colors.grey,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                            if (rowItem.priority == '2')
                                              Container(
                                                width: 9.0,
                                                height: 9.0,
                                                decoration: const BoxDecoration(
                                                  color: AppColors.success,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                            if (rowItem.priority == '3')
                                              Container(
                                                width: 9.0,
                                                height: 9.0,
                                                decoration: const BoxDecoration(
                                                  color: AppColors.error,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                            if (rowItem.priority == '4')
                                              Container(
                                                width: 9.0,
                                                height: 9.0,
                                                decoration: const BoxDecoration(
                                                  color: AppColors.onSurface,
                                                  shape: BoxShape.circle,
                                                ),
                                              ),
                                            const SizedBox(width: 7),
                                            Expanded(
                                              child: Text(
                                                rowItem.clientName.toString(),
                                                // items.length.toString(),
                                                style: TextStyle(
                                                  fontSize: 15,
                                                  decoration:
                                                      rowItem.priority == "4"
                                                      ? TextDecoration
                                                            .lineThrough
                                                      : null,
                                                  decorationThickness: 1.5,
                                                  decorationColor:
                                                      AppColors.error,
                                                  color: rowItem.isCustomer
                                                      ? AppColors.success
                                                      : AppColors.onSurface,
                                                  fontWeight: FontWeight.w700,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            const SizedBox(width: 6),
                                            Container(
                                              decoration: BoxDecoration(
                                                color:
                                                    AppColors.primaryContainer,
                                                borderRadius:
                                                    BorderRadius.circular(7),
                                              ),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 7,
                                                      vertical: 3,
                                                    ),
                                                child: Text(
                                                  rowItem.leadCategory
                                                      .toString(),
                                                  style: const TextStyle(
                                                    fontSize: 11.5,
                                                    color:
                                                        AppColors.primaryDark,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  softWrap: false,
                                                ),
                                              ),
                                            ),
                                            if (rowItem.categoryCount
                                                        .toString() !=
                                                    "1" &&
                                                rowItem.categoryCount
                                                        .toString() !=
                                                    "") ...[
                                              const SizedBox(width: 6),
                                              Container(
                                                height: 20,
                                                width: 20,
                                                decoration: const BoxDecoration(
                                                  color: AppColors.primaryColor,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    rowItem.categoryCount
                                                        .toString(),
                                                    // items.length.toString(),
                                                    style: const TextStyle(
                                                      fontSize: 11,
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ],
                                        ),
                                        const SizedBox(height: 8),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    rowItem.contactNumber1
                                                        .toString(),
                                                    style: const TextStyle(
                                                      fontSize: 12.5,
                                                      color: AppColors
                                                          .onSurfaceVariant,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 4),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          'Assigned to : ${rowItem.staffName}',
                                                          style: const TextStyle(
                                                            fontSize: 12,
                                                            color: AppColors
                                                                .onSurfaceVariant,
                                                            fontWeight:
                                                                FontWeight.w500,
                                                          ),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                        ),
                                                      ),
                                                      const SizedBox(width: 6),
                                                      Container(
                                                        decoration: BoxDecoration(
                                                          // color: _colors[items[index]
                                                          //     .callResultId!],
                                                          color:
                                                              rowItem.callResultId >=
                                                                      0 &&
                                                                  rowItem.callResultId <
                                                                      _colors
                                                                          .length
                                                              ? _colors[rowItem
                                                                    .callResultId]
                                                              : AppColors
                                                                    .warning,
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                6,
                                                              ),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.symmetric(
                                                                horizontal: 7,
                                                                vertical: 2,
                                                              ),
                                                          child: Text(
                                                            rowItem.callResult
                                                                .toString(),
                                                            style:
                                                                const TextStyle(
                                                                  fontSize:
                                                                      11.5,
                                                                  color: Colors
                                                                      .white,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 8),
                                                  rowItem.callResultId == 1
                                                      ? Container(
                                                          width:
                                                              double.infinity,
                                                          decoration: BoxDecoration(
                                                            color: AppColors
                                                                .screenBg,
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  9,
                                                                ),
                                                          ),
                                                          child: Padding(
                                                            padding:
                                                                const EdgeInsets.symmetric(
                                                                  horizontal: 8,
                                                                  vertical: 7,
                                                                ),
                                                            child: Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .start,
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .center,
                                                              children: [
                                                                Image.asset(
                                                                  "assets/icons/calendar.png",
                                                                  width: 16,
                                                                ),
                                                                const SizedBox(
                                                                  width: 10,
                                                                ),
                                                                Column(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .start,
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    const Text(
                                                                      'Created Time',
                                                                      style: TextStyle(
                                                                        fontSize:
                                                                            11.5,
                                                                        color: AppColors
                                                                            .onSurfaceVariant,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                      height: 2,
                                                                    ),
                                                                    Text(
                                                                      rowItem
                                                                          .createdDate
                                                                          .toString(),
                                                                      style: const TextStyle(
                                                                        fontSize:
                                                                            12,
                                                                        color: AppColors
                                                                            .onSurface,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        )
                                                      : Row(
                                                          children: [
                                                            Expanded(
                                                              child: Container(
                                                                decoration: BoxDecoration(
                                                                  color: AppColors
                                                                      .screenBg,
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        9,
                                                                      ),
                                                                ),
                                                                child: Padding(
                                                                  padding:
                                                                      const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            6,
                                                                        vertical:
                                                                            7,
                                                                      ),
                                                                  child: Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      Image.asset(
                                                                        "assets/icons/calendar.png",
                                                                        width:
                                                                            15,
                                                                      ),
                                                                      const SizedBox(
                                                                        width:
                                                                            5,
                                                                      ),
                                                                      Flexible(
                                                                        child: Column(
                                                                          children: [
                                                                            const Text(
                                                                              'Called Date',
                                                                              style: TextStyle(
                                                                                fontSize: 11,
                                                                                color: AppColors.onSurfaceVariant,
                                                                                fontWeight: FontWeight.w500,
                                                                              ),
                                                                            ),
                                                                            const SizedBox(
                                                                              height: 2,
                                                                            ),
                                                                            Text(
                                                                              rowItem.isCalled ==
                                                                                      false
                                                                                  ? '--'
                                                                                  : rowItem.calledDate.toString(),
                                                                              maxLines: 1,
                                                                              overflow: TextOverflow.ellipsis,
                                                                              style: const TextStyle(
                                                                                fontSize: 11.5,
                                                                                color: AppColors.onSurface,
                                                                                fontWeight: FontWeight.w600,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                              width: 6,
                                                            ),
                                                            Expanded(
                                                              child: Container(
                                                                decoration: BoxDecoration(
                                                                  color: AppColors
                                                                      .screenBg,
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        9,
                                                                      ),
                                                                ),
                                                                child: Padding(
                                                                  padding:
                                                                      const EdgeInsets.symmetric(
                                                                        horizontal:
                                                                            6,
                                                                        vertical:
                                                                            7,
                                                                      ),
                                                                  child: Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .center,
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .center,
                                                                    children: [
                                                                      Image.asset(
                                                                        "assets/icons/calendar.png",
                                                                        width:
                                                                            15,
                                                                      ),
                                                                      const SizedBox(
                                                                        width:
                                                                            5,
                                                                      ),
                                                                      Flexible(
                                                                        child: Column(
                                                                          children: [
                                                                            const Text(
                                                                              'Followup Date',
                                                                              style: TextStyle(
                                                                                fontSize: 11,
                                                                                color: AppColors.onSurfaceVariant,
                                                                                fontWeight: FontWeight.w500,
                                                                              ),
                                                                            ),
                                                                            const SizedBox(
                                                                              height: 2,
                                                                            ),
                                                                            Text(
                                                                              rowItem.scheduledDate.toString(),
                                                                              maxLines: 1,
                                                                              overflow: TextOverflow.ellipsis,
                                                                              style: const TextStyle(
                                                                                fontSize: 11.5,
                                                                                color: AppColors.onSurface,
                                                                                fontWeight: FontWeight.w600,
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                ],
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Column(
                                              children: [
                                                Container(
                                                  width: 44,
                                                  height: 44,
                                                  decoration: BoxDecoration(
                                                    border: Border.all(
                                                      color: AppColors.outline,
                                                      width: 1,
                                                    ),
                                                    color: AppColors
                                                        .primaryContainer,
                                                    shape: BoxShape.circle,
                                                    image: DecorationImage(
                                                      fit: BoxFit.cover,
                                                      image: NetworkImage(
                                                        rowItem.profilePic
                                                            .toString(),
                                                      ),
                                                    ),
                                                    // image: AssetImage(
                                                    //     'assets/images/img.jpeg')),
                                                  ),
                                                ),
                                                const SizedBox(height: 8),
                                                InkWell(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  onTap: () async {
                                                    if (widget.cloudCall ==
                                                        false) {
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
                                                              'Alert !!!',
                                                              style: TextStyle(
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                              ),
                                                            ),
                                                            content: const Text(
                                                              "",
                                                            ),
                                                            actions: [
                                                              TextButton(
                                                                onPressed: () {
                                                                  Navigator.of(
                                                                    ctx,
                                                                  ).pop();
                                                                },
                                                                child:
                                                                    const Text(
                                                                      'Close',
                                                                    ),
                                                              ),
                                                              ElevatedButton(
                                                                style: ElevatedButton.styleFrom(
                                                                  backgroundColor:
                                                                      AppColors
                                                                          .buttonPrimaryBg,
                                                                  foregroundColor:
                                                                      AppColors
                                                                          .buttonPrimaryFg,
                                                                ),
                                                                onPressed: () {
                                                                  Navigator.push(
                                                                    context,
                                                                    MaterialPageRoute(
                                                                      builder: (context) => LeadDetails(
                                                                        widget
                                                                            .token!,
                                                                        widget
                                                                            .editLead,
                                                                        widget
                                                                            .deleteLead,
                                                                        widget
                                                                            .cloudCall,
                                                                        viewLeads!
                                                                            .data
                                                                            .details[index]
                                                                            .callMasterId
                                                                            .toString(),
                                                                        pageName: widget
                                                                            .pageName
                                                                            .toString(),
                                                                        page:
                                                                            page,
                                                                        pageSize:
                                                                            page *
                                                                            pageSize,
                                                                        fromDate:
                                                                            fromdate.toString(),
                                                                        toDate: todate
                                                                            .toString(),
                                                                      ),
                                                                    ),
                                                                  ).then((r) {
                                                                    items
                                                                        .clear();
                                                                    page = 1;
                                                                    getData();
                                                                    itemPositionsListener.itemPositions.addListener(() {
                                                                      if (itemPositionsListener
                                                                              .itemPositions
                                                                              .value
                                                                              .last
                                                                              .index ==
                                                                          items.length -
                                                                              1) {
                                                                        if (items.length <
                                                                            viewLeads!.data.totalLeads) {
                                                                          getData();
                                                                        }
                                                                      }
                                                                    });
                                                                  });
                                                                },
                                                                child:
                                                                    const Text(
                                                                      'followup',
                                                                    ),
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
                                                          rowItem
                                                              .contactNumber1,
                                                        );
                                                        Common.dialPad(
                                                          rowItem
                                                              .contactNumber1,
                                                        );
                                                      }
                                                    }
                                                  },
                                                  child: Container(
                                                    width: 66,
                                                    height: 30,
                                                    decoration: BoxDecoration(
                                                      color: AppColors
                                                          .buttonPrimaryBg,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                    ),
                                                    child: const Center(
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .center,
                                                        children: [
                                                          Icon(
                                                            Icons.call,
                                                            color: Colors.white,
                                                            size: 14,
                                                          ),
                                                          SizedBox(width: 4),
                                                          Text(
                                                            'Call',
                                                            style: TextStyle(
                                                              fontFamily:
                                                                  "MontserratMedium",
                                                              fontSize: 12.5,
                                                              color:
                                                                  Colors.white,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w700,
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                          itemScrollController: itemScrollController,
                          itemPositionsListener: itemPositionsListener,
                        ),
                      )
                    : Expanded(
                        child: _emptyStateView(
                          context,
                          onBack: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => Dashboard(widget.token),
                              ),
                            );
                          },
                        ),
                      ),
              ],
            )
          : Center(
              child: Lottie.asset('assets/main/loading.json', fit: BoxFit.fill),
            ),
    );
  }

  Future<dynamic> chooseCallDialog(BuildContext context, int index) {
    return showDialog(
      context: context,
      builder: (BuildContext ctx) {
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
                    items[index].callMasterId,
                    items[index].contactNumber1,
                  );
                  if (object1.data == true) {
                    if (context.mounted) {
                      Common.toastMessaage(object1.message, Colors.green);
                      Navigator.pop(context);
                      Navigator.pop(context);
                    }
                  } else {
                    Common.toastMessaage(object1.message, Colors.red);
                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.screenBg,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.outlineVariant),
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: 32,
                        width: 32,
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.cloud_circle_rounded,
                          size: 19,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Cloud Call',
                        style: TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                          color: AppColors.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () async {
                  // String url =
                  //     'tel:${'+${items[index].contactNumber1}'}';
                  // await launchUrl(Uri.parse(url));
                  Navigator.pop(ctx);
                  Common.dialPad(items[index].contactNumber1);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.screenBg,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.outlineVariant),
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: 32,
                        width: 32,
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.call,
                          size: 19,
                          color: AppColors.primaryColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Phone Call',
                        style: TextStyle(
                          fontSize: 14.5,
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

  InputDecoration _sheetDateDecoration(String hint) {
    return InputDecoration(
      filled: true,
      //<-- SEE HERE
      fillColor: AppColors.screenBg,
      prefixIcon: const Icon(
        Icons.calendar_today_outlined,
        size: 17,
        color: AppColors.secondaryColor,
      ),
      counterText: "",
      hintText: hint,
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 11),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.outlineVariant),
        borderRadius: BorderRadius.circular(11),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.4),
        borderRadius: BorderRadius.circular(11),
      ),
    );
  }

  Widget _multiSelectBox({
    required BuildContext context,
    required String placeholder,
    required List ids,
    required List names,
    required VoidCallback onOpenDialog,
    required void Function(int index) onRemoveItem,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(11),
      onTap: onOpenDialog,
      child: Container(
        width: double.infinity,
        height: 46,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: AppColors.screenBg,
          border: Border.all(color: AppColors.outlineVariant),
          borderRadius: BorderRadius.circular(11),
        ),
        child: ids.isEmpty
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 4),
                    child: Text(
                      placeholder,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w500,
                        color: AppColors.onSurfaceVariant,
                      ),
                    ),
                  ),
                  const Icon(
                    Icons.arrow_drop_down_circle_outlined,
                    size: 18,
                    color: AppColors.secondaryColor,
                  ),
                ],
              )
            : ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: names.length,
                itemBuilder: (context, i) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 3,
                      vertical: 6,
                    ),
                    child: Row(
                      children: [
                        Container(
                          height: 32,
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.outlineVariant),
                            color: AppColors.primaryContainer,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(7),
                              bottomLeft: Radius.circular(7),
                            ),
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                              ),
                              child: Text(
                                names[i],
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.primaryDark,
                                ),
                              ),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext ctx) {
                                return AlertDialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(16),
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
                                        Navigator.of(ctx).pop();
                                      },
                                      child: const Text('No'),
                                    ),
                                    ElevatedButton(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColors.error,
                                        foregroundColor: Colors.white,
                                      ),
                                      onPressed: () async {
                                        onRemoveItem(i);
                                        Navigator.of(ctx).pop();
                                      },
                                      child: const Text('Yes'),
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
                                color: AppColors.outlineVariant,
                              ),
                              color: Colors.white,
                              borderRadius: const BorderRadius.only(
                                topRight: Radius.circular(7),
                                bottomRight: Radius.circular(7),
                              ),
                            ),
                            child: const Icon(
                              Icons.close,
                              size: 15,
                              color: AppColors.error,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }

  Future<dynamic> filtrationSheet(BuildContext context) {
    return showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      context: context,
      builder: (BuildContext sheetCtx) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              height: MediaQuery.of(context).size.height * 0.72,
              width: double.maxFinite,
              clipBehavior: Clip.antiAlias,
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(20),
                ),
              ),
              child: Material(
                color: Colors.white,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Center(
                        child: Container(
                          width: 38,
                          height: 4,
                          decoration: BoxDecoration(
                            color: AppColors.outlineVariant,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.primaryContainer,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.filter_alt_outlined,
                              size: 18,
                              color: AppColors.primaryColor,
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Text(
                              'Filtration',
                              style: TextStyle(
                                fontSize: 16.5,
                                fontWeight: FontWeight.w700,
                                color: AppColors.onSurface,
                              ),
                            ),
                          ),
                          InkWell(
                            borderRadius: BorderRadius.circular(20),
                            onTap: () => Navigator.of(sheetCtx).pop(),
                            child: const Padding(
                              padding: EdgeInsets.all(4),
                              child: Icon(
                                Icons.close_rounded,
                                size: 20,
                                color: AppColors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'From Date',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.onSurface,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                DateTimePicker(
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.onSurface,
                                  ),
                                  decoration: _sheetDateDecoration('From Date'),
                                  initialValue: fromdate.toString(),
                                  type: DateTimePickerType.date,

                                  //controller: fromDate,
                                  firstDate: DateTime(1995),
                                  lastDate: DateTime.now().add(
                                    const Duration(days: 365),
                                  ),
                                  // This will add one year from current date
                                  validator: (value) {
                                    return null;
                                  },
                                  onChanged: (value) {
                                    if (value.isNotEmpty) {
                                      setState(() {
                                        fromdate = DateTime.parse(
                                          value,
                                        ).toString();
                                      });
                                    }
                                  },
                                  // We can also use onSaved
                                  onSaved: (value) {
                                    if (value!.isNotEmpty) {
                                      fromdate = DateTime.parse(
                                        value,
                                      ).toString();
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'To Date',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.onSurface,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                DateTimePicker(
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.onSurface,
                                  ),
                                  decoration: _sheetDateDecoration('From Date'),
                                  initialValue: todate.toString(),
                                  type: DateTimePickerType.date,

                                  //controller: fromDate,
                                  firstDate: DateTime(1995),
                                  lastDate: DateTime.now().add(
                                    const Duration(days: 365),
                                  ),
                                  validator: (value) {
                                    return null;
                                  },
                                  onChanged: (value) {
                                    if (value.isNotEmpty) {
                                      setState(() {
                                        todate = DateTime.parse(
                                          value,
                                        ).toString();
                                      });
                                    }
                                  },
                                  onSaved: (value) {
                                    if (value!.isNotEmpty) {
                                      todate = DateTime.parse(value).toString();
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 13),
                      multiBranch == 'true' && roleId == '2'
                          ? Padding(
                              padding: const EdgeInsets.only(bottom: 13),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Branch',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.onSurface,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  FormField<String>(
                                    builder: (FormFieldState<String> state) {
                                      return Container(
                                        width: double.infinity,
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                        ),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: AppColors.outlineVariant,
                                            width: 1,
                                          ),
                                          color: AppColors.screenBg,
                                          borderRadius: BorderRadius.circular(
                                            11,
                                          ),
                                        ),
                                        child: DropdownButtonHideUnderline(
                                          child: DropdownButton<String>(
                                            isExpanded: true,
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.onSurface,
                                            ),
                                            hint: const Text(
                                              'Branch',
                                              style: TextStyle(
                                                fontSize: 12.5,
                                                color:
                                                    AppColors.onSurfaceVariant,
                                              ),
                                            ),
                                            value: branch,
                                            items: commonDetails!.data.branch
                                                .map((data) {
                                                  return DropdownMenuItem(
                                                    value: data.branchId
                                                        .toString(),
                                                    child: Text(
                                                      data.branchName
                                                          .toString(),
                                                    ),
                                                  );
                                                })
                                                .toList(),
                                            onChanged: (newValue1) async {
                                              setState(() {
                                                branch = newValue1;
                                              });
                                              commonDetails =
                                                  await HttpService.addLeadCommonData(
                                                    widget.token,
                                                    branchId: branch,
                                                  );
                                              setState(() {});
                                            },
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            )
                          : const SizedBox(),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Lead Category',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _multiSelectBox(
                                context: context,
                                placeholder: 'Lead Category',
                                ids: checkedCategoryItems,
                                names: checkedCategoryItemsName,
                                onOpenDialog: () {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext ctx) {
                                      return AlertDialog(
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            16,
                                          ),
                                        ),
                                        scrollable: true,
                                        title: const Text('Lead Category'),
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
                                            shrinkWrap: true,
                                            itemCount: commonDetails!
                                                .data
                                                .leadCategory
                                                .length,
                                            itemBuilder: (context, ind) {
                                              return CheckboxListTile(
                                                activeColor:
                                                    AppColors.primaryColor,
                                                title: SizedBox(
                                                  width: 200,
                                                  child: Text(
                                                    commonDetails!
                                                        .data
                                                        .leadCategory[ind]
                                                        .leadCategory
                                                        .toString(),
                                                    style: const TextStyle(
                                                      color:
                                                          AppColors.onSurface,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontSize: 14,
                                                    ),
                                                  ),
                                                ),
                                                value: checkedCategoryItems
                                                    .contains(
                                                      commonDetails!
                                                          .data
                                                          .leadCategory[ind]
                                                          .leadCategoryId
                                                          .toString(),
                                                    ),
                                                onChanged: (bool? value) {
                                                  if (value == true) {
                                                    setState(() {
                                                      checkedCategoryItems.add(
                                                        commonDetails!
                                                            .data
                                                            .leadCategory[ind]
                                                            .leadCategoryId
                                                            .toString(),
                                                      );
                                                      checkedCategoryItemsName
                                                          .add(
                                                            commonDetails!
                                                                .data
                                                                .leadCategory[ind]
                                                                .leadCategory
                                                                .toString(),
                                                          );
                                                      selectedSubCategories
                                                          .removeWhere(
                                                            (key, value) =>
                                                                key ==
                                                                commonDetails!
                                                                    .data
                                                                    .leadCategory[ind]
                                                                    .leadCategoryId
                                                                    .toString(),
                                                          );
                                                      Navigator.pop(ctx, true);
                                                    });
                                                  } else {
                                                    setState(() {
                                                      checkedCategoryItems.remove(
                                                        commonDetails!
                                                            .data
                                                            .leadCategory[ind]
                                                            .leadCategoryId
                                                            .toString(),
                                                      );
                                                      checkedCategoryItemsName
                                                          .remove(
                                                            commonDetails!
                                                                .data
                                                                .leadCategory[ind]
                                                                .leadCategory
                                                                .toString(),
                                                          );
                                                      selectedSubCategories
                                                          .remove(
                                                            commonDetails!
                                                                .data
                                                                .leadCategory[ind]
                                                                .leadCategoryId
                                                                .toString(),
                                                          );
                                                      Navigator.pop(ctx, true);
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
                                      );
                                    },
                                  );
                                },
                                onRemoveItem: (i) {
                                  setState(() {
                                    // Remove the category and its subcategories
                                    String categoryId = checkedCategoryItems[i];
                                    checkedCategoryItemsName.removeAt(i);
                                    checkedCategoryItems.removeAt(i);
                                    selectedSubCategories.remove(categoryId);
                                  });
                                },
                              ),
                              ...checkedCategoryItems.map((categoryId) {
                                int index = checkedCategoryItems.indexOf(
                                  categoryId,
                                );
                                String categoryName =
                                    checkedCategoryItemsName[index];

                                return FutureBuilder(
                                  future: HttpService.leadSubType(categoryId),
                                  builder: (context, snapshot) {
                                    if (snapshot.connectionState ==
                                        ConnectionState.waiting) {
                                      return const Padding(
                                        padding: EdgeInsets.only(top: 8),
                                        child: CircularProgressIndicator(
                                          color: AppColors.primaryColor,
                                        ),
                                      );
                                    } else if (snapshot.hasError) {
                                      return Text('Error: ${snapshot.error}');
                                    } else {
                                      LeadSubTypeModel? subTypeData =
                                          snapshot.data;
                                      if (subTypeData?.data?.isEmpty ?? true) {
                                        return Container();
                                      }

                                      return Padding(
                                        padding: const EdgeInsets.only(
                                          top: 8.0,
                                        ),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Lead Sub Category ($categoryName)',
                                              style: const TextStyle(
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.onSurface,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            DropdownButtonFormField<String>(
                                              value:
                                                  selectedSubCategories[categoryId],
                                              decoration: InputDecoration(
                                                filled: true,
                                                fillColor: AppColors.screenBg,
                                                enabledBorder:
                                                    OutlineInputBorder(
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
                                                focusedBorder:
                                                    OutlineInputBorder(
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
                                                contentPadding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 8,
                                                    ),
                                              ),
                                              items: subTypeData!.data!.map((
                                                subCategory,
                                              ) {
                                                return DropdownMenuItem<String>(
                                                  value: subCategory
                                                      .leadSubCategoryId,
                                                  child: Text(
                                                    subCategory
                                                            .leadSubCategory ??
                                                        '',
                                                  ),
                                                );
                                              }).toList(),
                                              onChanged: (String? newValue) {
                                                setState(() {
                                                  selectedSubCategories[categoryId] =
                                                      newValue;
                                                });
                                              },
                                              hint: const Text(
                                                'Select Subcategory',
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }
                                  },
                                );
                              }),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 13),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Lead Status',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 6),
                          _multiSelectBox(
                            context: context,
                            placeholder: 'Lead Status',
                            ids: checkedCallResultItems,
                            names: checkedCallResultItemsName,
                            onOpenDialog: () {
                              showDialog(
                                context: context,
                                builder: (BuildContext ctx) {
                                  return AlertDialog(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    scrollable: true,
                                    title: const Text('Lead Status'),
                                    content: SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height *
                                          .32,
                                      width:
                                          MediaQuery.of(context).size.height *
                                          .8,
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        itemCount: commonDetails!
                                            .data
                                            .callResult
                                            .length,
                                        itemBuilder: (context, ind) {
                                          return CheckboxListTile(
                                            activeColor: AppColors.primaryColor,
                                            title: SizedBox(
                                              width: 200,
                                              child: Text(
                                                commonDetails!
                                                    .data
                                                    .callResult[ind]
                                                    .callResult
                                                    .toString(),
                                                style: const TextStyle(
                                                  color: AppColors.onSurface,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                            value: checkedCallResultItems
                                                .contains(
                                                  commonDetails!
                                                      .data
                                                      .callResult[ind]
                                                      .callResultId
                                                      .toString(),
                                                ),
                                            onChanged: (bool? value) {
                                              if (value == true) {
                                                setState(() {
                                                  checkedCallResultItems.add(
                                                    commonDetails!
                                                        .data
                                                        .callResult[ind]
                                                        .callResultId
                                                        .toString(),
                                                  );
                                                  checkedCallResultItemsName
                                                      .add(
                                                        commonDetails!
                                                            .data
                                                            .callResult[ind]
                                                            .callResult
                                                            .toString(),
                                                      );

                                                  Navigator.pop(ctx, true);
                                                });
                                              } else {
                                                setState(() {
                                                  checkedCallResultItems.remove(
                                                    commonDetails!
                                                        .data
                                                        .callResult[ind]
                                                        .callResultId
                                                        .toString(),
                                                  );
                                                  checkedCallResultItemsName
                                                      .remove(
                                                        commonDetails!
                                                            .data
                                                            .callResult[ind]
                                                            .callResult
                                                            .toString(),
                                                      );

                                                  Navigator.pop(ctx, true);
                                                });
                                              }
                                            },
                                            controlAffinity:
                                                ListTileControlAffinity.leading,
                                          );
                                        },
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            onRemoveItem: (i) {
                              setState(() {
                                checkedCallResultItemsName.remove(
                                  checkedCallResultItemsName[i],
                                );
                                checkedCallResultItems.remove(
                                  checkedCallResultItems[i],
                                );
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 13),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Priority',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 6),
                          _multiSelectBox(
                            context: context,
                            placeholder: 'Priority',
                            ids: checkedPriorityItems,
                            names: checkedPriorityItemsName,
                            onOpenDialog: () {
                              showDialog(
                                context: context,
                                builder: (BuildContext ctx) {
                                  return AlertDialog(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    scrollable: true,
                                    title: const Text('Priority'),
                                    content: SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height *
                                          .3,
                                      width:
                                          MediaQuery.of(context).size.height *
                                          .8,
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        itemCount:
                                            commonDetails!.data.priority.length,
                                        itemBuilder: (context, ind) {
                                          return CheckboxListTile(
                                            activeColor: AppColors.primaryColor,
                                            title: SizedBox(
                                              width: 200,
                                              child: Text(
                                                commonDetails!
                                                    .data
                                                    .priority[ind]
                                                    .priority
                                                    .toString(),
                                                style: const TextStyle(
                                                  color: AppColors.onSurface,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                            value: checkedPriorityItems
                                                .contains(
                                                  commonDetails!
                                                      .data
                                                      .priority[ind]
                                                      .priorityId
                                                      .toString(),
                                                ),
                                            onChanged: (bool? value) {
                                              if (value == true) {
                                                setState(() {
                                                  checkedPriorityItems.add(
                                                    commonDetails!
                                                        .data
                                                        .priority[ind]
                                                        .priorityId
                                                        .toString(),
                                                  );
                                                  checkedPriorityItemsName.add(
                                                    commonDetails!
                                                        .data
                                                        .priority[ind]
                                                        .priority
                                                        .toString(),
                                                  );
                                                  Navigator.pop(ctx, true);
                                                });
                                              } else {
                                                setState(() {
                                                  checkedPriorityItems.remove(
                                                    commonDetails!
                                                        .data
                                                        .priority[ind]
                                                        .priorityId
                                                        .toString(),
                                                  );
                                                  checkedPriorityItemsName
                                                      .remove(
                                                        commonDetails!
                                                            .data
                                                            .priority[ind]
                                                            .priority
                                                            .toString(),
                                                      );

                                                  Navigator.pop(ctx, true);
                                                });
                                              }
                                            },
                                            controlAffinity:
                                                ListTileControlAffinity.leading,
                                          );
                                        },
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            onRemoveItem: (i) {
                              setState(() {
                                checkedPriorityItemsName.remove(
                                  checkedPriorityItemsName[i],
                                );
                                checkedPriorityItems.remove(
                                  checkedPriorityItems[i],
                                );
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 13),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Assigned Staff',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 6),
                          _multiSelectBox(
                            context: context,
                            placeholder: 'Assigned Staff',
                            ids: checkedAssignedStaffItems,
                            names: checkedAssignedStaffItemsName,
                            onOpenDialog: () {
                              showDialog(
                                context: context,
                                builder: (BuildContext ctx) {
                                  return AlertDialog(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    scrollable: true,
                                    title: const Text('Assign Staff'),
                                    content: SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height *
                                          .32,
                                      width:
                                          MediaQuery.of(context).size.height *
                                          .8,
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        itemCount:
                                            commonDetails!.data.staff.length,
                                        itemBuilder: (context, ind) {
                                          return CheckboxListTile(
                                            activeColor: AppColors.primaryColor,
                                            title: SizedBox(
                                              width: 200,
                                              child: Text(
                                                commonDetails!
                                                    .data
                                                    .staff[ind]
                                                    .staffName
                                                    .toString(),
                                                style: const TextStyle(
                                                  color: AppColors.onSurface,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                            value: checkedAssignedStaffItems
                                                .contains(
                                                  commonDetails!
                                                      .data
                                                      .staff[ind]
                                                      .userId
                                                      .toString(),
                                                ),
                                            onChanged: (bool? value) {
                                              if (value == true) {
                                                setState(() {
                                                  checkedAssignedStaffItems.add(
                                                    commonDetails!
                                                        .data
                                                        .staff[ind]
                                                        .userId
                                                        .toString(),
                                                  );
                                                  checkedAssignedStaffItemsName
                                                      .add(
                                                        commonDetails!
                                                            .data
                                                            .staff[ind]
                                                            .staffName
                                                            .toString(),
                                                      );

                                                  Navigator.pop(ctx, true);
                                                });
                                              } else {
                                                setState(() {
                                                  checkedAssignedStaffItems
                                                      .remove(
                                                        commonDetails!
                                                            .data
                                                            .staff[ind]
                                                            .userId
                                                            .toString(),
                                                      );
                                                  checkedAssignedStaffItemsName
                                                      .remove(
                                                        commonDetails!
                                                            .data
                                                            .staff[ind]
                                                            .staffName
                                                            .toString(),
                                                      );

                                                  Navigator.pop(ctx, true);
                                                });
                                              }
                                            },
                                            controlAffinity:
                                                ListTileControlAffinity.leading,
                                          );
                                        },
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            onRemoveItem: (i) {
                              setState(() {
                                checkedAssignedStaffItemsName.remove(
                                  checkedAssignedStaffItemsName[i],
                                );
                                checkedAssignedStaffItems.remove(
                                  checkedAssignedStaffItems[i],
                                );
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 13),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Created By',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 6),
                          _multiSelectBox(
                            context: context,
                            placeholder: 'Created By',
                            ids: checkedCreatedStaffItems,
                            names: checkedCreatedStaffItemsName,
                            onOpenDialog: () {
                              showDialog(
                                context: context,
                                builder: (BuildContext ctx) {
                                  return AlertDialog(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    scrollable: true,
                                    title: const Text('Created By'),
                                    content: SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height *
                                          .32,
                                      width:
                                          MediaQuery.of(context).size.height *
                                          .8,
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        itemCount: commonDetails!
                                            .data
                                            .transferStaffs
                                            .length,
                                        itemBuilder: (context, ind) {
                                          return CheckboxListTile(
                                            activeColor: AppColors.primaryColor,
                                            title: SizedBox(
                                              width: 200,
                                              child: Text(
                                                commonDetails!
                                                    .data
                                                    .transferStaffs[ind]
                                                    .tranStaffName
                                                    .toString(),
                                                style: const TextStyle(
                                                  color: AppColors.onSurface,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                            value: checkedCreatedStaffItems
                                                .contains(
                                                  commonDetails!
                                                      .data
                                                      .transferStaffs[ind]
                                                      .tranStaffId
                                                      .toString(),
                                                ),
                                            onChanged: (bool? value) {
                                              if (value == true) {
                                                setState(() {
                                                  checkedCreatedStaffItems.add(
                                                    commonDetails!
                                                        .data
                                                        .transferStaffs[ind]
                                                        .tranStaffId
                                                        .toString(),
                                                  );
                                                  checkedCreatedStaffItemsName
                                                      .add(
                                                        commonDetails!
                                                            .data
                                                            .transferStaffs[ind]
                                                            .tranStaffName
                                                            .toString(),
                                                      );

                                                  Navigator.pop(ctx, true);
                                                });
                                              } else {
                                                setState(() {
                                                  checkedCreatedStaffItems
                                                      .remove(
                                                        commonDetails!
                                                            .data
                                                            .transferStaffs[ind]
                                                            .tranStaffId
                                                            .toString(),
                                                      );
                                                  checkedCreatedStaffItemsName
                                                      .remove(
                                                        commonDetails!
                                                            .data
                                                            .transferStaffs[ind]
                                                            .tranStaffName
                                                            .toString(),
                                                      );

                                                  Navigator.pop(ctx, true);
                                                });
                                              }
                                            },
                                            controlAffinity:
                                                ListTileControlAffinity.leading,
                                          );
                                        },
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            onRemoveItem: (i) {
                              setState(() {
                                checkedCreatedStaffItemsName.remove(
                                  checkedCreatedStaffItemsName[i],
                                );
                                checkedCreatedStaffItems.remove(
                                  checkedCreatedStaffItems[i],
                                );
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 13),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Lead Source',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.onSurface,
                            ),
                          ),
                          const SizedBox(height: 6),
                          _multiSelectBox(
                            context: context,
                            placeholder: 'Lead Source',
                            ids: checkedLeadSource,
                            names: checkedLeadSourceName,
                            onOpenDialog: () {
                              showDialog(
                                context: context,
                                builder: (BuildContext ctx) {
                                  return AlertDialog(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    scrollable: true,
                                    title: const Text('Lead Source'),
                                    content: SizedBox(
                                      height:
                                          MediaQuery.of(context).size.height *
                                          .32,
                                      width:
                                          MediaQuery.of(context).size.height *
                                          .8,
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        itemCount: commonDetails!
                                            .data
                                            .leadSource
                                            .length,
                                        itemBuilder: (context, ind) {
                                          return CheckboxListTile(
                                            activeColor: AppColors.primaryColor,
                                            title: SizedBox(
                                              width: 200,
                                              child: Text(
                                                commonDetails!
                                                    .data
                                                    .leadSource[ind]
                                                    .leadSource
                                                    .toString(),
                                                style: const TextStyle(
                                                  color: AppColors.onSurface,
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14,
                                                ),
                                              ),
                                            ),
                                            value: checkedCallResultItems
                                                .contains(
                                                  commonDetails!
                                                      .data
                                                      .leadSource[ind]
                                                      .leadSourceId
                                                      .toString(),
                                                ),
                                            onChanged: (bool? value) {
                                              if (value == true) {
                                                setState(() {
                                                  checkedLeadSource.add(
                                                    commonDetails!
                                                        .data
                                                        .leadSource[ind]
                                                        .leadSourceId
                                                        .toString(),
                                                  );
                                                  checkedLeadSourceName.add(
                                                    commonDetails!
                                                        .data
                                                        .leadSource[ind]
                                                        .leadSource
                                                        .toString(),
                                                  );

                                                  Navigator.pop(ctx, true);
                                                });
                                              } else {
                                                setState(() {
                                                  checkedLeadSource.remove(
                                                    commonDetails!
                                                        .data
                                                        .leadSource[ind]
                                                        .leadSource
                                                        .toString(),
                                                  );
                                                  checkedLeadSourceName.remove(
                                                    commonDetails!
                                                        .data
                                                        .leadSource[ind]
                                                        .leadSourceId
                                                        .toString(),
                                                  );

                                                  Navigator.pop(ctx, true);
                                                });
                                              }
                                            },
                                            controlAffinity:
                                                ListTileControlAffinity.leading,
                                          );
                                        },
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                            onRemoveItem: (i) {
                              setState(() {
                                checkedLeadSourceName.remove(
                                  checkedLeadSourceName[i],
                                );
                                checkedLeadSource.remove(checkedLeadSource[i]);
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 44,
                        width: double.maxFinite,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.buttonPrimaryBg,
                            foregroundColor: AppColors.buttonPrimaryFg,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              items.clear();
                              page = 1;
                              getData();
                              Navigator.pop(context);
                            });
                          },
                          child: const Center(
                            child: Text(
                              'Continue',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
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
          },
        );
      },
    );
  }

  Widget _buildLoaderListItem() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: AppColors.outlineVariant.withValues(alpha: 0.8),
          ),
        ),
        child: Shimmer.fromColors(
          enabled: true,
          baseColor: AppColors.primaryContainer,
          highlightColor: AppColors.screenBg,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Field 1: Priority dot + Client Name + Lead Category pill
              Row(
                children: [
                  Container(
                    width: 9,
                    height: 9,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Container(
                      height: 14,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 66,
                    height: 20,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Left fields + Right avatar & Call button
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Contact Number
                        Container(
                          width: 112,
                          height: 12,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                        const SizedBox(height: 5),

                        // Assigned to + Call Result pill
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 12,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 60,
                              height: 18,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),

                        // Called Date & Followup Date fields
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 36,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(9),
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Container(
                                height: 36,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(9),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),

                  // Avatar + Call button
                  Column(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: 66,
                        height: 30,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
