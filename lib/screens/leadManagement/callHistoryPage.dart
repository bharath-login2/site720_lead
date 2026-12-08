// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:intl/intl.dart';
// import 'package:login2/screens/leadManagement/playWidget.dart';
// import 'package:lottie/lottie.dart';
// import 'package:login2/core/theme/app_colors.dart';
// import '../../core/common.dart';
// import '../../models/callLogs/callLogHistoryModel.dart';
// import '../../models/lead_management/callHistoryModel.dart';
// import '../../screens/leadManagement/dashboard.dart';
// import '../../service/service.dart';
// import 'package:flutter/material.dart';

// // ignore: must_be_immutable
// class CallHistoryPage extends StatefulWidget {
//   String token;
//   String name;
//   String userId;
//   bool accessCallRecord;

//   CallHistoryPage(this.token, this.name, this.userId, this.accessCallRecord,
//       {super.key});

//   @override
//   State<CallHistoryPage> createState() => _CallHistoryPageState();
// }

// class _CallHistoryPageState extends State<CallHistoryPage> {
//   CallHistoryModel? callHistory;
//   String fromdate = DateFormat('dd-MM-yyyy').format(DateTime.now());
//   String todate = DateFormat('dd-MM-yyyy').format(DateTime.now());
//   CallLogHistoryModel? logHistory;
//   String assignStaff = 'Assign Staff';
//   String assignStaffId = '';
//   bool? result = true;
//   bool? result1 = true;
//   bool search = false;
//   bool isSearch = true;
//   int selectedIndex = 0;
//   int callHistoryCount = 0;
//   //final GlobalKey<AudioItemsState> _keyChild1 = GlobalKey();
//   String updateLeadPermission = '';
//   String deleteLeadPermission = '';
//   String cloudCallPermission = '';
//   bool updateLeadPermission1 = false;
//   bool deleteLeadPermission1 = false;
//   bool cloudCallPermission1 = false;
//   final List<Color> _colors = [
//     Colors.teal,
//     Colors.blueAccent,
//     Colors.amberAccent,
//     Colors.redAccent,
//     Colors.purple,
//     Colors.pinkAccent,
//     Colors.blueGrey,
//     Colors.teal,
//     Colors.blueAccent,
//     Colors.amberAccent,
//     Colors.redAccent,
//     Colors.purple,
//     Colors.pinkAccent,
//     Colors.blueGrey,
//     Colors.teal,
//     Colors.blueAccent,
//     Colors.amberAccent,
//     Colors.redAccent,
//     Colors.purple,
//     Colors.pinkAccent,
//     Colors.blueGrey
//   ];

//   @override
//   void initState() {
//     super.initState();
//     getData();
//   }

//   getData() async {
//     if (search == false) {
//       assignStaff = widget.name;
//       assignStaffId = widget.userId;
//     }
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
//     updateLeadPermission = await Common.getSharedPref("updateLeadPermission");
//     deleteLeadPermission = await Common.getSharedPref("deleteLeadPermission");
//     cloudCallPermission = await Common.getSharedPref("cloudCallPermission");
//     if (updateLeadPermission == 'true') {
//       updateLeadPermission1 = true;
//     }
//     if (deleteLeadPermission == 'true') {
//       deleteLeadPermission1 = true;
//     }
//     if (cloudCallPermission == 'true') {
//       cloudCallPermission1 = true;
//     }
//     callHistory = await HttpService.callHistory(
//         widget.token, assignStaffId, fromdate, todate);
//     if (callHistory != null) {
//       setState(() {
//         isSearch = false;
//       });
//     }
//     callHistoryCount = 0;
//     getHistoryCount();

//     // logHistory = await HttpService.callLogHistory(
//     //     widget.token, fromdate, todate, assignStaffId);
//     // if (logHistory != null) {
//     //   setState(() {
//     //     if (isSearch == false) {
//     //       Navigator.of(context).pop();
//     //     }
//     //   });
//     // }
//   }

//   getHistoryCount() {
//     for (int i = 0; i < callHistory!.data!.callHistory!.length; i++) {
//       callHistoryCount =
//           callHistoryCount + callHistory!.data!.callHistory![i].history!.length;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return RefreshIndicator(
//       onRefresh: () async {
//         getData();
//         return;
//       },
//       child: result1 == true
//           ? Scaffold(
//               backgroundColor: Colors.grey.shade200,
//               appBar: PreferredSize(
//                 preferredSize:
//                     Size.fromHeight(MediaQuery.of(context).size.height * 0.08),
//                 child: Container(
//                   padding:
//                       EdgeInsets.only(top: MediaQuery.of(context).padding.top),
//                   decoration: const BoxDecoration(
//                      gradient: AppColors.primaryGradient,
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.only(
//                         left: 10.0, top: 10.0, bottom: 10.0, right: 10),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           crossAxisAlignment: CrossAxisAlignment.center,
//                           children: [
//                             InkWell(
//                               onTap: () {
//                                 Navigator.pop(context);
//                               },
//                               child: Container(
//                                 height: 25,
//                                 width: 25,
//                                 decoration: BoxDecoration(
//                                     border: Border.all(color: Colors.white),
//                                     shape: BoxShape.circle),
//                                 child: const Icon(
//                                   Icons.arrow_back_ios_outlined,
//                                   color: Colors.white,
//                                   size: 16,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(
//                               width: 25,
//                             ),
//                             const Text(
//                               'Call History',
//                               style:
//                                   TextStyle(color: Colors.white, fontSize: 18),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//               body: callHistory != null && isSearch == false
//                   ? SingleChildScrollView(
//                       child: Column(
//                         children: [
//                           const SizedBox(
//                             height: 10,
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.only(left: 10, right: 10),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 GestureDetector(
//                                   onTap: () async {
//                                     final selctedDatetimetemp =
//                                         await showDatePicker(
//                                       context: context,
//                                       initialDate: DateTime(DateTime.now().year,
//                                           DateTime.now().month, 1),
//                                       firstDate: DateTime(2000),
//                                       lastDate: DateTime.now(),
//                                     );
//                                     fromdate = DateFormat('dd-MM-yyyy')
//                                         .format(selctedDatetimetemp!);
//                                     setState(() {});
//                                   },
//                                   child: Container(
//                                     width: MediaQuery.of(context).size.width *
//                                         0.45,
//                                     height: 45,
//                                     decoration: BoxDecoration(
//                                         borderRadius: BorderRadius.circular(5),
//                                         color: Colors.white),
//                                     child: Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Padding(
//                                           padding:
//                                               const EdgeInsets.only(left: 10),
//                                           child: Text(
//                                             fromdate,
//                                             style: const TextStyle(
//                                               fontSize: 14,
//                                               fontWeight: FontWeight.w400,
//                                               color: Colors.black,
//                                             ),
//                                           ),
//                                         ),
//                                         Container(
//                                           width: 40,
//                                           height: 40,
//                                           decoration: BoxDecoration(
//                                             borderRadius:
//                                                 BorderRadius.circular(2),
//                                             color: Colors.white,
//                                           ),
//                                           child: const Icon(
//                                             Icons.calendar_month,
//                                             color: Colors.grey,
//                                           ),
//                                         )
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                                 GestureDetector(
//                                   onTap: () async {
//                                     final toDateSelectTemp =
//                                         await showDatePicker(
//                                       context: context,
//                                       initialDate: DateTime.now(),
//                                       firstDate: DateTime(2000),
//                                       lastDate: DateTime(2100),
//                                     );
//                                     todate = DateFormat('dd-MM-yyyy')
//                                         .format(toDateSelectTemp!);
//                                     setState(() {});
//                                   },
//                                   child: Container(
//                                     width: MediaQuery.of(context).size.width *
//                                         0.45,
//                                     height: 45,
//                                     decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(5),
//                                       color: Colors.white,
//                                     ),
//                                     child: Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Padding(
//                                           padding:
//                                               const EdgeInsets.only(left: 10),
//                                           child: Text(
//                                             todate,
//                                           ),
//                                         ),
//                                         Container(
//                                           width: 40,
//                                           height: 40,
//                                           decoration: BoxDecoration(
//                                             borderRadius:
//                                                 BorderRadius.circular(5),
//                                             color: Colors.white,
//                                           ),
//                                           child: const Icon(
//                                             Icons.calendar_month,
//                                             color: Colors.grey,
//                                           ),
//                                         )
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 10,
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.only(left: 10, right: 10),
//                             child: Row(
//                               children: [
//                                 GestureDetector(
//                                   onTap: () {
//                                     showDialog(
//                                         context: context,
//                                         builder: (BuildContext context) {
//                                           return AlertDialog(
//                                             scrollable: true,
//                                             title: const Text('Staffs'),
//                                             content: SizedBox(
//                                               height: MediaQuery.of(context)
//                                                       .size
//                                                       .height *
//                                                   .32,
//                                               width: MediaQuery.of(context)
//                                                       .size
//                                                       .width *
//                                                   .8,
//                                               child: ListView.builder(
//                                                 shrinkWrap: true,
//                                                 itemCount: callHistory!
//                                                     .data!.staffList!.length,
//                                                 itemBuilder: (context, ind) {
//                                                   return InkWell(
//                                                     onTap: () {
//                                                       setState(() {
//                                                         assignStaff =
//                                                             callHistory!
//                                                                 .data!
//                                                                 .staffList![ind]
//                                                                 .staffName
//                                                                 .toString();
//                                                         assignStaffId =
//                                                             callHistory!
//                                                                 .data!
//                                                                 .staffList![ind]
//                                                                 .userId
//                                                                 .toString();
//                                                         Navigator.pop(
//                                                             context, true);
//                                                       });
//                                                     },
//                                                     child: SizedBox(
//                                                       height: 50,
//                                                       child: Text(
//                                                         callHistory!
//                                                             .data!
//                                                             .staffList![ind]
//                                                             .staffName
//                                                             .toString(),
//                                                         style: const TextStyle(
//                                                             fontSize: 18),
//                                                       ),
//                                                     ),
//                                                   );
//                                                 },
//                                               ),
//                                             ),
//                                           );
//                                         });
//                                   },
//                                   child: Container(
//                                     width:
//                                         MediaQuery.of(context).size.width * .45,
//                                     decoration: BoxDecoration(
//                                       color: Colors.white,
//                                       border: Border.all(color: Colors.white),
//                                       borderRadius: BorderRadius.circular(4),
//                                     ),
//                                     child: Center(
//                                         child: Padding(
//                                       padding: const EdgeInsets.symmetric(
//                                           horizontal: 16.0, vertical: 12.0),
//                                       child: Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.spaceBetween,
//                                         children: [
//                                           SizedBox(
//                                               width: MediaQuery.of(context)
//                                                       .size
//                                                       .width *
//                                                   0.35,
//                                               child: Text(
//                                                 assignStaff,
//                                                 overflow: TextOverflow.ellipsis,
//                                               )),
//                                         ],
//                                       ),
//                                     )),
//                                   ),
//                                 ),
//                                 // SizedBox(
//                                 //   width: MediaQuery.of(context).size.width *
//                                 //       0.45,
//                                 //   child: TextFormField(
//                                 //       onTap: () {
//                                 //         showDialog(
//                                 //             context: context,
//                                 //             builder: (BuildContext context) {
//                                 //               return AlertDialog(
//                                 //                 scrollable: true,
//                                 //                 title: const Text('Staffs'),
//                                 //                 content: ListView.builder(
//                                 //                   shrinkWrap: true,
//                                 //                   itemCount: callHistory!
//                                 //                       .data!
//                                 //                       .staffList!
//                                 //                       .length,
//                                 //                   itemBuilder:
//                                 //                       (context, ind) {
//                                 //                     return InkWell(
//                                 //                       onTap: () {
//                                 //                         setState(() {
//                                 //                           assignStaff =
//                                 //                               callHistory!
//                                 //                                   .data!
//                                 //                                   .staffList![
//                                 //                                       ind]
//                                 //                                   .staffName
//                                 //                                   .toString();
//                                 //                           assignStaffId =
//                                 //                               callHistory!
//                                 //                                   .data!
//                                 //                                   .staffList![
//                                 //                                       ind]
//                                 //                                   .userId
//                                 //                                   .toString();
//                                 //                           Navigator.pop(
//                                 //                               context, true);
//                                 //                         });
//                                 //                       },
//                                 //                       child: SizedBox(
//                                 //                         height: 50,
//                                 //                         child: Text(
//                                 //                           callHistory!
//                                 //                               .data!
//                                 //                               .staffList![ind]
//                                 //                               .staffName
//                                 //                               .toString(),
//                                 //                           style:
//                                 //                               const TextStyle(
//                                 //                                   fontSize:
//                                 //                                       18),
//                                 //                         ),
//                                 //                       ),
//                                 //                     );
//                                 //                   },
//                                 //                 ),
//                                 //               );
//                                 //             });
//                                 //       },
//                                 //       maxLines: 1,
//                                 //       readOnly: true,
//                                 //       keyboardType: TextInputType.text,
//                                 //       decoration: InputDecoration(
//                                 //           filled: true,
//                                 //           //<-- SEE HERE
//                                 //           fillColor: Colors.white,
//                                 //           suffixIcon: const Icon(
//                                 //             Icons.arrow_drop_down_circle,
//                                 //             color: Colors.grey,
//                                 //           ),
//                                 //           counterText: "",
//                                 //           hintText: assignStaff,
//                                 //           isDense: true,
//                                 //           border: OutlineInputBorder(
//                                 //
//                                 //               borderRadius:
//                                 //                   BorderRadius.circular(
//                                 //                       5)))),
//                                 // ),
//                                 const SizedBox(
//                                   width: 20,
//                                 ),
//                                 InkWell(
//                                   onTap: () {
//                                     setState(() {
//                                       search = true;
//                                       isSearch = true;
//                                       Common.showProgressDialog(
//                                           context, "Loading..");
//                                       getData();
//                                     });
//                                   },
//                                   child: Container(
//                                     width:
//                                         MediaQuery.of(context).size.width * 0.4,
//                                     height: 40,
//                                     decoration: BoxDecoration(
//                                       color: Colors.black,
//                                       borderRadius: BorderRadius.circular(10),
//                                     ),
//                                     child: const Center(
//                                       child: Text('Search',
//                                           style: TextStyle(
//                                               fontSize: 18,
//                                               color: Colors.white,
//                                               fontWeight: FontWeight.w500)),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 20,
//                           ),
//                           Padding(
//                             padding: const EdgeInsets.only(left: 10, right: 10),
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 InkWell(
//                                   onTap: () {
//                                     setState(() {
//                                       selectedIndex = 0;
//                                     });
//                                   },
//                                   child: Container(
//                                     width:
//                                         MediaQuery.of(context).size.width * .32,
//                                     height: 30,
//                                     decoration: BoxDecoration(
//                                         border: Border.all(
//                                             color: selectedIndex == 0
//                                                 ? Colors.grey
//                                                 : Colors.white,
//                                             width: 0),
//                                         color: selectedIndex == 0
//                                             ? const Color(0xFFd5f5f4)
//                                             : Colors.white,
//                                         borderRadius: const BorderRadius.all(
//                                             Radius.circular(6))),
//                                     child: Center(
//                                       child: Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.center,
//                                         children: [
//                                           Text(
//                                             'Call History (${callHistoryCount.toString()})',
//                                             style: TextStyle(
//                                               color: selectedIndex == 0
//                                                   ? const Color(0xFF3c9f9a)
//                                                   : const Color(0xFF717171),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 InkWell(
//                                   onTap: () async {
//                                     setState(() {
//                                       selectedIndex = 1;
//                                     });
//                                     getData();
//                                   },
//                                   child: Container(
//                                     width:
//                                         MediaQuery.of(context).size.width * .35,
//                                     height: 30,
//                                     decoration: BoxDecoration(
//                                         border: Border.all(
//                                             color: selectedIndex == 1
//                                                 ? Colors.grey
//                                                 : Colors.white,
//                                             width: 0),
//                                         color: selectedIndex == 1
//                                             ? const Color(0xFFd5f5f4)
//                                             : Colors.white,
//                                         borderRadius: const BorderRadius.all(
//                                             Radius.circular(6))),
//                                     child: Center(
//                                       child: Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.center,
//                                         children: [
//                                           Text(
//                                             'Followup History',
//                                             style: TextStyle(
//                                               color: selectedIndex == 1
//                                                   ? const Color(0xFF3c9f9a)
//                                                   : const Color(0xFF717171),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 InkWell(
//                                   onTap: () async {
//                                     setState(() {
//                                       selectedIndex = 2;
//                                     });
//                                     getData();
//                                   },
//                                   child: Container(
//                                     width:
//                                         MediaQuery.of(context).size.width * .25,
//                                     height: 30,
//                                     decoration: BoxDecoration(
//                                         border: Border.all(
//                                             color: selectedIndex == 2
//                                                 ? Colors.grey
//                                                 : Colors.white,
//                                             width: 0),
//                                         color: selectedIndex == 2
//                                             ? const Color(0xFFd5f5f4)
//                                             : Colors.white,
//                                         borderRadius: const BorderRadius.all(
//                                             Radius.circular(6))),
//                                     child: Center(
//                                       child: Row(
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.center,
//                                         children: [
//                                           Text(
//                                             'Call Log',
//                                             style: TextStyle(
//                                               color: selectedIndex == 2
//                                                   ? const Color(0xFF3c9f9a)
//                                                   : const Color(0xFF717171),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           ),
//                           const SizedBox(
//                             height: 10,
//                           ),
//                           selectedIndex == 0
//                               ? SizedBox(
//                                   child: callHistory!
//                                           .data!.callHistory!.isNotEmpty
//                                       ? Column(
//                                           children: [
//                                             ListView.builder(
//                                                 shrinkWrap: true,
//                                                 physics:
//                                                     const NeverScrollableScrollPhysics(),
//                                                 itemCount: callHistory!
//                                                     .data!.callHistory!.length,
//                                                 itemBuilder: (context, i) {
//                                                   return Column(
//                                                     children: [
//                                                       Container(
//                                                           width: MediaQuery.of(
//                                                                       context)
//                                                                   .size
//                                                                   .width *
//                                                               1,
//                                                           decoration:
//                                                               const BoxDecoration(
//                                                                   color: Colors
//                                                                       .white),
//                                                           child: Padding(
//                                                             padding:
//                                                                 const EdgeInsets
//                                                                     .only(
//                                                                     top: 10,
//                                                                     bottom: 10),
//                                                             child: Center(
//                                                                 child: Text(
//                                                               callHistory!
//                                                                   .data!
//                                                                   .callHistory![
//                                                                       i]
//                                                                   .date
//                                                                   .toString(),
//                                                               style: const TextStyle(
//                                                                   fontSize: 13,
//                                                                   fontWeight:
//                                                                       FontWeight
//                                                                           .bold),
//                                                             )),
//                                                           )),
//                                                       ListView.builder(
//                                                           shrinkWrap: true,
//                                                           physics:
//                                                               const NeverScrollableScrollPhysics(),
//                                                           itemCount:
//                                                               callHistory!
//                                                                   .data!
//                                                                   .callHistory![
//                                                                       i]
//                                                                   .history!
//                                                                   .length,
//                                                           itemBuilder:
//                                                               (context, ind) {
//                                                             return AudioItems(
//                                                               callHistory!
//                                                                   .data!
//                                                                   .callHistory![
//                                                                       i]
//                                                                   .history![ind]
//                                                                   .direction
//                                                                   .toString(),
//                                                               callHistory!
//                                                                   .data!
//                                                                   .callHistory![
//                                                                       i]
//                                                                   .history![ind]
//                                                                   .time
//                                                                   .toString(),
//                                                               callHistory!
//                                                                   .data!
//                                                                   .callHistory![
//                                                                       i]
//                                                                   .history![ind]
//                                                                   .isAttended!,
//                                                               callHistory!
//                                                                   .data!
//                                                                   .callHistory![
//                                                                       i]
//                                                                   .history![ind]
//                                                                   .calledTime
//                                                                   .toString(),
//                                                               callHistory!
//                                                                   .data!
//                                                                   .callHistory![
//                                                                       i]
//                                                                   .history![ind]
//                                                                   .status
//                                                                   .toString(),
//                                                               callHistory!
//                                                                   .data!
//                                                                   .callHistory![
//                                                                       i]
//                                                                   .history![ind]
//                                                                   .resourceURL
//                                                                   .toString(),
//                                                               callHistory!
//                                                                   .data!
//                                                                   .callHistory![
//                                                                       i]
//                                                                   .history![ind]
//                                                                   .callDurationHr
//                                                                   .toString(),
//                                                               widget
//                                                                   .accessCallRecord,
//                                                               callHistory!
//                                                                   .data!
//                                                                   .callHistory![
//                                                                       i]
//                                                                   .history![ind]
//                                                                   .clientName
//                                                                   .toString(),
//                                                               callHistory!
//                                                                   .data!
//                                                                   .callHistory![
//                                                                       i]
//                                                                   .history![ind]
//                                                                   .leadCategory
//                                                                   .toString(),
//                                                               callHistory!
//                                                                   .data!
//                                                                   .callHistory![
//                                                                       i]
//                                                                   .history![ind]
//                                                                   .callResult
//                                                                   .toString(),
//                                                               callHistory!
//                                                                   .data!
//                                                                   .callHistory![
//                                                                       i]
//                                                                   .history![ind]
//                                                                   .callHistoryImage
//                                                                   .toString(),
//                                                               fromdate
//                                                                   .toString(),
//                                                               todate.toString(),
//                                                               updateLeadPermission1,
//                                                               deleteLeadPermission1,
//                                                               cloudCallPermission1,
//                                                               callHistory!
//                                                                   .data!
//                                                                   .callHistory![
//                                                                       i]
//                                                                   .history![ind]
//                                                                   .callMasterId
//                                                                   .toString(),
//                                                               widget.token,
//                                                               widget.name,
//                                                               widget.userId,
//                                                             );
//                                                           }),
//                                                     ],
//                                                   );
//                                                 }),
//                                           ],
//                                         )
//                                       : SizedBox(
//                                           height: MediaQuery.of(context)
//                                                   .size
//                                                   .height *
//                                               0.55,
//                                           child: Column(
//                                             mainAxisAlignment:
//                                                 MainAxisAlignment.center,
//                                             crossAxisAlignment:
//                                                 CrossAxisAlignment.center,
//                                             children: [
//                                               SizedBox(
//                                                 width: 200,
//                                                 height: 200,
//                                                 child: Image.asset(
//                                                   "assets/icons/nodatafound.png",
//                                                 ),
//                                               ),
//                                               const Text(
//                                                 'Result Not Found',
//                                                 style: TextStyle(
//                                                     fontSize: 20,
//                                                     fontWeight:
//                                                         FontWeight.bold),
//                                               ),
//                                               const SizedBox(
//                                                 height: 10,
//                                               ),
//                                               const Text(
//                                                 'Whoops... this information is \n not available for a moment',
//                                                 style: TextStyle(fontSize: 15),
//                                               ),
//                                               const SizedBox(
//                                                 height: 25,
//                                               ),
//                                               InkWell(
//                                                 onTap: () {
//                                                   Navigator.of(context)
//                                                       .pushAndRemoveUntil(
//                                                           MaterialPageRoute(
//                                                               builder: (context) =>
//                                                                   Dashboard(widget
//                                                                       .token)),
//                                                           (Route<dynamic>
//                                                                   route) =>
//                                                               false);
//                                                 },
//                                                 child: Container(
//                                                   width: MediaQuery.of(context)
//                                                           .size
//                                                           .width *
//                                                       0.4,
//                                                   height: 40,
//                                                   decoration: BoxDecoration(
//                                                     color: Colors.black,
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                             10),
//                                                   ),
//                                                   child: const Center(
//                                                     child: Text('Go Back',
//                                                         style: TextStyle(
//                                                             fontSize: 15,
//                                                             color: Colors.white,
//                                                             fontWeight:
//                                                                 FontWeight
//                                                                     .w500)),
//                                                   ),
//                                                 ),
//                                               )
//                                             ],
//                                           ),
//                                         ))
//                               : selectedIndex == 1
//                                   ? SizedBox(
//                                       child: callHistory!
//                                               .data!.followupHistory!.isNotEmpty
//                                           ? ListView.builder(
//                                               shrinkWrap: true,
//                                               physics:
//                                                   const NeverScrollableScrollPhysics(),
//                                               itemCount: callHistory!.data!
//                                                   .followupHistory!.length,
//                                               itemBuilder: (context, ind) {
//                                                 return Stack(
//                                                   children: <Widget>[
//                                                     Padding(
//                                                       padding:
//                                                           const EdgeInsets.only(
//                                                               left: 50.0),
//                                                       child: InkWell(
//                                                         child: Card(
//                                                           margin:
//                                                               const EdgeInsets
//                                                                   .all(20.0),
//                                                           child: Container(
//                                                             width:
//                                                                 double.infinity,
//                                                             decoration:
//                                                                 BoxDecoration(
//                                                               borderRadius:
//                                                                   BorderRadius
//                                                                       .circular(
//                                                                           5),
//                                                               color: Colors
//                                                                   .green
//                                                                   .shade100,
//                                                               boxShadow: [
//                                                                 BoxShadow(
//                                                                   color: Colors
//                                                                       .grey
//                                                                       .withOpacity(
//                                                                           0.5),
//                                                                   spreadRadius:
//                                                                       4,
//                                                                   blurRadius: 6,
//                                                                   offset:
//                                                                       const Offset(
//                                                                           1, 1),
//                                                                 ),
//                                                               ],
//                                                             ),
//                                                             child: Padding(
//                                                               padding:
//                                                                   const EdgeInsets
//                                                                       .only(
//                                                                       left: 40),
//                                                               child: Column(
//                                                                 mainAxisAlignment:
//                                                                     MainAxisAlignment
//                                                                         .start,
//                                                                 crossAxisAlignment:
//                                                                     CrossAxisAlignment
//                                                                         .start,
//                                                                 children: [
//                                                                   const SizedBox(
//                                                                       height:
//                                                                           10),
//                                                                   Row(
//                                                                     mainAxisAlignment:
//                                                                         MainAxisAlignment
//                                                                             .spaceBetween,
//                                                                     crossAxisAlignment:
//                                                                         CrossAxisAlignment
//                                                                             .start,
//                                                                     children: [
//                                                                       Column(
//                                                                         children: [
//                                                                           SizedBox(
//                                                                             width:
//                                                                                 120,
//                                                                             child:
//                                                                                 Text(
//                                                                               callHistory!.data!.followupHistory![ind].clientName.toString(),
//                                                                               style: const TextStyle(fontWeight: FontWeight.bold),
//                                                                               maxLines: 2,
//                                                                               overflow: TextOverflow.ellipsis,
//                                                                             ),
//                                                                           ),
//                                                                           const SizedBox(
//                                                                             height:
//                                                                                 3,
//                                                                           ),
//                                                                           SizedBox(
//                                                                             width:
//                                                                                 120,
//                                                                             child:
//                                                                                 Text(
//                                                                               callHistory!.data!.followupHistory![ind].contactNumber1.toString(),
//                                                                               style: const TextStyle(fontWeight: FontWeight.w400),
//                                                                               maxLines: 2,
//                                                                               overflow: TextOverflow.ellipsis,
//                                                                             ),
//                                                                           ),
//                                                                         ],
//                                                                       ),
//                                                                       Padding(
//                                                                         padding: const EdgeInsets
//                                                                             .only(
//                                                                             right:
//                                                                                 10),
//                                                                         child:
//                                                                             SizedBox(
//                                                                           child:
//                                                                               Text(
//                                                                             callHistory!.data!.followupHistory![ind].calledTime.toString(),
//                                                                             style:
//                                                                                 const TextStyle(fontWeight: FontWeight.w400, color: Colors.green),
//                                                                             overflow:
//                                                                                 TextOverflow.ellipsis,
//                                                                           ),
//                                                                         ),
//                                                                       )
//                                                                     ],
//                                                                   ),
//                                                                   const SizedBox(
//                                                                     height: 5,
//                                                                   ),
//                                                                   Text(
//                                                                     'Called By: ${callHistory!.data!.followupHistory![ind].staffName}',
//                                                                     style: const TextStyle(
//                                                                         fontSize:
//                                                                             12,
//                                                                         fontWeight:
//                                                                             FontWeight.w400),
//                                                                   ),
//                                                                   const SizedBox(
//                                                                     height: 5,
//                                                                   ),
//                                                                   Text(
//                                                                     'Scheduled Date : ${callHistory!.data!.followupHistory![ind].scheduledDate}',
//                                                                     style: const TextStyle(
//                                                                         fontSize:
//                                                                             12,
//                                                                         fontWeight:
//                                                                             FontWeight.w400),
//                                                                   ),
//                                                                   const SizedBox(
//                                                                     height: 5,
//                                                                   ),
//                                                                   Text(
//                                                                     'Remark:${callHistory!.data!.followupHistory![ind].remarks}',
//                                                                     style: const TextStyle(
//                                                                         fontSize:
//                                                                             12,
//                                                                         fontWeight:
//                                                                             FontWeight.w400),
//                                                                   ),
//                                                                   const SizedBox(
//                                                                     height: 5,
//                                                                   ),
//                                                                   Row(
//                                                                     mainAxisAlignment:
//                                                                         MainAxisAlignment
//                                                                             .spaceBetween,
//                                                                     crossAxisAlignment:
//                                                                         CrossAxisAlignment
//                                                                             .start,
//                                                                     children: [
//                                                                       Row(
//                                                                         children: [
//                                                                           const Text(
//                                                                             'Status :',
//                                                                             style:
//                                                                                 TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
//                                                                           ),
//                                                                           const SizedBox(
//                                                                             width:
//                                                                                 10,
//                                                                           ),
//                                                                           Container(
//                                                                             decoration:
//                                                                                 BoxDecoration(
//                                                                               // color: _colors[int.parse(callHistory!.data!.followupHistory![ind].callResultId.toString())], borderRadius: BorderRadius.circular(5)
//                                                                               color: (() {
//                                                                                 final callResultId = callHistory?.data?.followupHistory?[ind].callResultId;
//                                                                                 final id = int.tryParse(callResultId?.toString() ?? '');
//                                                                                 if (id != null && id >= 0 && id < _colors.length) {
//                                                                                   return _colors[id];
//                                                                                 } else {
//                                                                                   return Colors.grey;
//                                                                                 }
//                                                                               })(),
//                                                                               borderRadius: BorderRadius.circular(5),
//                                                                             ),
//                                                                             child:
//                                                                                 Padding(
//                                                                               padding: const EdgeInsets.only(left: 5, right: 5, top: 2, bottom: 2),
//                                                                               child: Text(
//                                                                                 callHistory!.data!.followupHistory![ind].callResult.toString(),
//                                                                                 style: const TextStyle(fontSize: 13, color: Colors.white, fontWeight: FontWeight.w500),
//                                                                               ),
//                                                                             ),
//                                                                           ),
//                                                                           const SizedBox(
//                                                                             width:
//                                                                                 10,
//                                                                           ),
//                                                                         ],
//                                                                       ),
//                                                                     ],
//                                                                   ),
//                                                                   const SizedBox(
//                                                                     height: 5,
//                                                                   ),
//                                                                   callHistory!
//                                                                               .data!
//                                                                               .followupHistory![ind]
//                                                                               .reason !=
//                                                                           ''
//                                                                       ? Padding(
//                                                                           padding: const EdgeInsets
//                                                                               .only(
//                                                                               bottom: 8),
//                                                                           child:
//                                                                               Text(
//                                                                             'Reason: ${callHistory!.data!.followupHistory![ind].reason}',
//                                                                             style: const TextStyle(
//                                                                                 fontSize: 12,
//                                                                                 color: Colors.black,
//                                                                                 fontWeight: FontWeight.w400),
//                                                                           ),
//                                                                         )
//                                                                       : const SizedBox(),
//                                                                   callHistory!
//                                                                               .data!
//                                                                               .followupHistory![ind]
//                                                                               .callResponse !=
//                                                                           ''
//                                                                       ? Text(
//                                                                           'Call Response : ${callHistory!.data!.followupHistory![ind].callResponse}',
//                                                                           style: const TextStyle(
//                                                                               fontSize: 12,
//                                                                               color: Colors.black,
//                                                                               fontWeight: FontWeight.w400),
//                                                                         )
//                                                                       : const SizedBox(),
//                                                                   const SizedBox(
//                                                                     height: 10,
//                                                                   ),
//                                                                 ],
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     Positioned(
//                                                       top: 0.0,
//                                                       bottom: 0.0,
//                                                       left: 35.0,
//                                                       child: Container(
//                                                         height: double.infinity,
//                                                         width: 1.0,
//                                                         color: Colors.blue,
//                                                       ),
//                                                     ),
//                                                     Positioned(
//                                                       top: 30.0,
//                                                       left: 15.0,
//                                                       child: Container(
//                                                         height: 30.0,
//                                                         width: 80.0,
//                                                         decoration:
//                                                             const BoxDecoration(
//                                                           boxShadow: [
//                                                             BoxShadow(
//                                                                 color:
//                                                                     Colors.grey,
//                                                                 blurRadius: 5,
//                                                                 offset: Offset(
//                                                                     1, 1)),
//                                                           ],
//                                                           color: Colors.white,
//                                                           borderRadius:
//                                                               BorderRadius.all(
//                                                                   Radius
//                                                                       .circular(
//                                                                           10)),
//                                                         ),
//                                                         child: Center(
//                                                             child: Text(
//                                                           callHistory!
//                                                               .data!
//                                                               .followupHistory![
//                                                                   ind]
//                                                               .calledDate
//                                                               .toString(),
//                                                         )),
//                                                       ),
//                                                     )
//                                                   ],
//                                                 );
//                                               })
//                                           : SizedBox(
//                                               height: MediaQuery.of(context)
//                                                       .size
//                                                       .height *
//                                                   0.55,
//                                               child: Column(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment.center,
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.center,
//                                                 children: [
//                                                   SizedBox(
//                                                     width: 200,
//                                                     height: 200,
//                                                     child: Image.asset(
//                                                       "assets/icons/nodatafound.png",
//                                                     ),
//                                                   ),
//                                                   const Text(
//                                                     'Result Not Found',
//                                                     style: TextStyle(
//                                                         fontSize: 20,
//                                                         fontWeight:
//                                                             FontWeight.bold),
//                                                   ),
//                                                   const SizedBox(
//                                                     height: 10,
//                                                   ),
//                                                   const Text(
//                                                     'Whoops... this information is \n not available for a moment',
//                                                     style:
//                                                         TextStyle(fontSize: 15),
//                                                   ),
//                                                   const SizedBox(
//                                                     height: 25,
//                                                   ),
//                                                   InkWell(
//                                                     onTap: () {
//                                                       Navigator.of(context)
//                                                           .pushAndRemoveUntil(
//                                                               MaterialPageRoute(
//                                                                   builder: (context) =>
//                                                                       Dashboard(
//                                                                           widget
//                                                                               .token)),
//                                                               (Route<dynamic>
//                                                                       route) =>
//                                                                   false);
//                                                     },
//                                                     child: Container(
//                                                       width:
//                                                           MediaQuery.of(context)
//                                                                   .size
//                                                                   .width *
//                                                               0.4,
//                                                       height: 40,
//                                                       decoration: BoxDecoration(
//                                                         color: Colors.black,
//                                                         borderRadius:
//                                                             BorderRadius
//                                                                 .circular(10),
//                                                       ),
//                                                       child: const Center(
//                                                         child: Text('Go Back',
//                                                             style: TextStyle(
//                                                                 fontSize: 15,
//                                                                 color: Colors
//                                                                     .white,
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .w500)),
//                                                       ),
//                                                     ),
//                                                   )
//                                                 ],
//                                               ),
//                                             ))
//                                   : SizedBox(
//                                       child: callHistory!
//                                               .data!.phoneCallLog!.isNotEmpty
//                                           ? ListView.builder(
//                                               shrinkWrap: true,
//                                               itemCount: callHistory!
//                                                   .data!.phoneCallLog!.length,
//                                               physics:
//                                                   const NeverScrollableScrollPhysics(),
//                                               itemBuilder: (context, index) {
//                                                 return InkWell(
//                                                     child: Padding(
//                                                   padding:
//                                                       const EdgeInsets.only(
//                                                           left: 10,
//                                                           right: 10,
//                                                           bottom: 10),
//                                                   child: Container(
//                                                     width:
//                                                         MediaQuery.of(context)
//                                                                 .size
//                                                                 .width *
//                                                             1,
//                                                     decoration: BoxDecoration(
//                                                       color: Colors.white,
//                                                       boxShadow: const [
//                                                         BoxShadow(
//                                                           color: Colors.grey,
//                                                           offset:
//                                                               Offset(2.0, 2.0),
//                                                         )
//                                                       ],
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               10),
//                                                     ),
//                                                     child: Column(
//                                                       children: [
//                                                         Padding(
//                                                           padding:
//                                                               const EdgeInsets
//                                                                   .only(
//                                                                   top: 10,
//                                                                   right: 10,
//                                                                   left: 10),
//                                                           child: Column(
//                                                             mainAxisAlignment:
//                                                                 MainAxisAlignment
//                                                                     .start,
//                                                             crossAxisAlignment:
//                                                                 CrossAxisAlignment
//                                                                     .start,
//                                                             children: [
//                                                               Row(
//                                                                 children: [
//                                                                   Container(
//                                                                     constraints:
//                                                                         const BoxConstraints(
//                                                                       maxHeight:
//                                                                           60,
//                                                                     ),
//                                                                     child:
//                                                                         Container(
//                                                                       constraints:
//                                                                           const BoxConstraints(
//                                                                         minHeight:
//                                                                             20,
//                                                                         minWidth:
//                                                                             20,
//                                                                         maxHeight:
//                                                                             50,
//                                                                         maxWidth:
//                                                                             50,
//                                                                       ),
//                                                                       decoration:
//                                                                           BoxDecoration(
//                                                                         border: Border.all(
//                                                                             color:
//                                                                                 Colors.white,
//                                                                             width: 0),
//                                                                         boxShadow: const [
//                                                                           BoxShadow(
//                                                                               color: Colors.grey,
//                                                                               blurRadius: 5,
//                                                                               offset: Offset(1, 1)),
//                                                                         ],
//                                                                         color: Colors
//                                                                             .white,
//                                                                         shape: BoxShape
//                                                                             .circle,
//                                                                         image: const DecorationImage(
//                                                                             fit:
//                                                                                 BoxFit.cover,
//                                                                             image: AssetImage('assets/main/avatar.png')),
//                                                                       ),
//                                                                     ),
//                                                                   ),
//                                                                   const SizedBox(
//                                                                     width: 20,
//                                                                   ),
//                                                                   Column(
//                                                                     mainAxisAlignment:
//                                                                         MainAxisAlignment
//                                                                             .center,
//                                                                     crossAxisAlignment:
//                                                                         CrossAxisAlignment
//                                                                             .start,
//                                                                     children: [
//                                                                       Text(
//                                                                         callHistory!
//                                                                             .data!
//                                                                             .phoneCallLog![index]
//                                                                             .name
//                                                                             .toString(),
//                                                                         style: const TextStyle(
//                                                                             fontSize:
//                                                                                 16,
//                                                                             fontWeight:
//                                                                                 FontWeight.w500),
//                                                                       ),
//                                                                       const SizedBox(
//                                                                         height:
//                                                                             3,
//                                                                       ),
//                                                                       Text(
//                                                                         callHistory!
//                                                                             .data!
//                                                                             .phoneCallLog![index]
//                                                                             .phoneNumber
//                                                                             .toString(),
//                                                                         style: const TextStyle(
//                                                                             fontSize:
//                                                                                 15,
//                                                                             fontWeight:
//                                                                                 FontWeight.w400),
//                                                                       ),
//                                                                     ],
//                                                                   ),
//                                                                 ],
//                                                               ),
//                                                               const SizedBox(
//                                                                 height: 10,
//                                                               ),
//                                                               Row(
//                                                                 mainAxisAlignment:
//                                                                     MainAxisAlignment
//                                                                         .spaceBetween,
//                                                                 children: [
//                                                                   Row(
//                                                                     children: [
//                                                                       Image.asset(
//                                                                           "assets/icons/calendar.png",
//                                                                           width:
//                                                                               20),
//                                                                       const SizedBox(
//                                                                         width:
//                                                                             15,
//                                                                       ),
//                                                                       Text(
//                                                                         callHistory!
//                                                                             .data!
//                                                                             .phoneCallLog![index]
//                                                                             .dateTime
//                                                                             .toString(),
//                                                                       ),
//                                                                     ],
//                                                                   ),
//                                                                   Row(
//                                                                     children: [
//                                                                       const Icon(
//                                                                           Icons
//                                                                               .timer_outlined),
//                                                                       const SizedBox(
//                                                                         width:
//                                                                             10,
//                                                                       ),
//                                                                       Padding(
//                                                                         padding: const EdgeInsets
//                                                                             .only(
//                                                                             right:
//                                                                                 10),
//                                                                         child:
//                                                                             Text(
//                                                                           callHistory!
//                                                                               .data!
//                                                                               .phoneCallLog![index]
//                                                                               .duration
//                                                                               .toString()
//                                                                               .split('.')[0]
//                                                                               .padLeft(8, '0'),
//                                                                           style: const TextStyle(
//                                                                               fontSize: 15,
//                                                                               color: Colors.green),
//                                                                         ),
//                                                                       ),
//                                                                     ],
//                                                                   ),
//                                                                 ],
//                                                               ),
//                                                               const SizedBox(
//                                                                 height: 5,
//                                                               ),
//                                                               Row(
//                                                                 mainAxisAlignment:
//                                                                     MainAxisAlignment
//                                                                         .spaceBetween,
//                                                                 children: [
//                                                                   Text(
//                                                                     'Type  : ${callHistory!.data!.phoneCallLog![index].callType}',
//                                                                   ),
//                                                                   Container(
//                                                                     decoration: BoxDecoration(
//                                                                         color: Colors
//                                                                             .grey
//                                                                             .shade300,
//                                                                         borderRadius:
//                                                                             BorderRadius.circular(5)),
//                                                                     child:
//                                                                         const Padding(
//                                                                       padding: EdgeInsets.only(
//                                                                           left:
//                                                                               10,
//                                                                           right:
//                                                                               10,
//                                                                           top:
//                                                                               5,
//                                                                           bottom:
//                                                                               5),
//                                                                       child:
//                                                                           Text(
//                                                                         'SIM 1',
//                                                                       ),
//                                                                     ),
//                                                                   ),
//                                                                 ],
//                                                               ),
//                                                               const SizedBox(
//                                                                 height: 10,
//                                                               )
//                                                               // Text(
//                                                               //     'ACCOUNT ID : ${_callLogEntries.elementAt(indexStaff).phoneAccountId}',
//                                                               //     ),
//                                                             ],
//                                                           ),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                                 ));
//                                               })
//                                           : SizedBox(
//                                               height: MediaQuery.of(context)
//                                                       .size
//                                                       .height *
//                                                   0.55,
//                                               child: Column(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment.center,
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.center,
//                                                 children: [
//                                                   SizedBox(
//                                                     width: 200,
//                                                     height: 200,
//                                                     child: Image.asset(
//                                                       "assets/icons/nodatafound.png",
//                                                     ),
//                                                   ),
//                                                   const Text(
//                                                     'Result Not Found',
//                                                     style: TextStyle(
//                                                         fontSize: 20,
//                                                         fontWeight:
//                                                             FontWeight.bold),
//                                                   ),
//                                                   const SizedBox(
//                                                     height: 10,
//                                                   ),
//                                                   const Text(
//                                                     'Whoops... this information is \n not available for a moment',
//                                                     style:
//                                                         TextStyle(fontSize: 15),
//                                                   ),
//                                                   const SizedBox(
//                                                     height: 25,
//                                                   ),
//                                                   InkWell(
//                                                     onTap: () {
//                                                       Navigator.of(context)
//                                                           .pushAndRemoveUntil(
//                                                               MaterialPageRoute(
//                                                                   builder: (context) =>
//                                                                       Dashboard(
//                                                                           widget
//                                                                               .token)),
//                                                               (Route<dynamic>
//                                                                       route) =>
//                                                                   false);
//                                                     },
//                                                     child: Container(
//                                                       width:
//                                                           MediaQuery.of(context)
//                                                                   .size
//                                                                   .width *
//                                                               0.4,
//                                                       height: 40,
//                                                       decoration: BoxDecoration(
//                                                         color: Colors.black,
//                                                         borderRadius:
//                                                             BorderRadius
//                                                                 .circular(10),
//                                                       ),
//                                                       child: const Center(
//                                                         child: Text('Go Back',
//                                                             style: TextStyle(
//                                                                 fontSize: 15,
//                                                                 color: Colors
//                                                                     .white,
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .w500)),
//                                                       ),
//                                                     ),
//                                                   )
//                                                 ],
//                                               ),
//                                             ))
//                         ],
//                       ),
//                     )
//                   : Center(
//                       child: Lottie.asset('assets/main/loading.json',
//                           fit: BoxFit.fill),
//                     ),
//             )
//           : Scaffold(
//               backgroundColor: Colors.white,
//               body: SizedBox(
//                 width: MediaQuery.of(context).size.width * 1,
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     Container(
//                       width: 300,
//                       height: 300,
//                       decoration: const BoxDecoration(
//                         image: DecorationImage(
//                           image: AssetImage('assets/icons/noNetwork.jpg'),
//                           fit: BoxFit.cover,
//                         ),
//                       ),
//                     ),
//                     const Text(
//                       'No Network Found !',
//                       style:
//                           TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                     ),
//                     const SizedBox(
//                       height: 15,
//                     ),
//                     InkWell(
//                       onTap: () {
//                         getData();
//                       },
//                       child: SizedBox(
//                         width: 120,
//                         height: 35,
//                         child: Padding(
//                           padding: const EdgeInsets.all(1.5),
//                           child: Container(
//                             decoration: BoxDecoration(
//                               color: Colors.grey.shade400,
//                               borderRadius: BorderRadius.circular(5),
//                             ),
//                             child: const Center(
//                               child: Text(
//                                 'Try Again',
//                                 style: TextStyle(
//                                     color: Colors.black,
//                                     fontSize: 13,
//                                     fontWeight: FontWeight.bold),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               )),
//     );
//   }
// }

// // ignore: must_be_immutable
///above is old code 
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:intl/intl.dart';
import 'package:login2/screens/leadManagement/playWidget.dart';
import 'package:lottie/lottie.dart';
import 'package:login2/core/theme/app_colors.dart';
import '../../core/common.dart';
import '../../models/callLogs/callLogHistoryModel.dart';
import '../../models/lead_management/callHistoryModel.dart';
import '../../screens/leadManagement/dashboard.dart';
import '../../service/service.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CallHistoryPage extends StatefulWidget {
  String token;
  String name;
  String userId;
  bool accessCallRecord;

  CallHistoryPage(this.token, this.name, this.userId, this.accessCallRecord,
      {super.key});

  @override
  State<CallHistoryPage> createState() => _CallHistoryPageState();
}

class _CallHistoryPageState extends State<CallHistoryPage> {
  CallHistoryModel? callHistory;
  String fromdate = DateFormat('dd-MM-yyyy').format(DateTime.now());
  String todate = DateFormat('dd-MM-yyyy').format(DateTime.now());
  CallLogHistoryModel? logHistory;
  String assignStaff = 'Assign Staff';
  String assignStaffId = '';
  bool? result = true;
  bool? result1 = true;
  bool search = false;
  bool isSearch = true;
  int selectedIndex = 0;
  int callHistoryCount = 0;
  //final GlobalKey<AudioItemsState> _keyChild1 = GlobalKey();
  String updateLeadPermission = '';
  String deleteLeadPermission = '';
  String cloudCallPermission = '';
  bool updateLeadPermission1 = false;
  bool deleteLeadPermission1 = false;
  bool cloudCallPermission1 = false;
  final List<Color> _colors = [
    AppColors.primaryColor,
    AppColors.secondaryColor,
    AppColors.primaryDark,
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
    AppColors.primaryColor,
    AppColors.secondaryColor,
    AppColors.primaryDark,
    AppColors.success,
    AppColors.error,
    AppColors.warning,
  ];

  @override
  void initState() {
    super.initState();
    getData();
  }

  getData() async {
    if (search == false) {
      assignStaff = widget.name;
      assignStaffId = widget.userId;
    }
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
    updateLeadPermission = await Common.getSharedPref("updateLeadPermission");
    deleteLeadPermission = await Common.getSharedPref("deleteLeadPermission");
    cloudCallPermission = await Common.getSharedPref("cloudCallPermission");
    if (updateLeadPermission == 'true') {
      updateLeadPermission1 = true;
    }
    if (deleteLeadPermission == 'true') {
      deleteLeadPermission1 = true;
    }
    if (cloudCallPermission == 'true') {
      cloudCallPermission1 = true;
    }
    callHistory = await HttpService.callHistory(
        widget.token, assignStaffId, fromdate, todate);
    if (callHistory != null) {
      setState(() {
        isSearch = false;
      });
    }
    callHistoryCount = 0;
    getHistoryCount();

    // logHistory = await HttpService.callLogHistory(
    //     widget.token, fromdate, todate, assignStaffId);
    // if (logHistory != null) {
    //   setState(() {
    //     if (isSearch == false) {
    //       Navigator.of(context).pop();
    //     }
    //   });
    // }
  }

  getHistoryCount() {
    for (int i = 0; i < callHistory!.data!.callHistory!.length; i++) {
      callHistoryCount =
          callHistoryCount + callHistory!.data!.callHistory![i].history!.length;
    }
  }

  Widget _emptyStateCard(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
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
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              width: 170,
              height: 170,
              child: Image.asset(
                "assets/icons/nodatafound.png",
              ),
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
                onPressed: () {
                  Navigator.of(context).pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (context) => Dashboard(widget.token),
                    ),
                    (Route<dynamic> route) => false,
                  );
                },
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.primaryColor,
      backgroundColor: Colors.white,
      onRefresh: () async {
        getData();
        return;
      },
      child: result1 == true
          ? Scaffold(
              backgroundColor: AppColors.screenBg,
              appBar: PreferredSize(
                preferredSize:
                    Size.fromHeight(MediaQuery.of(context).size.height * 0.08),
                child: Container(
                  padding:
                      EdgeInsets.only(top: MediaQuery.of(context).padding.top),
                  decoration: const BoxDecoration(
                    gradient: AppColors.primaryGradient,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 10.0, top: 10.0, bottom: 10.0, right: 10),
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
                              'Call History',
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
              body: callHistory != null && isSearch == false
                  ? SingleChildScrollView(
                      padding: const EdgeInsets.only(bottom: 24),
                      child: Column(
                        children: [
                          // FILTER SECTION CARD
                          Container(
                            color: Colors.white,
                            padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () async {
                                          final selctedDatetimetemp =
                                              await showDatePicker(
                                            context: context,
                                            initialDate: DateTime(
                                              DateTime.now().year,
                                              DateTime.now().month,
                                              1,
                                            ),
                                            firstDate: DateTime(2000),
                                            lastDate: DateTime.now(),
                                          );
                                          fromdate = DateFormat('dd-MM-yyyy')
                                              .format(selctedDatetimetemp!);
                                          setState(() {});
                                        },
                                        child: Container(
                                          height: 42,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(11),
                                            color: AppColors.screenBg,
                                            border: Border.all(
                                              color: AppColors.outlineVariant,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                fromdate,
                                                style: const TextStyle(
                                                  fontSize: 12.5,
                                                  fontWeight: FontWeight.w600,
                                                  color: AppColors.onSurface,
                                                ),
                                              ),
                                              const Icon(
                                                Icons.calendar_month_outlined,
                                                size: 18,
                                                color: AppColors.primaryColor,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () async {
                                          final toDateSelectTemp =
                                              await showDatePicker(
                                            context: context,
                                            initialDate: DateTime.now(),
                                            firstDate: DateTime(2000),
                                            lastDate: DateTime(2100),
                                          );
                                          todate = DateFormat('dd-MM-yyyy')
                                              .format(toDateSelectTemp!);
                                          setState(() {});
                                        },
                                        child: Container(
                                          height: 42,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(11),
                                            color: AppColors.screenBg,
                                            border: Border.all(
                                              color: AppColors.outlineVariant,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                todate,
                                                style: const TextStyle(
                                                  fontSize: 12.5,
                                                  fontWeight: FontWeight.w600,
                                                  color: AppColors.onSurface,
                                                ),
                                              ),
                                              const Icon(
                                                Icons.calendar_month_outlined,
                                                size: 18,
                                                color: AppColors.primaryColor,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          showDialog(
                                            context: context,
                                            builder: (BuildContext ctx) {
                                              return AlertDialog(
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                ),
                                                scrollable: true,
                                                title: const Text(
                                                  'Staffs',
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                                content: SizedBox(
                                                  height: MediaQuery.of(context)
                                                          .size
                                                          .height *
                                                      .32,
                                                  width: MediaQuery.of(context)
                                                          .size
                                                          .width *
                                                      .8,
                                                  child: ListView.separated(
                                                    shrinkWrap: true,
                                                    itemCount: callHistory!
                                                        .data!.staffList!.length,
                                                    separatorBuilder: (_, __) =>
                                                        const Divider(
                                                      height: 1,
                                                      color: AppColors
                                                          .outlineVariant,
                                                    ),
                                                    itemBuilder:
                                                        (context, ind) {
                                                      return InkWell(
                                                        onTap: () {
                                                          setState(() {
                                                            assignStaff =
                                                                callHistory!
                                                                    .data!
                                                                    .staffList![
                                                                        ind]
                                                                    .staffName
                                                                    .toString();
                                                            assignStaffId =
                                                                callHistory!
                                                                    .data!
                                                                    .staffList![
                                                                        ind]
                                                                    .userId
                                                                    .toString();
                                                            Navigator.pop(
                                                                ctx, true);
                                                          });
                                                        },
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                            vertical: 12,
                                                            horizontal: 4,
                                                          ),
                                                          child: Text(
                                                            callHistory!
                                                                .data!
                                                                .staffList![ind]
                                                                .staffName
                                                                .toString(),
                                                            style:
                                                                const TextStyle(
                                                              fontSize: 14.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              color: AppColors
                                                                  .onSurface,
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
                                        child: Container(
                                          height: 42,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10),
                                          decoration: BoxDecoration(
                                            color: AppColors.screenBg,
                                            border: Border.all(
                                              color: AppColors.outlineVariant,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(11),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  assignStaff,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 12.5,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppColors.onSurface,
                                                  ),
                                                ),
                                              ),
                                              const Icon(
                                                Icons
                                                    .arrow_drop_down_circle_outlined,
                                                size: 18,
                                                color: AppColors.secondaryColor,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    // SizedBox(
                                    //   width: MediaQuery.of(context).size.width *
                                    //       0.45,
                                    //   child: TextFormField(
                                    //       onTap: () {
                                    //         showDialog(
                                    //             context: context,
                                    //             builder: (BuildContext context) {
                                    //               return AlertDialog(
                                    //                 scrollable: true,
                                    //                 title: const Text('Staffs'),
                                    //                 content: ListView.builder(
                                    //                   shrinkWrap: true,
                                    //                   itemCount: callHistory!
                                    //                       .data!
                                    //                       .staffList!
                                    //                       .length,
                                    //                   itemBuilder:
                                    //                       (context, ind) {
                                    //                     return InkWell(
                                    //                       onTap: () {
                                    //                         setState(() {
                                    //                           assignStaff =
                                    //                               callHistory!
                                    //                                   .data!
                                    //                                   .staffList![
                                    //                                       ind]
                                    //                                   .staffName
                                    //                                   .toString();
                                    //                           assignStaffId =
                                    //                               callHistory!
                                    //                                   .data!
                                    //                                   .staffList![
                                    //                                       ind]
                                    //                                   .userId
                                    //                                   .toString();
                                    //                           Navigator.pop(
                                    //                               context, true);
                                    //                         });
                                    //                       },
                                    //                       child: SizedBox(
                                    //                         height: 50,
                                    //                         child: Text(
                                    //                           callHistory!
                                    //                               .data!
                                    //                               .staffList![ind]
                                    //                               .staffName
                                    //                               .toString(),
                                    //                           style:
                                    //                               const TextStyle(
                                    //                                   fontSize:
                                    //                                       18),
                                    //                         ),
                                    //                       ),
                                    //                     );
                                    //                   },
                                    //                 ),
                                    //               );
                                    //             });
                                    //       },
                                    //       maxLines: 1,
                                    //       readOnly: true,
                                    //       keyboardType: TextInputType.text,
                                    //       decoration: InputDecoration(
                                    //           filled: true,
                                    //           //<-- SEE HERE
                                    //           fillColor: Colors.white,
                                    //           suffixIcon: const Icon(
                                    //             Icons.arrow_drop_down_circle,
                                    //             color: Colors.grey,
                                    //           ),
                                    //           counterText: "",
                                    //           hintText: assignStaff,
                                    //           isDense: true,
                                    //           border: OutlineInputBorder(
                                    //
                                    //               borderRadius:
                                    //                   BorderRadius.circular(
                                    //                       5)))),
                                    // ),
                                    const SizedBox(width: 8),
                                    SizedBox(
                                      height: 42,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor:
                                              AppColors.buttonPrimaryBg,
                                          foregroundColor:
                                              AppColors.buttonPrimaryFg,
                                          elevation: 0,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 22),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(11),
                                          ),
                                        ),
                                        onPressed: () {
                                          setState(() {
                                            search = true;
                                            isSearch = true;
                                            Common.showProgressDialog(
                                                context, "Loading..");
                                            getData();
                                          });
                                        },
                                        child: const Text(
                                          'Search',
                                          style: TextStyle(
                                            fontSize: 13.5,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),

                                // SEGMENTED SUB-TABS
                                Row(
                                  children: [
                                    Expanded(
                                      child: InkWell(
                                        borderRadius: BorderRadius.circular(9),
                                        onTap: () {
                                          setState(() {
                                            selectedIndex = 0;
                                          });
                                        },
                                        child: Container(
                                          height: 34,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: selectedIndex == 0
                                                  ? AppColors.primaryColor
                                                  : AppColors.outlineVariant,
                                            ),
                                            color: selectedIndex == 0
                                                ? AppColors.primaryContainer
                                                : AppColors.screenBg,
                                            borderRadius:
                                                BorderRadius.circular(9),
                                          ),
                                          child: Center(
                                            child: Text(
                                              'Call History (${callHistoryCount.toString()})',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w700,
                                                color: selectedIndex == 0
                                                    ? AppColors.primaryDark
                                                    : AppColors
                                                        .onSurfaceVariant,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: InkWell(
                                        borderRadius: BorderRadius.circular(9),
                                        onTap: () async {
                                          setState(() {
                                            selectedIndex = 1;
                                          });
                                          getData();
                                        },
                                        child: Container(
                                          height: 34,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: selectedIndex == 1
                                                  ? AppColors.primaryColor
                                                  : AppColors.outlineVariant,
                                            ),
                                            color: selectedIndex == 1
                                                ? AppColors.primaryContainer
                                                : AppColors.screenBg,
                                            borderRadius:
                                                BorderRadius.circular(9),
                                          ),
                                          child: Center(
                                            child: Text(
                                              'Followup History',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w700,
                                                color: selectedIndex == 1
                                                    ? AppColors.primaryDark
                                                    : AppColors
                                                        .onSurfaceVariant,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: InkWell(
                                        borderRadius: BorderRadius.circular(9),
                                        onTap: () async {
                                          setState(() {
                                            selectedIndex = 2;
                                          });
                                          getData();
                                        },
                                        child: Container(
                                          height: 34,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: selectedIndex == 2
                                                  ? AppColors.primaryColor
                                                  : AppColors.outlineVariant,
                                            ),
                                            color: selectedIndex == 2
                                                ? AppColors.primaryContainer
                                                : AppColors.screenBg,
                                            borderRadius:
                                                BorderRadius.circular(9),
                                          ),
                                          child: Center(
                                            child: Text(
                                              'Call Log',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w700,
                                                color: selectedIndex == 2
                                                    ? AppColors.primaryDark
                                                    : AppColors
                                                        .onSurfaceVariant,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const Divider(
                              height: 1, color: AppColors.outlineVariant),
                          const SizedBox(height: 10),

                          selectedIndex == 0
                              ? SizedBox(
                                  child: callHistory!
                                          .data!.callHistory!.isNotEmpty
                                      ? ListView.builder(
                                          shrinkWrap: true,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          itemCount: callHistory!
                                              .data!.callHistory!.length,
                                          itemBuilder: (context, i) {
                                            final dayGroup = callHistory!
                                                .data!.callHistory![i];
                                            return Column(
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.fromLTRB(
                                                          12, 4, 12, 8),
                                                  child: Container(
                                                    width: double.infinity,
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 8,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: AppColors
                                                          .primaryContainer,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                      border: Border.all(
                                                        color: AppColors
                                                            .outlineVariant,
                                                      ),
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        dayGroup.date.toString(),
                                                        style: const TextStyle(
                                                          fontSize: 12.5,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                          color: AppColors
                                                              .primaryDark,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                ListView.builder(
                                                  shrinkWrap: true,
                                                  physics:
                                                      const NeverScrollableScrollPhysics(),
                                                  itemCount:
                                                      dayGroup.history!.length,
                                                  itemBuilder: (context, ind) {
                                                    final item =
                                                        dayGroup.history![ind];
                                                    return AudioItems(
                                                      item.direction.toString(),
                                                      item.time.toString(),
                                                      item.isAttended!,
                                                      item.calledTime.toString(),
                                                      item.status.toString(),
                                                      item.resourceURL.toString(),
                                                      item.callDurationHr
                                                          .toString(),
                                                      widget.accessCallRecord,
                                                      item.clientName.toString(),
                                                      item.leadCategory
                                                          .toString(),
                                                      item.callResult.toString(),
                                                      item.callHistoryImage
                                                          .toString(),
                                                      fromdate.toString(),
                                                      todate.toString(),
                                                      updateLeadPermission1,
                                                      deleteLeadPermission1,
                                                      cloudCallPermission1,
                                                      item.callMasterId
                                                          .toString(),
                                                      widget.token,
                                                      widget.name,
                                                      widget.userId,
                                                    );
                                                  },
                                                ),
                                              ],
                                            );
                                          },
                                        )
                                      : _emptyStateCard(context),
                                )
                              : selectedIndex == 1
                                  ? SizedBox(
                                      child: callHistory!
                                              .data!.followupHistory!.isNotEmpty
                                          ? ListView.builder(
                                              shrinkWrap: true,
                                              physics:
                                                  const NeverScrollableScrollPhysics(),
                                              itemCount: callHistory!
                                                  .data!.followupHistory!.length,
                                              itemBuilder: (context, ind) {
                                                final fItem = callHistory!
                                                    .data!.followupHistory![ind];
                                                return Padding(
                                                  padding:
                                                      const EdgeInsets.fromLTRB(
                                                          12, 0, 12, 10),
                                                  child: Stack(
                                                    children: <Widget>[
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(left: 54),
                                                        child: Container(
                                                          width:
                                                              double.infinity,
                                                          padding:
                                                              const EdgeInsets
                                                                  .fromLTRB(
                                                                34,
                                                                12,
                                                                12,
                                                                12,
                                                              ),
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        14),
                                                            color: Colors.white,
                                                            border: Border.all(
                                                              color: AppColors
                                                                  .outlineVariant
                                                                  .withValues(
                                                                      alpha: 0.8),
                                                            ),
                                                            boxShadow: [
                                                              BoxShadow(
                                                                color: AppColors
                                                                    .primaryColor
                                                                    .withValues(
                                                                        alpha: 0.04),
                                                                blurRadius: 8,
                                                                offset:
                                                                    const Offset(
                                                                        0, 2),
                                                              ),
                                                            ],
                                                          ),
                                                          child: Column(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .start,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Expanded(
                                                                    child:
                                                                        Column(
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment.start,
                                                                      children: [
                                                                        Text(
                                                                          fItem.clientName.toString(),
                                                                          style: const TextStyle(
                                                                            fontSize: 14,
                                                                            fontWeight: FontWeight.w700,
                                                                            color: AppColors.onSurface,
                                                                          ),
                                                                          maxLines: 2,
                                                                          overflow: TextOverflow.ellipsis,
                                                                        ),
                                                                        const SizedBox(height: 2),
                                                                        Text(
                                                                          fItem.contactNumber1.toString(),
                                                                          style: const TextStyle(
                                                                            fontSize: 12.5,
                                                                            fontWeight: FontWeight.w500,
                                                                            color: AppColors.onSurfaceVariant,
                                                                          ),
                                                                          maxLines: 2,
                                                                          overflow: TextOverflow.ellipsis,
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ),
                                                                  const SizedBox(
                                                                      width: 8),
                                                                  Text(
                                                                    fItem.calledTime
                                                                        .toString(),
                                                                    style:
                                                                        const TextStyle(
                                                                      fontSize:
                                                                          12,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w700,
                                                                      color: AppColors
                                                                          .success,
                                                                    ),
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                  ),
                                                                ],
                                                              ),
                                                              const SizedBox(
                                                                  height: 8),
                                                              Container(
                                                                width: double
                                                                    .infinity,
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(9),
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: AppColors
                                                                      .screenBg,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                    9,
                                                                  ),
                                                                ),
                                                                child: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Text(
                                                                      'Called By: ${fItem.staffName}',
                                                                      style:
                                                                          const TextStyle(
                                                                        fontSize:
                                                                            12,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        color: AppColors.onSurface,
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                        height: 3),
                                                                    Text(
                                                                      'Scheduled Date : ${fItem.scheduledDate}',
                                                                      style:
                                                                          const TextStyle(
                                                                        fontSize:
                                                                            12,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        color: AppColors.onSurfaceVariant,
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                        height: 3),
                                                                    Text(
                                                                      'Remark:${fItem.remarks}',
                                                                      style:
                                                                          const TextStyle(
                                                                        fontSize:
                                                                            12,
                                                                        fontWeight:
                                                                            FontWeight.w500,
                                                                        color: AppColors.onSurfaceVariant,
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              const SizedBox(
                                                                  height: 8),
                                                              Row(
                                                                children: [
                                                                  const Text(
                                                                    'Status :',
                                                                    style:
                                                                        TextStyle(
                                                                      fontSize:
                                                                          12,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      color: AppColors
                                                                          .onSurfaceVariant,
                                                                    ),
                                                                  ),
                                                                  const SizedBox(
                                                                      width: 8),
                                                                  Container(
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      // color: _colors[int.parse(callHistory!.data!.followupHistory![ind].callResultId.toString())], borderRadius: BorderRadius.circular(5)
                                                                      color: (() {
                                                                        final callResultId = fItem.callResultId;
                                                                        final id = int.tryParse(callResultId?.toString() ?? '');
                                                                        if (id != null && id >= 0 && id < _colors.length) {
                                                                          return _colors[id];
                                                                        } else {
                                                                          return AppColors.onSurfaceVariant;
                                                                        }
                                                                      })(),
                                                                      borderRadius:
                                                                          BorderRadius
                                                                              .circular(
                                                                        6,
                                                                      ),
                                                                    ),
                                                                    child:
                                                                        Padding(
                                                                      padding: const EdgeInsets
                                                                          .symmetric(
                                                                        horizontal:
                                                                            8,
                                                                        vertical:
                                                                            3,
                                                                      ),
                                                                      child: Text(
                                                                        fItem.callResult.toString(),
                                                                        style: const TextStyle(
                                                                          fontSize: 12,
                                                                          color: Colors.white,
                                                                          fontWeight: FontWeight.w600,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              if (fItem.reason !=
                                                                  '') ...[
                                                                const SizedBox(
                                                                    height: 5),
                                                                Text(
                                                                  'Reason: ${fItem.reason}',
                                                                  style:
                                                                      const TextStyle(
                                                                    fontSize: 12,
                                                                    color: AppColors
                                                                        .onSurface,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                  ),
                                                                ),
                                                              ],
                                                              if (fItem.callResponse !=
                                                                  '') ...[
                                                                const SizedBox(
                                                                    height: 4),
                                                                Text(
                                                                  'Call Response : ${fItem.callResponse}',
                                                                  style:
                                                                      const TextStyle(
                                                                    fontSize: 12,
                                                                    color: AppColors
                                                                        .onSurface,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                  ),
                                                                ),
                                                              ],
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      Positioned(
                                                        top: 0.0,
                                                        bottom: 0.0,
                                                        left: 34.0,
                                                        child: Container(
                                                          width: 1.5,
                                                          color: AppColors
                                                              .outlineVariant,
                                                        ),
                                                      ),
                                                      Positioned(
                                                        top: 22.0,
                                                        left: 4.0,
                                                        child: Container(
                                                          height: 28.0,
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                            horizontal: 8,
                                                          ),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: AppColors
                                                                .primaryContainer,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8),
                                                            border: Border.all(
                                                              color: AppColors
                                                                  .primaryColor
                                                                  .withValues(
                                                                      alpha: 0.35),
                                                            ),
                                                          ),
                                                          child: Center(
                                                            child: Text(
                                                              fItem.calledDate
                                                                  .toString(),
                                                              style:
                                                                  const TextStyle(
                                                                fontSize: 11,
                                                                fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                                color: AppColors
                                                                    .primaryDark,
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                );
                                              },
                                            )
                                          : _emptyStateCard(context),
                                    )
                                  : SizedBox(
                                      child: callHistory!
                                              .data!.phoneCallLog!.isNotEmpty
                                          ? ListView.builder(
                                              shrinkWrap: true,
                                              itemCount: callHistory!
                                                  .data!.phoneCallLog!.length,
                                              physics:
                                                  const NeverScrollableScrollPhysics(),
                                              itemBuilder: (context, index) {
                                                final pItem = callHistory!
                                                    .data!.phoneCallLog![index];
                                                return Padding(
                                                  padding:
                                                      const EdgeInsets.fromLTRB(
                                                          12, 0, 12, 8),
                                                  child: Container(
                                                    width: double.infinity,
                                                    padding:
                                                        const EdgeInsets.all(
                                                            12),
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              14),
                                                      border: Border.all(
                                                        color: AppColors
                                                            .outlineVariant
                                                            .withValues(
                                                                alpha: 0.8),
                                                      ),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: AppColors
                                                              .primaryColor
                                                              .withValues(
                                                                  alpha: 0.04),
                                                          blurRadius: 8,
                                                          offset:
                                                              const Offset(
                                                                  0, 2),
                                                        ),
                                                      ],
                                                    ),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Row(
                                                          children: [
                                                            Container(
                                                              width: 42,
                                                              height: 42,
                                                              decoration:
                                                                  BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                                color: AppColors
                                                                    .primaryContainer,
                                                                border: Border
                                                                    .all(
                                                                  color: AppColors
                                                                      .outline,
                                                                  width: 1,
                                                                ),
                                                              ),
                                                              child: ClipOval(
                                                                child: Image
                                                                    .asset(
                                                                  'assets/main/avatar.png',
                                                                  fit: BoxFit
                                                                      .cover,
                                                                ),
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                                width: 10),
                                                            Expanded(
                                                              child: Column(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                crossAxisAlignment:
                                                                    CrossAxisAlignment
                                                                        .start,
                                                                children: [
                                                                  Text(
                                                                    pItem.name
                                                                        .toString(),
                                                                    maxLines:
                                                                        1,
                                                                    overflow:
                                                                        TextOverflow
                                                                            .ellipsis,
                                                                    style:
                                                                        const TextStyle(
                                                                      fontSize:
                                                                          15,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w700,
                                                                      color: AppColors
                                                                          .onSurface,
                                                                    ),
                                                                  ),
                                                                  const SizedBox(
                                                                      height: 2),
                                                                  Text(
                                                                    pItem
                                                                        .phoneNumber
                                                                        .toString(),
                                                                    style:
                                                                        const TextStyle(
                                                                      fontSize:
                                                                          13,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w500,
                                                                      color: AppColors
                                                                          .onSurfaceVariant,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        const SizedBox(
                                                            height: 8),
                                                        Container(
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                            horizontal: 10,
                                                            vertical: 7,
                                                          ),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: AppColors
                                                                .screenBg,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        9),
                                                          ),
                                                          child: Column(
                                                            children: [
                                                              Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  Row(
                                                                    children: [
                                                                      Image.asset(
                                                                          "assets/icons/calendar.png",
                                                                          width: 16),
                                                                      const SizedBox(
                                                                          width: 8),
                                                                      Text(
                                                                        pItem.dateTime.toString(),
                                                                        style:
                                                                            const TextStyle(
                                                                          fontSize: 12,
                                                                          fontWeight: FontWeight.w600,
                                                                          color: AppColors.onSurface,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  Row(
                                                                    children: [
                                                                      const Icon(
                                                                        Icons
                                                                            .timer_outlined,
                                                                        size: 16,
                                                                        color: AppColors
                                                                            .primaryColor,
                                                                      ),
                                                                      const SizedBox(
                                                                          width: 4),
                                                                      Text(
                                                                        pItem.duration.toString().split('.')[0].padLeft(8, '0'),
                                                                        style:
                                                                            const TextStyle(
                                                                          fontSize: 13,
                                                                          fontWeight: FontWeight.w700,
                                                                          color: AppColors.success,
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ],
                                                              ),
                                                              const SizedBox(
                                                                  height: 4),
                                                              Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  Text(
                                                                    'Type : ${pItem.callType}',
                                                                    style:
                                                                        const TextStyle(
                                                                      fontSize: 12,
                                                                      fontWeight: FontWeight.w500,
                                                                      color: AppColors.onSurfaceVariant,
                                                                    ),
                                                                  ),
                                                                  Container(
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: AppColors
                                                                          .primaryContainer,
                                                                      borderRadius:
                                                                          BorderRadius
                                                                              .circular(
                                                                        6,
                                                                      ),
                                                                    ),
                                                                    child:
                                                                        const Padding(
                                                                      padding: EdgeInsets
                                                                          .symmetric(
                                                                        horizontal:
                                                                            8,
                                                                        vertical:
                                                                            3,
                                                                      ),
                                                                      child:
                                                                          Text(
                                                                        'SIM 1',
                                                                        style: TextStyle(
                                                                          fontSize: 11,
                                                                          fontWeight: FontWeight.w700,
                                                                          color: AppColors.primaryDark,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        // Text(
                                                        //     'ACCOUNT ID : ${_callLogEntries.elementAt(indexStaff).phoneAccountId}',
                                                        //     ),
                                                      ],
                                                    ),
                                                  ),
                                                );
                                              },
                                            )
                                          : _emptyStateCard(context),
                                    )
                        ],
                      ),
                    )
                  : Center(
                      child: Lottie.asset('assets/main/loading.json',
                          fit: BoxFit.fill),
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
            ),
    );
  }
}