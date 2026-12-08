// // ignore_for_file: must_be_immutable

// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:flutter/material.dart';
// import 'package:login2/models/lead_management/cloudCallModel.dart';
// import 'package:login2/models/renewal/hide_model.dart';
// import 'package:login2/models/renewal/post_reminder.dart';
// import 'package:login2/models/renewal/renewal_template_model.dart';
// import 'package:login2/screens/accounts/clients/receiptByInvoice.dart';
// import 'package:login2/screens/accounts/clients/viewInvoice.dart';
// import 'package:login2/screens/accounts/clients/viewReceipt.dart';
// import 'package:login2/screens/accounts/renewal_mannagement/custom_renewal.dart';
// import 'package:login2/screens/accounts/renewal_mannagement/edit_custom_renewal.dart';
// import 'package:login2/screens/accounts/renewal_mannagement/renewal_dashboard.dart';
// import 'package:login2/screens/accounts/renewal_mannagement/renewal_followup.dart';
// import 'package:login2/screens/accounts/renewal_mannagement/view_history.dart';
// import 'package:login2/screens/leadManagement/leadDetails.dart';
// import 'package:lottie/lottie.dart';
// import 'package:login2/core/theme/app_colors.dart';
// import '../../../core/common.dart';
// import '../../../models/clients/deleteInvoiceModel.dart';
// import '../../../models/clients/deleteMainClientModel.dart';
// import '../../../models/clients/mainClientDetailsModel.dart';
// import '../../../models/clients/receiptDeleteModel.dart';
// import '../../../service/service.dart';
// import '../../leadManagement/webview.dart';
// import '../renewal_mannagement/edit_quick_renewal.dart';
// import '../renewal_mannagement/renew_custom_renewal.dart';
// import '../renewal_mannagement/renew_quick_renewal.dart';
// import 'addInvoice.dart';
// import 'addReceipt.dart';
// import 'editClient.dart';
// import 'editInvoice.dart';
// import 'editRecipt.dart';

// class ClientDetails extends StatefulWidget {
//   String token;
//   String clientId;

//   ClientDetails(this.token, this.clientId, {super.key});

//   @override
//   State<ClientDetails> createState() => _ClientDetailsState();
// }

// class _ClientDetailsState extends State<ClientDetails> {
//   int selectedIndex = 0;
//   MainClientDetailsModel? mainClientDetail;
//   bool result = true;
//   RenewalTemplateModel? template;
//   TextEditingController recieverName = TextEditingController();
//   TextEditingController contactNumber = TextEditingController();
//   final formKey = GlobalKey<FormState>();
//   HideModel? hideResponse;
//   PostReminderModel? postReminderRes;
//   String cloudCall = "";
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
//     Colors.blueGrey,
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
//   String updateLeadPermission = "false";
//   String deleteLeadPermission = "false";
//   String cloudCallPermission = "false";
//   @override
//   void initState() {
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
//     mainClientDetail =
//         await HttpService.mainClientDetails(widget.token, widget.clientId);
//     if (mainClientDetail != null) {
//       setState(() {});
//     }
//     cloudCall = await Common.getSharedPref("cloudCallPermission");
//     cloudCallPermission = await Common.getSharedPref("cloudCallPermission");
//     updateLeadPermission = await Common.getSharedPref("updateLeadPermission");
//     deleteLeadPermission = await Common.getSharedPref("deleteLeadPermission");
//   }

//   @override
//   Widget build(BuildContext context) {
//     return result == true
//         ? Scaffold(
//           backgroundColor: AppColors.screenBg,
//             appBar: PreferredSize(
//               preferredSize:
//                   Size.fromHeight(MediaQuery.of(context).size.height * 0.08),
//               child: Container(
//                 padding:
//                     EdgeInsets.only(top: MediaQuery.of(context).padding.top),
//                 decoration: const BoxDecoration(
//                   gradient: AppColors.primaryGradient,
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.only(
//                       left: 10.0, top: 10.0, bottom: 10.0, right: 10),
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
//                                   border: Border.all(color: Colors.white),
//                                   shape: BoxShape.circle),
//                               child: const Icon(
//                                 Icons.arrow_back_ios_outlined,
//                                 color: Colors.white,
//                                 size: 16,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(
//                             width: 25,
//                           ),
//                           const Text(
//                             'Customer Details',
//                             style: TextStyle(color: Colors.white, fontSize: 18),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             body: mainClientDetail != null
//                 ? Stack(
//                     alignment: Alignment.bottomCenter,
//                     children: [
//                       SingleChildScrollView(
//                         child: Column(
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.only(
//                                   left: 5, right: 5, top: 15, bottom: 10),
//                               child: InkWell(
//                                   child: Padding(
//                                 padding: const EdgeInsets.only(
//                                     left: 10, right: 10, bottom: 10),
//                                 child: Container(
//                                   width: MediaQuery.of(context).size.width * 1,
//                                   decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     boxShadow: const [
//                                       BoxShadow(
//                                         color: Colors.grey,
//                                         offset: Offset(2.0, 2.0),
//                                       )
//                                     ],
//                                     borderRadius: BorderRadius.circular(10),
//                                   ),
//                                   child: Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       Column(
//                                         children: [
//                                           Padding(
//                                             padding: const EdgeInsets.only(
//                                                 top: 10, right: 10, left: 10),
//                                             child: Column(
//                                               mainAxisAlignment:
//                                                   MainAxisAlignment.start,
//                                               crossAxisAlignment:
//                                                   CrossAxisAlignment.start,
//                                               children: [
//                                                 // Text(
//                                                 //     'F. NUMBER  : ${_callLogEntries.elementAt(indexStaff).formattedNumber}'),
//                                                 // Text(
//                                                 //     'C.M. NUMBER: ${_callLogEntries.elementAt(indexStaff).cachedMatchedNumber}'),
//                                                 Row(
//                                                   children: [
//                                                     Container(
//                                                       constraints:
//                                                           const BoxConstraints(
//                                                         maxHeight: 60,
//                                                       ),
//                                                       child: Container(
//                                                         constraints:
//                                                             const BoxConstraints(
//                                                           minHeight: 20,
//                                                           minWidth: 20,
//                                                           maxHeight: 50,
//                                                           maxWidth: 50,
//                                                         ),
//                                                         decoration:
//                                                             BoxDecoration(
//                                                           border: Border.all(
//                                                               color:
//                                                                   Colors.white,
//                                                               width: 0),
//                                                           boxShadow: const [
//                                                             BoxShadow(
//                                                                 color:
//                                                                     Colors.grey,
//                                                                 blurRadius: 5,
//                                                                 offset: Offset(
//                                                                     1, 1)),
//                                                           ],
//                                                           color: Colors.white,
//                                                           shape:
//                                                               BoxShape.circle,
//                                                           image: const DecorationImage(
//                                                               fit: BoxFit.cover,
//                                                               image: AssetImage(
//                                                                   'assets/main/avatar.png')),
//                                                         ),
//                                                       ),
//                                                     ),
//                                                     const SizedBox(
//                                                       width: 20,
//                                                     ),
//                                                     Column(
//                                                       mainAxisAlignment:
//                                                           MainAxisAlignment
//                                                               .center,
//                                                       crossAxisAlignment:
//                                                           CrossAxisAlignment
//                                                               .start,
//                                                       children: [
//                                                         SizedBox(
//                                                           width: MediaQuery.of(
//                                                                       context)
//                                                                   .size
//                                                                   .width *
//                                                               .5,
//                                                           child: Text(
//                                                             mainClientDetail!
//                                                                 .data.name
//                                                                 .toString(),
//                                                             overflow:
//                                                                 TextOverflow
//                                                                     .ellipsis,
//                                                             style: const TextStyle(
//                                                                 fontSize: 16,
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .w500),
//                                                           ),
//                                                         ),
//                                                         const SizedBox(
//                                                           height: 3,
//                                                         ),
//                                                         Text(
//                                                           mainClientDetail!
//                                                               .data.contactNo
//                                                               .toString(),
//                                                           style: const TextStyle(
//                                                               fontSize: 15,
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .w400),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ],
//                                                 ),
//                                                 const SizedBox(
//                                                   height: 15,
//                                                 ),
//                                                 Row(
//                                                   children: [
//                                                     const Icon(
//                                                         Icons.email_outlined),
//                                                     const SizedBox(
//                                                       width: 15,
//                                                     ),
//                                                     SizedBox(
//                                                       width:
//                                                           MediaQuery.of(context)
//                                                                   .size
//                                                                   .width *
//                                                               0.6,
//                                                       child: Text(
//                                                         mainClientDetail!
//                                                             .data.emailId
//                                                             .toString(),
//                                                         overflow: TextOverflow
//                                                             .ellipsis,
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                                 Row(
//                                                   children: [
//                                                     const Icon(Icons
//                                                         .location_on_outlined),
//                                                     const SizedBox(
//                                                       width: 15,
//                                                     ),
//                                                     SizedBox(
//                                                       width:
//                                                           MediaQuery.of(context)
//                                                                   .size
//                                                                   .width *
//                                                               0.6,
//                                                       child: Text(
//                                                         mainClientDetail!
//                                                             .data.address
//                                                             .toString(),
//                                                         overflow: TextOverflow
//                                                             .ellipsis,
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                                 Row(
//                                                   children: [
//                                                     const Icon(
//                                                         Icons.arrow_right),
//                                                     const SizedBox(
//                                                       width: 15,
//                                                     ),
//                                                     SizedBox(
//                                                       width:
//                                                           MediaQuery.of(context)
//                                                                   .size
//                                                                   .width *
//                                                               0.6,
//                                                       child: Text(
//                                                         'GST:${mainClientDetail!.data.gstNum}',
//                                                         overflow: TextOverflow
//                                                             .ellipsis,
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),

//                                                 Row(
//                                                   children: [
//                                                     const Icon(
//                                                         Icons.arrow_right),
//                                                     const SizedBox(
//                                                       width: 15,
//                                                     ),
//                                                     SizedBox(
//                                                       width:
//                                                           MediaQuery.of(context)
//                                                                   .size
//                                                                   .width *
//                                                               0.6,
//                                                       child: Text(
//                                                         'Pincode:${mainClientDetail!.data.pincode}',
//                                                         overflow: TextOverflow
//                                                             .ellipsis,
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),

//                                                 const SizedBox(
//                                                   height: 10,
//                                                 )
//                                               ],
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                       Padding(
//                                         padding:
//                                             const EdgeInsets.only(right: 15),
//                                         child: Column(
//                                           children: [
//                                             const SizedBox(
//                                               height: 10,
//                                             ),
//                                             InkWell(
//                                               onTap: () {
//                                                 Navigator.push(
//                                                   context,
//                                                   MaterialPageRoute(
//                                                       builder: (context) =>
//                                                           EditClients(
//                                                               widget.token,
//                                                               widget.clientId)),
//                                                 ).then((_) {
//                                                   getData();
//                                                 });
//                                               },
//                                               child: Container(
//                                                   decoration: BoxDecoration(
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               5),
//                                                       border: Border.all(
//                                                           color: Colors.blue)),
//                                                   child: const Padding(
//                                                     padding: EdgeInsets.only(
//                                                         left: 7,
//                                                         right: 7,
//                                                         top: 7,
//                                                         bottom: 7),
//                                                     child: Icon(
//                                                       Icons.edit,
//                                                       color: Colors.blue,
//                                                       size: 18,
//                                                     ),
//                                                   )),
//                                             ),
//                                             const SizedBox(
//                                               height: 5,
//                                             ),
//                                             InkWell(
//                                               onTap: () {
//                                                 showDialog(
//                                                     context: context,
//                                                     builder:
//                                                         (BuildContext context) {
//                                                       return AlertDialog(
//                                                         scrollable: true,
//                                                         title: const Text(
//                                                             'Please Confirm'),
//                                                         content: const Text(
//                                                             'Are you sure to Delete?'),
//                                                         actions: [
//                                                           TextButton(
//                                                               onPressed: () {
//                                                                 Navigator.of(
//                                                                         context)
//                                                                     .pop();
//                                                               },
//                                                               child: const Text(
//                                                                   'No')),
//                                                           TextButton(
//                                                               onPressed:
//                                                                   () async {
//                                                                 Common.showProgressDialog(
//                                                                     context,
//                                                                     "Loading..");
//                                                                 DeleteMainClientModel
//                                                                     deleteClients =
//                                                                     await HttpService.deleteMainClients(
//                                                                         widget
//                                                                             .token,
//                                                                         widget
//                                                                             .clientId);
//                                                                 if (deleteClients
//                                                                         .data ==
//                                                                     true) {
//                                                                   Common.toastMessaage(
//                                                                       deleteClients
//                                                                           .message,
//                                                                       Colors
//                                                                           .green);
//                                                                   if (context
//                                                                       .mounted) {
//                                                                     Navigator.pop(
//                                                                         context);
//                                                                     Navigator.pop(
//                                                                         context);
//                                                                     Navigator.pop(
//                                                                         context);
//                                                                   }
//                                                                 } else {
//                                                                   Common.toastMessaage(
//                                                                       deleteClients
//                                                                           .message,
//                                                                       Colors
//                                                                           .red);
//                                                                   if (context
//                                                                       .mounted) {
//                                                                     Navigator.of(
//                                                                             context)
//                                                                         .pop();
//                                                                   }
//                                                                 }
//                                                               },
//                                                               child: const Text(
//                                                                   'Yes')),
//                                                         ],
//                                                       );
//                                                     });
//                                               },
//                                               child: Container(
//                                                   decoration: BoxDecoration(
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               5),
//                                                       border: Border.all(
//                                                           color: Colors.red)),
//                                                   child: const Padding(
//                                                     padding: EdgeInsets.only(
//                                                         left: 7,
//                                                         right: 7,
//                                                         top: 7,
//                                                         bottom: 7),
//                                                     child: Icon(
//                                                       Icons.delete,
//                                                       color: Colors.red,
//                                                       size: 18,
//                                                     ),
//                                                   )),
//                                             ),
//                                             const SizedBox(
//                                               height: 5,
//                                             ),
//                                             InkWell(
//                                               onTap: () {
//                                                 Navigator.push(
//                                                   context,
//                                                   MaterialPageRoute(
//                                                       builder: (context) =>
//                                                           AddInvoice(
//                                                               widget.token,
//                                                               widget.clientId)),
//                                                 ).then((_) {
//                                                   getData();
//                                                 });
//                                               },
//                                               child: Container(
//                                                   decoration: BoxDecoration(
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               5),
//                                                       border: Border.all(
//                                                           color: Colors.green)),
//                                                   child: const Padding(
//                                                     padding: EdgeInsets.only(
//                                                         left: 7,
//                                                         right: 7,
//                                                         top: 7,
//                                                         bottom: 7),
//                                                     child: Icon(
//                                                       Icons.currency_rupee,
//                                                       color: Colors.green,
//                                                       size: 18,
//                                                     ),
//                                                   )),
//                                             ),
//                                             const SizedBox(
//                                               height: 5,
//                                             ),
//                                             InkWell(
//                                               onTap: () {
//                                                 Navigator.push(
//                                                     context,
//                                                     MaterialPageRoute(
//                                                       builder: (context) =>
//                                                           CustomRenewal(
//                                                         custId: widget.clientId,
//                                                         custName:
//                                                             mainClientDetail!
//                                                                 .data.name
//                                                                 .toString(),
//                                                       ),
//                                                     )).then((_) {
//                                                   getData();
//                                                 });
//                                               },
//                                               child: Container(
//                                                   decoration: BoxDecoration(
//                                                       borderRadius:
//                                                           BorderRadius.circular(
//                                                               5),
//                                                       border: Border.all(
//                                                           color:
//                                                               Colors.purple)),
//                                                   child: const Padding(
//                                                     padding: EdgeInsets.only(
//                                                         left: 7,
//                                                         right: 7,
//                                                         top: 7,
//                                                         bottom: 7),
//                                                     child: Icon(
//                                                       Icons.restart_alt,
//                                                       color: Colors.purple,
//                                                       size: 18,
//                                                     ),
//                                                   )),
//                                             ),
//                                             const SizedBox(
//                                               height: 5,
//                                             ),
//                                           ],
//                                         ),
//                                       )
//                                     ],
//                                   ),
//                                 ),
//                               )),
//                             ),
//                             Padding(
//                               padding:
//                                   const EdgeInsets.only(left: 10, right: 10),
//                               child: SingleChildScrollView(
//                                 scrollDirection: Axis.horizontal,
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     mainClientDetail!.data.invoice.isNotEmpty
//                                         ? InkWell(
//                                             onTap: () async {
//                                               setState(() {
//                                                 selectedIndex = 0;
//                                               });
//                                             },
//                                             child: Container(
//                                               width: MediaQuery.of(context)
//                                                       .size
//                                                       .width *
//                                                   .4,
//                                               height: 30,
//                                               decoration: BoxDecoration(
//                                                   border: Border.all(
//                                                       color: selectedIndex == 0
//                                                           ? Colors.grey
//                                                           : Colors.white,
//                                                       width: 0),
//                                                   color: selectedIndex == 0
//                                                       ? const Color(0xFFd5f5f4)
//                                                       : Colors.white,
//                                                   borderRadius:
//                                                       const BorderRadius.all(
//                                                           Radius.circular(6))),
//                                               child: Center(
//                                                 child: Row(
//                                                   mainAxisAlignment:
//                                                       MainAxisAlignment.center,
//                                                   children: [
//                                                     Text(
//                                                       'Lead Report',
//                                                       style: TextStyle(
//                                                         color:
//                                                             selectedIndex == 0
//                                                                 ? const Color(
//                                                                     0xFF3c9f9a)
//                                                                 : const Color(
//                                                                     0xFF717171),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                           )
//                                         : const SizedBox(),
//                                     const SizedBox(
//                                       width: 10,
//                                     ),
//                                     mainClientDetail!.data.invoice.isNotEmpty
//                                         ? InkWell(
//                                             onTap: () async {
//                                               setState(() {
//                                                 selectedIndex = 1;
//                                               });
//                                             },
//                                             child: Container(
//                                               width: MediaQuery.of(context)
//                                                       .size
//                                                       .width *
//                                                   .4,
//                                               height: 30,
//                                               decoration: BoxDecoration(
//                                                   border: Border.all(
//                                                       color: selectedIndex == 1
//                                                           ? Colors.grey
//                                                           : Colors.white,
//                                                       width: 0),
//                                                   color: selectedIndex == 1
//                                                       ? const Color(0xFFd5f5f4)
//                                                       : Colors.white,
//                                                   borderRadius:
//                                                       const BorderRadius.all(
//                                                           Radius.circular(6))),
//                                               child: Center(
//                                                 child: Row(
//                                                   mainAxisAlignment:
//                                                       MainAxisAlignment.center,
//                                                   children: [
//                                                     Text(
//                                                       'Invoice',
//                                                       style: TextStyle(
//                                                         color:
//                                                             selectedIndex == 1
//                                                                 ? const Color(
//                                                                     0xFF3c9f9a)
//                                                                 : const Color(
//                                                                     0xFF717171),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                           )
//                                         : const SizedBox(),
//                                     const SizedBox(
//                                       width: 10,
//                                     ),
//                                     mainClientDetail!.data.receipts.isNotEmpty
//                                         ? InkWell(
//                                             onTap: () async {
//                                               setState(() {
//                                                 selectedIndex = 2;
//                                               });
//                                             },
//                                             child: Container(
//                                               width: MediaQuery.of(context)
//                                                       .size
//                                                       .width *
//                                                   .4,
//                                               height: 30,
//                                               decoration: BoxDecoration(
//                                                   border: Border.all(
//                                                       color: selectedIndex == 2
//                                                           ? Colors.grey
//                                                           : Colors.white,
//                                                       width: 0),
//                                                   color: selectedIndex == 2
//                                                       ? const Color(0xFFd5f5f4)
//                                                       : Colors.white,
//                                                   borderRadius:
//                                                       const BorderRadius.all(
//                                                           Radius.circular(6))),
//                                               child: Center(
//                                                 child: Row(
//                                                   mainAxisAlignment:
//                                                       MainAxisAlignment.center,
//                                                   children: [
//                                                     Text(
//                                                       'Receipts',
//                                                       style: TextStyle(
//                                                         color:
//                                                             selectedIndex == 2
//                                                                 ? const Color(
//                                                                     0xFF3c9f9a)
//                                                                 : const Color(
//                                                                     0xFF717171),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                           )
//                                         : const SizedBox(),
//                                     const SizedBox(
//                                       width: 10,
//                                     ),
//                                     mainClientDetail!
//                                             .data.renewalLists.isNotEmpty
//                                         ? InkWell(
//                                             onTap: () async {
//                                               setState(() {
//                                                 selectedIndex = 3;
//                                               });
//                                             },
//                                             child: Container(
//                                               width: MediaQuery.of(context)
//                                                       .size
//                                                       .width *
//                                                   .4,
//                                               height: 30,
//                                               decoration: BoxDecoration(
//                                                   border: Border.all(
//                                                       color: selectedIndex == 3
//                                                           ? Colors.grey
//                                                           : Colors.white,
//                                                       width: 0),
//                                                   color: selectedIndex == 3
//                                                       ? const Color(0xFFd5f5f4)
//                                                       : Colors.white,
//                                                   borderRadius:
//                                                       const BorderRadius.all(
//                                                           Radius.circular(6))),
//                                               child: Center(
//                                                 child: Row(
//                                                   mainAxisAlignment:
//                                                       MainAxisAlignment.center,
//                                                   children: [
//                                                     Text(
//                                                       'Renewals',
//                                                       style: TextStyle(
//                                                         color:
//                                                             selectedIndex == 3
//                                                                 ? const Color(
//                                                                     0xFF3c9f9a)
//                                                                 : const Color(
//                                                                     0xFF717171),
//                                                       ),
//                                                     ),
//                                                   ],
//                                                 ),
//                                               ),
//                                             ),
//                                           )
//                                         : const SizedBox(),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             selectedIndex == 0
//                                 ? Column(
//                                     children: [
//                                       const SizedBox(
//                                         height: 10,
//                                       ),
//                                       mainClientDetail!
//                                               .data.leadLists.isNotEmpty
//                                           ? ListView.builder(
//                                               physics:
//                                                   const NeverScrollableScrollPhysics(),
//                                               shrinkWrap: true,
//                                               itemCount: mainClientDetail!
//                                                   .data.leadLists.length,
//                                               itemBuilder: (context, index) {
//                                                 return leadListWidget(
//                                                     context, index);
//                                               },
//                                             )
//                                           : Center(
//                                               child: Column(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment.center,
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.center,
//                                                 children: [
//                                                   SizedBox(
//                                                     width: 180,
//                                                     height: 180,
//                                                     child: Image.asset(
//                                                       "assets/icons/nodatafound.png",
//                                                     ),
//                                                   ),
//                                                   const Text(
//                                                     'No Data Found',
//                                                     style: TextStyle(
//                                                         fontSize: 16,
//                                                         fontWeight:
//                                                             FontWeight.w500),
//                                                   ),
//                                                 ],
//                                               ),
//                                             )
//                                     ],
//                                   )
//                                 : selectedIndex == 1
//                                     ? Container(
//                                         child:
//                                             mainClientDetail!
//                                                     .data.invoice.isNotEmpty
//                                                 ? Padding(
//                                                     padding:
//                                                         const EdgeInsets.all(
//                                                             12.0),
//                                                     child: ListView.builder(
//                                                       physics:
//                                                           const NeverScrollableScrollPhysics(),
//                                                       shrinkWrap: true,
//                                                       itemCount:
//                                                           mainClientDetail!.data
//                                                               .invoice.length,
//                                                       itemBuilder:
//                                                           (context, index) {
//                                                         return Padding(
//                                                           padding:
//                                                               const EdgeInsets
//                                                                   .only(
//                                                                   bottom: 10),
//                                                           child: InkWell(
//                                                             onTap: () {
//                                                               Navigator.push(
//                                                                 context,
//                                                                 MaterialPageRoute(
//                                                                     builder: (context) => ReceiptByInvoice(
//                                                                         widget
//                                                                             .token,
//                                                                         mainClientDetail!
//                                                                             .data
//                                                                             .invoice[index]
//                                                                             .invid
//                                                                             .toString())),
//                                                               ).then((_) {
//                                                                 getData();
//                                                               });
//                                                             },
//                                                             child: Container(
//                                                               decoration: BoxDecoration(
//                                                                   boxShadow: [
//                                                                     BoxShadow(
//                                                                       color: Colors
//                                                                           .grey
//                                                                           .withOpacity(
//                                                                               0.2),
//                                                                       spreadRadius:
//                                                                           1,
//                                                                       blurRadius:
//                                                                           1,
//                                                                       offset:
//                                                                           const Offset(
//                                                                               1,
//                                                                               1),
//                                                                     )
//                                                                   ],
//                                                                   borderRadius:
//                                                                       BorderRadius
//                                                                           .circular(
//                                                                               5),
//                                                                   color: Colors
//                                                                       .white),
//                                                               child: Padding(
//                                                                 padding:
//                                                                     const EdgeInsets
//                                                                         .all(
//                                                                         14.0),
//                                                                 child: Column(
//                                                                   crossAxisAlignment:
//                                                                       CrossAxisAlignment
//                                                                           .start,
//                                                                   children: [
//                                                                     Row(
//                                                                       mainAxisAlignment:
//                                                                           MainAxisAlignment
//                                                                               .spaceBetween,
//                                                                       children: [
//                                                                         SizedBox(
//                                                                           width:
//                                                                               MediaQuery.of(context).size.width * 0.6,
//                                                                           child: Text(
//                                                                               "Invoice No : ${mainClientDetail!.data.invoice[index].invoiceNumber}",
//                                                                               overflow: TextOverflow.ellipsis,
//                                                                               style: const TextStyle(
//                                                                                 fontSize: 16,
//                                                                                 fontWeight: FontWeight.w600,
//                                                                               )),
//                                                                         ),
//                                                                         Container(
//                                                                           decoration: BoxDecoration(
//                                                                               borderRadius: BorderRadius.circular(2),
//                                                                               color: mainClientDetail!.data.invoice[index].status.toString() == 'Paid' ? const Color(0xffe6fbec) : const Color(0xfffcbcbc)),
//                                                                           child:
//                                                                               Center(
//                                                                             child:
//                                                                                 Padding(
//                                                                               padding: const EdgeInsets.only(left: 12, right: 12, top: 6, bottom: 6),
//                                                                               child: Text(mainClientDetail!.data.invoice[index].status.toString(),
//                                                                                   style: TextStyle(
//                                                                                     color: mainClientDetail!.data.invoice[index].status.toString() == 'Paid' ? Colors.green : Colors.red,
//                                                                                     fontSize: 14,
//                                                                                     fontWeight: FontWeight.w600,
//                                                                                   )),
//                                                                             ),
//                                                                           ),
//                                                                         )
//                                                                       ],
//                                                                     ),
//                                                                     const SizedBox(
//                                                                       height: 5,
//                                                                     ),
//                                                                     SizedBox(
//                                                                       width: MediaQuery.of(context)
//                                                                               .size
//                                                                               .width *
//                                                                           0.8,
//                                                                       child:
//                                                                           Text(
//                                                                         mainClientDetail!.data.invoice[index].products.length !=
//                                                                                 1
//                                                                             ? "Products : ${mainClientDetail!.data.invoice[index].products[0].productName} + ${mainClientDetail!.data.invoice[index].products.length - 1} more..."
//                                                                             : "Products : ${mainClientDetail!.data.invoice[index].products[0].productName}",
//                                                                         overflow:
//                                                                             TextOverflow.ellipsis,
//                                                                         style:
//                                                                             const TextStyle(
//                                                                           fontSize:
//                                                                               14,
//                                                                           fontWeight:
//                                                                               FontWeight.w400,
//                                                                         ),
//                                                                       ),
//                                                                     ),
//                                                                     const SizedBox(
//                                                                       height: 5,
//                                                                     ),
//                                                                     SizedBox(
//                                                                       width: MediaQuery.of(context)
//                                                                               .size
//                                                                               .width *
//                                                                           0.6,
//                                                                       child:
//                                                                           SizedBox(
//                                                                         width: MediaQuery.of(context).size.width *
//                                                                             0.41,
//                                                                         child:
//                                                                             Text(
//                                                                           "Total Amount : ₹ ${mainClientDetail!.data.invoice[index].totalAmount}",
//                                                                           overflow:
//                                                                               TextOverflow.ellipsis,
//                                                                           style:
//                                                                               const TextStyle(
//                                                                             fontSize:
//                                                                                 14,
//                                                                             fontWeight:
//                                                                                 FontWeight.w400,
//                                                                           ),
//                                                                         ),
//                                                                       ),
//                                                                     ),
//                                                                     const SizedBox(
//                                                                       height: 5,
//                                                                     ),
//                                                                     SizedBox(
//                                                                       width: MediaQuery.of(context)
//                                                                               .size
//                                                                               .width *
//                                                                           0.6,
//                                                                       child:
//                                                                           SizedBox(
//                                                                         width: MediaQuery.of(context).size.width *
//                                                                             0.41,
//                                                                         child:
//                                                                             Text(
//                                                                           "Paid Amount : ₹ ${mainClientDetail!.data.invoice[index].paidAmount}",
//                                                                           overflow:
//                                                                               TextOverflow.ellipsis,
//                                                                           style:
//                                                                               const TextStyle(
//                                                                             fontSize:
//                                                                                 14,
//                                                                             fontWeight:
//                                                                                 FontWeight.w400,
//                                                                           ),
//                                                                         ),
//                                                                       ),
//                                                                     ),
//                                                                     const SizedBox(
//                                                                       height: 5,
//                                                                     ),
//                                                                     SizedBox(
//                                                                       width: MediaQuery.of(context)
//                                                                               .size
//                                                                               .width *
//                                                                           0.6,
//                                                                       child:
//                                                                           SizedBox(
//                                                                         width: MediaQuery.of(context).size.width *
//                                                                             0.41,
//                                                                         child:
//                                                                             Text(
//                                                                           "Balance Amount : ₹ ${mainClientDetail!.data.invoice[index].balanceAmount}",
//                                                                           overflow:
//                                                                               TextOverflow.ellipsis,
//                                                                           style:
//                                                                               TextStyle(
//                                                                             color: double.parse(mainClientDetail!.data.invoice[index].balanceAmount) > 0
//                                                                                 ? Colors.red
//                                                                                 : Colors.black,
//                                                                             fontSize:
//                                                                                 14,
//                                                                             fontWeight:
//                                                                                 FontWeight.w400,
//                                                                           ),
//                                                                         ),
//                                                                       ),
//                                                                     ),
//                                                                     const SizedBox(
//                                                                       height: 5,
//                                                                     ),
//                                                                     SizedBox(
//                                                                       width: MediaQuery.of(context)
//                                                                               .size
//                                                                               .width *
//                                                                           0.6,
//                                                                       child:
//                                                                           SizedBox(
//                                                                         width: MediaQuery.of(context).size.width *
//                                                                             0.41,
//                                                                         child:
//                                                                             Text(
//                                                                           "Pay Mode : ${mainClientDetail!.data.invoice[index].paymentMethod}",
//                                                                           overflow:
//                                                                               TextOverflow.ellipsis,
//                                                                           style:
//                                                                               const TextStyle(
//                                                                             fontSize:
//                                                                                 14,
//                                                                             fontWeight:
//                                                                                 FontWeight.w400,
//                                                                           ),
//                                                                         ),
//                                                                       ),
//                                                                     ),
//                                                                     const SizedBox(
//                                                                       height: 5,
//                                                                     ),
//                                                                     Row(
//                                                                       mainAxisAlignment:
//                                                                           MainAxisAlignment
//                                                                               .spaceBetween,
//                                                                       children: [
//                                                                         Row(
//                                                                           children: [
//                                                                             Column(
//                                                                               crossAxisAlignment: CrossAxisAlignment.start,
//                                                                               children: [
//                                                                                 const SizedBox(
//                                                                                   height: 5,
//                                                                                 ),
//                                                                                 Row(
//                                                                                   children: [
//                                                                                     const Icon(
//                                                                                       Icons.calendar_month,
//                                                                                       color: Colors.grey,
//                                                                                       size: 20,
//                                                                                     ),
//                                                                                     const SizedBox(
//                                                                                       width: 8,
//                                                                                     ),
//                                                                                     Text(mainClientDetail!.data.invoice[index].invoiceDate.toString(),
//                                                                                         maxLines: 2,
//                                                                                         overflow: TextOverflow.ellipsis,
//                                                                                         style: const TextStyle(
//                                                                                           fontSize: 14,
//                                                                                           fontWeight: FontWeight.w400,
//                                                                                         )),
//                                                                                   ],
//                                                                                 ),
//                                                                               ],
//                                                                             ),
//                                                                           ],
//                                                                         ),
//                                                                         Row(
//                                                                           children: [
//                                                                             InkWell(
//                                                                               onTap: () {
//                                                                                 Navigator.push(
//                                                                                   context,
//                                                                                   MaterialPageRoute(builder: (context) => ViewInvoice(widget.token, mainClientDetail!.data.invoice[index].invid.toString(), widget.clientId, mainClientDetail!.data.invoice[index].invoiceNumber.toString())),
//                                                                                 ).then((_) {
//                                                                                   getData();
//                                                                                 });
//                                                                               },
//                                                                               child: Container(
//                                                                                 decoration: BoxDecoration(borderRadius: BorderRadius.circular(2), color: Colors.green.shade100),
//                                                                                 child: Padding(
//                                                                                   padding: const EdgeInsets.all(8.0),
//                                                                                   child: Container(
//                                                                                     height: 20,
//                                                                                     width: 20,
//                                                                                     decoration: const BoxDecoration(image: DecorationImage(image: AssetImage('assets/icons/pdf.png'))),
//                                                                                   ),
//                                                                                 ),
//                                                                               ),
//                                                                             ),
//                                                                             const SizedBox(
//                                                                               width: 10,
//                                                                             ),
//                                                                             mainClientDetail!.data.invoice[index].isPaid == false
//                                                                                 ? InkWell(
//                                                                                     onTap: () {
//                                                                                       Navigator.push(
//                                                                                         context,
//                                                                                         MaterialPageRoute(builder: (context) => ReceiptAdd(widget.token, widget.clientId, mainClientDetail!.data.invoice[index].invid.toString())),
//                                                                                       ).then((_) {
//                                                                                         getData();
//                                                                                       });
//                                                                                     },
//                                                                                     child: Container(
//                                                                                       decoration: BoxDecoration(borderRadius: BorderRadius.circular(2), color: const Color(0xffe9d9fd)),
//                                                                                       child: const Padding(
//                                                                                         padding: EdgeInsets.all(8.0),
//                                                                                         child: Icon(Icons.currency_rupee, color: Color(0xff9747FF)),
//                                                                                       ),
//                                                                                     ),
//                                                                                   )
//                                                                                 : const SizedBox(),
//                                                                             const SizedBox(
//                                                                               width: 10,
//                                                                             ),
//                                                                             InkWell(
//                                                                               onTap: () {
//                                                                                 Navigator.push(
//                                                                                   context,
//                                                                                   MaterialPageRoute(builder: (context) => EditInvoice(widget.token, mainClientDetail!.data.invoice[index].invid.toString(), widget.clientId)),
//                                                                                 ).then((_) {
//                                                                                   getData();
//                                                                                 });
//                                                                               },
//                                                                               child: Container(
//                                                                                 decoration: BoxDecoration(borderRadius: BorderRadius.circular(2), color: const Color(0xffaedcf4)),
//                                                                                 child: const Padding(
//                                                                                   padding: EdgeInsets.all(8.0),
//                                                                                   child: Icon(Icons.mode_edit_outlined, color: Colors.blue),
//                                                                                 ),
//                                                                               ),
//                                                                             ),
//                                                                             const SizedBox(
//                                                                               width: 10,
//                                                                             ),
//                                                                             InkWell(
//                                                                               onTap: () {
//                                                                                 showDialog(
//                                                                                     context: context,
//                                                                                     builder: (BuildContext context) {
//                                                                                       return AlertDialog(
//                                                                                         scrollable: true,
//                                                                                         title: const Text('Please Confirm'),
//                                                                                         content: const Text('Are you sure to Delete?'),
//                                                                                         actions: [
//                                                                                           TextButton(
//                                                                                               onPressed: () {
//                                                                                                 Navigator.of(context).pop();
//                                                                                               },
//                                                                                               child: const Text('No')),
//                                                                                           TextButton(
//                                                                                               onPressed: () async {
//                                                                                                 Common.showProgressDialog(context, "Loading..");
//                                                                                                 DeleteInvoiceModel deleteInvoice = await HttpService.deleteInvoice(widget.token, mainClientDetail!.data.invoice[index].invid);
//                                                                                                 if (deleteInvoice.data == true) {
//                                                                                                   Common.toastMessaage(deleteInvoice.message, Colors.green);
//                                                                                                   if (context.mounted) {
//                                                                                                     Navigator.pop(context);
//                                                                                                     Navigator.pop(context);
//                                                                                                   }
//                                                                                                 } else {
//                                                                                                   Common.toastMessaage(deleteInvoice.message, Colors.red);
//                                                                                                   if (context.mounted) {
//                                                                                                     Navigator.of(context).pop();
//                                                                                                   }
//                                                                                                 }
//                                                                                               },
//                                                                                               child: const Text('Yes')),
//                                                                                         ],
//                                                                                       );
//                                                                                     });
//                                                                               },
//                                                                               child: Container(
//                                                                                 decoration: BoxDecoration(borderRadius: BorderRadius.circular(2), color: const Color(0xfffcbcbc)),
//                                                                                 child: const Padding(
//                                                                                   padding: EdgeInsets.all(8.0),
//                                                                                   child: Icon(Icons.delete_outline, color: Colors.red),
//                                                                                 ),
//                                                                               ),
//                                                                             ),
//                                                                           ],
//                                                                         )
//                                                                       ],
//                                                                     )
//                                                                   ],
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           ),
//                                                         );
//                                                       },
//                                                     ),
//                                                   )
//                                                 : Center(
//                                                     child: Column(
//                                                       mainAxisAlignment:
//                                                           MainAxisAlignment
//                                                               .center,
//                                                       crossAxisAlignment:
//                                                           CrossAxisAlignment
//                                                               .center,
//                                                       children: [
//                                                         SizedBox(
//                                                           width: 180,
//                                                           height: 180,
//                                                           child: Image.asset(
//                                                             "assets/icons/nodatafound.png",
//                                                           ),
//                                                         ),
//                                                         const Text(
//                                                           'No Data Found',
//                                                           style: TextStyle(
//                                                               fontSize: 16,
//                                                               fontWeight:
//                                                                   FontWeight
//                                                                       .w500),
//                                                         ),
//                                                       ],
//                                                     ),
//                                                   ),
//                                       )
//                                     : selectedIndex == 2
//                                         ? Column(
//                                             children: [
//                                               const SizedBox(
//                                                 height: 10,
//                                               ),
//                                               mainClientDetail!
//                                                       .data.receipts.isNotEmpty
//                                                   ? Padding(
//                                                       padding:
//                                                           const EdgeInsets.only(
//                                                               left: 12,
//                                                               right: 12,
//                                                               top: 12,
//                                                               bottom: 12),
//                                                       child: ListView.builder(
//                                                         physics:
//                                                             const NeverScrollableScrollPhysics(),
//                                                         shrinkWrap: true,
//                                                         itemCount:
//                                                             mainClientDetail!
//                                                                 .data
//                                                                 .receipts
//                                                                 .length,
//                                                         itemBuilder:
//                                                             (context, index) {
//                                                           return Padding(
//                                                             padding:
//                                                                 const EdgeInsets
//                                                                     .only(
//                                                                     bottom: 10),
//                                                             child: Container(
//                                                               decoration: BoxDecoration(
//                                                                   boxShadow: [
//                                                                     BoxShadow(
//                                                                       color: Colors
//                                                                           .grey
//                                                                           .withOpacity(
//                                                                               0.2),
//                                                                       spreadRadius:
//                                                                           1,
//                                                                       blurRadius:
//                                                                           1,
//                                                                       offset:
//                                                                           const Offset(
//                                                                               1,
//                                                                               1),
//                                                                     )
//                                                                   ],
//                                                                   borderRadius:
//                                                                       BorderRadius
//                                                                           .circular(
//                                                                               5),
//                                                                   color: Colors
//                                                                       .white),
//                                                               child: Padding(
//                                                                 padding:
//                                                                     const EdgeInsets
//                                                                         .all(
//                                                                         14.0),
//                                                                 child: Column(
//                                                                   crossAxisAlignment:
//                                                                       CrossAxisAlignment
//                                                                           .start,
//                                                                   children: [
//                                                                     Row(
//                                                                       mainAxisAlignment:
//                                                                           MainAxisAlignment
//                                                                               .spaceBetween,
//                                                                       children: [
//                                                                         SizedBox(
//                                                                           width:
//                                                                               MediaQuery.of(context).size.width * 0.6,
//                                                                           child: Text(
//                                                                               "Receipt No : ${mainClientDetail!.data.receipts[index].receiptNumber.toString()}",
//                                                                               overflow: TextOverflow.ellipsis,
//                                                                               style: const TextStyle(
//                                                                                 fontSize: 16,
//                                                                                 fontWeight: FontWeight.w600,
//                                                                               )),
//                                                                         ),
//                                                                         Container(
//                                                                           decoration: BoxDecoration(
//                                                                               borderRadius: BorderRadius.circular(2),
//                                                                               color: const Color(0xffe6fbec)),
//                                                                           child:
//                                                                               Center(
//                                                                             child:
//                                                                                 Padding(
//                                                                               padding: const EdgeInsets.only(left: 12, right: 12, top: 6, bottom: 6),
//                                                                               child: Text(mainClientDetail!.data.receipts[index].paidAmount.toString(),
//                                                                                   style: const TextStyle(
//                                                                                     color: Colors.green,
//                                                                                     fontSize: 14,
//                                                                                     fontWeight: FontWeight.w600,
//                                                                                   )),
//                                                                             ),
//                                                                           ),
//                                                                         )
//                                                                       ],
//                                                                     ),
//                                                                     const SizedBox(
//                                                                       height: 5,
//                                                                     ),
//                                                                     SizedBox(
//                                                                       width: MediaQuery.of(context)
//                                                                               .size
//                                                                               .width *
//                                                                           0.6,
//                                                                       child:
//                                                                           SizedBox(
//                                                                         width: MediaQuery.of(context).size.width *
//                                                                             0.41,
//                                                                         child:
//                                                                             Text(
//                                                                           "Invoice No : ${mainClientDetail!.data.receipts[index].invoiceNumber.toString()}",
//                                                                           overflow:
//                                                                               TextOverflow.ellipsis,
//                                                                           style:
//                                                                               const TextStyle(
//                                                                             fontSize:
//                                                                                 14,
//                                                                             fontWeight:
//                                                                                 FontWeight.w400,
//                                                                           ),
//                                                                         ),
//                                                                       ),
//                                                                     ),
//                                                                     const SizedBox(
//                                                                       height: 5,
//                                                                     ),
//                                                                     Row(
//                                                                       mainAxisAlignment:
//                                                                           MainAxisAlignment
//                                                                               .start,
//                                                                       children: [
//                                                                         const Icon(
//                                                                           Icons
//                                                                               .person,
//                                                                           color:
//                                                                               Colors.grey,
//                                                                           size:
//                                                                               20,
//                                                                         ),
//                                                                         const SizedBox(
//                                                                           width:
//                                                                               8,
//                                                                         ),
//                                                                         SizedBox(
//                                                                           width:
//                                                                               MediaQuery.of(context).size.width * 0.7,
//                                                                           child: Text(
//                                                                               "Collected by : ${mainClientDetail!.data.receipts[index].collectedBy.toString()} ",
//                                                                               maxLines: 1,
//                                                                               overflow: TextOverflow.ellipsis,
//                                                                               style: const TextStyle(
//                                                                                 fontSize: 14,
//                                                                                 fontWeight: FontWeight.w400,
//                                                                               )),
//                                                                         ),
//                                                                       ],
//                                                                     ),
//                                                                     Row(
//                                                                       mainAxisAlignment:
//                                                                           MainAxisAlignment
//                                                                               .spaceBetween,
//                                                                       children: [
//                                                                         Row(
//                                                                           children: [
//                                                                             Column(
//                                                                               crossAxisAlignment: CrossAxisAlignment.start,
//                                                                               children: [
//                                                                                 const SizedBox(
//                                                                                   height: 5,
//                                                                                 ),
//                                                                                 Row(
//                                                                                   children: [
//                                                                                     const Icon(
//                                                                                       Icons.calendar_month,
//                                                                                       color: Colors.grey,
//                                                                                       size: 20,
//                                                                                     ),
//                                                                                     const SizedBox(
//                                                                                       width: 8,
//                                                                                     ),
//                                                                                     Text(mainClientDetail!.data.receipts[index].receiptDate.toString(),
//                                                                                         maxLines: 2,
//                                                                                         overflow: TextOverflow.ellipsis,
//                                                                                         style: const TextStyle(
//                                                                                           fontSize: 14,
//                                                                                           fontWeight: FontWeight.w400,
//                                                                                         )),
//                                                                                   ],
//                                                                                 ),
//                                                                               ],
//                                                                             ),
//                                                                           ],
//                                                                         ),
//                                                                         Row(
//                                                                           children: [
//                                                                             InkWell(
//                                                                               onTap: () {
//                                                                                 Navigator.push(
//                                                                                   context,
//                                                                                   MaterialPageRoute(builder: (context) => ViewReceipt(widget.token, mainClientDetail!.data.receipts[index].receiptId.toString(), widget.clientId, mainClientDetail!.data.receipts[index].receiptNumber.toString())),
//                                                                                 );
//                                                                               },
//                                                                               child: Container(
//                                                                                 decoration: BoxDecoration(borderRadius: BorderRadius.circular(2), color: const Color(0xffe9d9fd)),
//                                                                                 child: const Padding(
//                                                                                   padding: EdgeInsets.all(8.0),
//                                                                                   child: Icon(Icons.local_print_shop_outlined, color: Color(0xff9747FF)),
//                                                                                 ),
//                                                                               ),
//                                                                             ),
//                                                                             const SizedBox(
//                                                                               width: 10,
//                                                                             ),
//                                                                             InkWell(
//                                                                               onTap: () {
//                                                                                 Navigator.push(
//                                                                                   context,
//                                                                                   MaterialPageRoute(builder: (context) => EditReceipt(widget.token, mainClientDetail!.data.receipts[index].receiptId.toString())),
//                                                                                 );
//                                                                               },
//                                                                               child: Container(
//                                                                                 decoration: BoxDecoration(borderRadius: BorderRadius.circular(2), color: const Color(0xffaedcf4)),
//                                                                                 child: const Padding(
//                                                                                   padding: EdgeInsets.all(8.0),
//                                                                                   child: Icon(Icons.mode_edit_outlined, color: Colors.blue),
//                                                                                 ),
//                                                                               ),
//                                                                             ),
//                                                                             const SizedBox(
//                                                                               width: 10,
//                                                                             ),
//                                                                             InkWell(
//                                                                               onTap: () {
//                                                                                 showDialog(
//                                                                                     context: context,
//                                                                                     builder: (BuildContext context) {
//                                                                                       return AlertDialog(
//                                                                                         scrollable: true,
//                                                                                         title: const Text('Please Confirm'),
//                                                                                         content: const Text('Are you sure to Delete?'),
//                                                                                         actions: [
//                                                                                           TextButton(
//                                                                                               onPressed: () {
//                                                                                                 Navigator.of(context).pop();
//                                                                                               },
//                                                                                               child: const Text('No')),
//                                                                                           TextButton(
//                                                                                               onPressed: () async {
//                                                                                                 Common.showProgressDialog(context, "Loading..");
//                                                                                                 ReceiptDeleteModel deleteReceipt = await HttpService.deleteReceipt(widget.token, mainClientDetail!.data.receipts[index].receiptId.toString());
//                                                                                                 if (deleteReceipt.data == true) {
//                                                                                                   Common.toastMessaage(deleteReceipt.message, Colors.green);
//                                                                                                   if (context.mounted) {
//                                                                                                     Navigator.pop(context);
//                                                                                                     Navigator.pop(context);
//                                                                                                   }
//                                                                                                 } else {
//                                                                                                   Common.toastMessaage(deleteReceipt.message, Colors.red);
//                                                                                                   if (context.mounted) {
//                                                                                                     Navigator.of(context).pop();
//                                                                                                   }
//                                                                                                 }
//                                                                                               },
//                                                                                               child: const Text('Yes')),
//                                                                                           TextButton(
//                                                                                               onPressed: () {
//                                                                                                 Navigator.of(context).pop();
//                                                                                               },
//                                                                                               child: const Text('No')),
//                                                                                         ],
//                                                                                       );
//                                                                                     });
//                                                                               },
//                                                                               child: Container(
//                                                                                 decoration: BoxDecoration(borderRadius: BorderRadius.circular(2), color: const Color(0xfffcbcbc)),
//                                                                                 child: const Padding(
//                                                                                   padding: EdgeInsets.all(8.0),
//                                                                                   child: Icon(Icons.delete_outline, color: Colors.red),
//                                                                                 ),
//                                                                               ),
//                                                                             ),
//                                                                             const SizedBox(
//                                                                               width: 10,
//                                                                             ),
//                                                                             mainClientDetail!.data.receipts[index].uploadedFile != ''
//                                                                                 ? InkWell(
//                                                                                     onTap: () {
//                                                                                       Navigator.push(
//                                                                                         context,
//                                                                                         MaterialPageRoute(builder: (context) => WebViewPage('image', mainClientDetail!.data.receipts[index].uploadedFile.toString())),
//                                                                                       );
//                                                                                     },
//                                                                                     child: Container(
//                                                                                       decoration: BoxDecoration(borderRadius: BorderRadius.circular(2), color: Colors.green.shade100),
//                                                                                       child: const Padding(
//                                                                                         padding: EdgeInsets.all(8.0),
//                                                                                         child: Icon(Icons.screenshot, color: Colors.green),
//                                                                                       ),
//                                                                                     ),
//                                                                                   )
//                                                                                 : const SizedBox()
//                                                                           ],
//                                                                         )
//                                                                       ],
//                                                                     )
//                                                                   ],
//                                                                 ),
//                                                               ),
//                                                             ),
//                                                           );
//                                                         },
//                                                       ),
//                                                     )
//                                                   : Center(
//                                                       child: Column(
//                                                         mainAxisAlignment:
//                                                             MainAxisAlignment
//                                                                 .center,
//                                                         crossAxisAlignment:
//                                                             CrossAxisAlignment
//                                                                 .center,
//                                                         children: [
//                                                           SizedBox(
//                                                             width: 180,
//                                                             height: 180,
//                                                             child: Image.asset(
//                                                               "assets/icons/nodatafound.png",
//                                                             ),
//                                                           ),
//                                                           const Text(
//                                                             'No Data Found',
//                                                             style: TextStyle(
//                                                                 fontSize: 16,
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .w500),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     )
//                                             ],
//                                           )
//                                         : selectedIndex == 3
//                                             ? Column(
//                                                 children: [
//                                                   const SizedBox(
//                                                     height: 10,
//                                                   ),
//                                                   mainClientDetail!
//                                                           .data
//                                                           .renewalLists
//                                                           .isNotEmpty
//                                                       ? Padding(
//                                                           padding:
//                                                               const EdgeInsets
//                                                                   .only(
//                                                                   left: 12,
//                                                                   right: 12,
//                                                                   top: 12,
//                                                                   bottom: 12),
//                                                           child:
//                                                               ListView.builder(
//                                                             physics:
//                                                                 const NeverScrollableScrollPhysics(),
//                                                             shrinkWrap: true,
//                                                             itemCount:
//                                                                 mainClientDetail!
//                                                                     .data
//                                                                     .renewalLists
//                                                                     .length,
//                                                             itemBuilder:
//                                                                 (context,
//                                                                     index) {
//                                                               return Padding(
//                                                                 padding:
//                                                                     const EdgeInsets
//                                                                         .only(
//                                                                         bottom:
//                                                                             8.0,
//                                                                         top:
//                                                                             0.0),
//                                                                 child:
//                                                                     GestureDetector(
//                                                                   onTap: () {
//                                                                     if (mainClientDetail!
//                                                                             .data
//                                                                             .renewalLists[index]
//                                                                             .isRenewed ==
//                                                                         false) {
//                                                                       setState(
//                                                                           () {
//                                                                         Navigator.push(
//                                                                             context,
//                                                                             MaterialPageRoute(
//                                                                                 builder: (context) => RenewalFollowup(mainClientDetail!.data.renewalLists[index].id, DateTime.now()))).then(
//                                                                             (_) {
//                                                                           getData();
//                                                                         });
//                                                                       });
//                                                                     }
//                                                                   },
//                                                                   child:
//                                                                       Container(
//                                                                     width: MediaQuery.of(context)
//                                                                             .size
//                                                                             .width *
//                                                                         .9,
//                                                                     decoration: BoxDecoration(
//                                                                         color: Colors
//                                                                             .white,
//                                                                         borderRadius:
//                                                                             BorderRadius.circular(8)),
//                                                                     child:
//                                                                         Padding(
//                                                                       padding: const EdgeInsets
//                                                                           .all(
//                                                                           16.0),
//                                                                       child:
//                                                                           Column(
//                                                                         children: [
//                                                                           Row(
//                                                                             crossAxisAlignment:
//                                                                                 CrossAxisAlignment.start,
//                                                                             mainAxisAlignment:
//                                                                                 MainAxisAlignment.spaceBetween,
//                                                                             children: [
//                                                                               Column(
//                                                                                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                                                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                                                                 children: [
//                                                                                   Row(
//                                                                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                                                                     children: [
//                                                                                       const Icon(
//                                                                                         Icons.shopping_basket,
//                                                                                         size: 20,
//                                                                                       ),
//                                                                                       SizedBox(
//                                                                                         width: MediaQuery.of(context).size.width * .50,
//                                                                                         child: Text(
//                                                                                           " ${mainClientDetail!.data.renewalLists[index].products}",
//                                                                                           style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                                                                                         ),
//                                                                                       ),
//                                                                                     ],
//                                                                                   ),
//                                                                                   const SizedBox(
//                                                                                     height: 10,
//                                                                                   ),
//                                                                                   Row(
//                                                                                     children: [
//                                                                                       const Icon(
//                                                                                         Icons.phone,
//                                                                                         size: 18,
//                                                                                       ),
//                                                                                       SizedBox(
//                                                                                         width: MediaQuery.of(context).size.width * .50,
//                                                                                         child: Text(
//                                                                                           overflow: TextOverflow.ellipsis,
//                                                                                           " ${mainClientDetail!.data.renewalLists[index].contactNo}",
//                                                                                           style: const TextStyle(fontSize: 14),
//                                                                                         ),
//                                                                                       ),
//                                                                                     ],
//                                                                                   ),
//                                                                                   const SizedBox(
//                                                                                     height: 10,
//                                                                                   ),
//                                                                                   Row(
//                                                                                     children: [
//                                                                                       const Icon(
//                                                                                         Icons.calendar_month,
//                                                                                         size: 18,
//                                                                                       ),
//                                                                                       SizedBox(
//                                                                                         width: MediaQuery.of(context).size.width * .50,
//                                                                                         child: Text(
//                                                                                           overflow: TextOverflow.ellipsis,
//                                                                                           " ${mainClientDetail!.data.renewalLists[index].startDate} To ${mainClientDetail!.data.renewalLists[index].endDate}",
//                                                                                           style: const TextStyle(fontSize: 14),
//                                                                                         ),
//                                                                                       ),
//                                                                                     ],
//                                                                                   ),
//                                                                                   const SizedBox(
//                                                                                     height: 10,
//                                                                                   ),
//                                                                                   Row(
//                                                                                     children: [
//                                                                                       const Icon(
//                                                                                         Icons.currency_rupee,
//                                                                                         size: 18,
//                                                                                         color: Colors.black,
//                                                                                       ),
//                                                                                       Text(
//                                                                                         overflow: TextOverflow.ellipsis,
//                                                                                         " ${mainClientDetail!.data.renewalLists[index].cost}/-",
//                                                                                         style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
//                                                                                       ),
//                                                                                       const SizedBox(
//                                                                                         height: 10,
//                                                                                       ),
//                                                                                     ],
//                                                                                   ),
//                                                                                 ],
//                                                                               ),
//                                                                               Column(
//                                                                                 crossAxisAlignment: CrossAxisAlignment.end,
//                                                                                 children: [
//                                                                                   Container(
//                                                                                     color: mainClientDetail!.data.renewalLists[index].isRenewed == false ? Colors.red : Colors.teal,
//                                                                                     child: Padding(
//                                                                                       padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
//                                                                                       child: Text(
//                                                                                         mainClientDetail!.data.renewalLists[index].isRenewed == true ? "Renewed" : "Not Renewed",
//                                                                                         style: const TextStyle(color: Colors.white),
//                                                                                       ),
//                                                                                     ),
//                                                                                   ),
//                                                                                   const SizedBox(
//                                                                                     height: 10,
//                                                                                   ),
//                                                                                   Container(
//                                                                                     color: Colors.yellow,
//                                                                                     child: Padding(
//                                                                                       padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
//                                                                                       child: Text(
//                                                                                         overflow: TextOverflow.ellipsis,
//                                                                                         mainClientDetail!.data.renewalLists[index].remainingDays,
//                                                                                         style: const TextStyle(fontSize: 14, color: Colors.black),
//                                                                                       ),
//                                                                                     ),
//                                                                                   )
//                                                                                 ],
//                                                                               )
//                                                                             ],
//                                                                           ),
//                                                                           Row(
//                                                                             mainAxisAlignment:
//                                                                                 MainAxisAlignment.end,
//                                                                             children: [
//                                                                               Visibility(
//                                                                                 visible: mainClientDetail!.data.renewalLists[index].isRenewed == false,
//                                                                                 child: InkWell(
//                                                                                   onTap: () async {
//                                                                                     Common.showProgressDialog(context, "Loading..");
//                                                                                     getRenewalReminderMessage(mainClientDetail!.data.renewalLists[index].id, mainClientDetail!.data.renewalLists[index].contactNo);
//                                                                                     recieverName.text = mainClientDetail!.data.renewalLists[index].clientName;
//                                                                                     contactNumber.text = mainClientDetail!.data.renewalLists[index].contactNo;

//                                                                                     // setState(() {});
//                                                                                   },
//                                                                                   child: Container(
//                                                                                     height: 40,
//                                                                                     decoration: BoxDecoration(borderRadius: BorderRadius.circular(2), color: Colors.teal),
//                                                                                     child: Padding(padding: const EdgeInsets.all(8.0), child: Image.asset("assets/icons/whatsapp_white.png")),
//                                                                                   ),
//                                                                                 ),
//                                                                               ),
//                                                                               const SizedBox(
//                                                                                 width: 10,
//                                                                               ),
//                                                                               Visibility(
//                                                                                 visible: mainClientDetail!.data.renewalLists[index].isRenewed == false,
//                                                                                 child: InkWell(
//                                                                                   onTap: () {
//                                                                                     if (mainClientDetail!.data.renewalLists[index].isRenewed == "quick") {
//                                                                                       Navigator.push(
//                                                                                           context,
//                                                                                           MaterialPageRoute(
//                                                                                             builder: (context) => RenewQuickRenewal(
//                                                                                               id: mainClientDetail!.data.renewalLists[index].id,
//                                                                                             ),
//                                                                                           )).then((_) {
//                                                                                         getData();
//                                                                                       });
//                                                                                     } else {
//                                                                                       Navigator.push(
//                                                                                           context,
//                                                                                           MaterialPageRoute(
//                                                                                             builder: (context) => RenewCustomRenewal(
//                                                                                               renId: mainClientDetail!.data.renewalLists[index].id,
//                                                                                               renewalType: mainClientDetail!.data.renewalLists[index].renewalType,
//                                                                                             ),
//                                                                                           )).then((_) {
//                                                                                         getData();
//                                                                                       });
//                                                                                     }
//                                                                                   },
//                                                                                   child: Container(
//                                                                                     decoration: BoxDecoration(borderRadius: BorderRadius.circular(2), color: Colors.green),
//                                                                                     child: const Padding(
//                                                                                       padding: EdgeInsets.all(8.0),
//                                                                                       child: Icon(Icons.restart_alt, color: Colors.white),
//                                                                                     ),
//                                                                                   ),
//                                                                                 ),
//                                                                               ),
//                                                                               const SizedBox(
//                                                                                 width: 10,
//                                                                               ),
//                                                                               Visibility(
//                                                                                 visible: mainClientDetail!.data.renewalLists[index].isRenewed == false,
//                                                                                 child: InkWell(
//                                                                                   onTap: () {
//                                                                                     if (mainClientDetail!.data.renewalLists[index].renewalType == "quick") {
//                                                                                       Navigator.push(
//                                                                                           context,
//                                                                                           MaterialPageRoute(
//                                                                                               builder: (context) => EditQuickRenewalScreen(
//                                                                                                     id: mainClientDetail!.data.renewalLists[index].id,
//                                                                                                   ))).then((r) {
//                                                                                         getData();
//                                                                                       });
//                                                                                     } else {
//                                                                                       Navigator.push(
//                                                                                           context,
//                                                                                           MaterialPageRoute(
//                                                                                               builder: (context) => EditCustomRenewal(
//                                                                                                     renId: mainClientDetail!.data.renewalLists[index].id,
//                                                                                                     renewalType: mainClientDetail!.data.renewalLists[index].renewalType,
//                                                                                                   ))).then((_) {
//                                                                                         getData();
//                                                                                       });
//                                                                                     }
//                                                                                   },
//                                                                                   child: Container(
//                                                                                     decoration: BoxDecoration(borderRadius: BorderRadius.circular(2), color: Colors.blueAccent),
//                                                                                     child: const Padding(
//                                                                                       padding: EdgeInsets.all(8.0),
//                                                                                       child: Icon(Icons.edit, color: Colors.white),
//                                                                                     ),
//                                                                                   ),
//                                                                                 ),
//                                                                               ),
//                                                                               const SizedBox(
//                                                                                 width: 10,
//                                                                               ),
//                                                                               InkWell(
//                                                                                 onTap: () {
//                                                                                   showDialog(
//                                                                                       context: context,
//                                                                                       builder: (BuildContext context) {
//                                                                                         return AlertDialog(
//                                                                                           scrollable: true,
//                                                                                           title: const Text('Please Confirm'),
//                                                                                           content: const Text('Are you sure to Hide?'),
//                                                                                           actions: [
//                                                                                             TextButton(
//                                                                                                 onPressed: () {
//                                                                                                   Navigator.of(context).pop();
//                                                                                                 },
//                                                                                                 child: const Text('No')),
//                                                                                             TextButton(
//                                                                                                 onPressed: () async {
//                                                                                                   Navigator.push(
//                                                                                                       context,
//                                                                                                       MaterialPageRoute(
//                                                                                                         builder: (context) => const RenewalDashboard(),
//                                                                                                       ));
//                                                                                                   await hide(mainClientDetail!.data.renewalLists[index].id);
//                                                                                                   getData();
//                                                                                                 },
//                                                                                                 child: const Text('Yes')),
//                                                                                           ],
//                                                                                         );
//                                                                                       });
//                                                                                 },
//                                                                                 child: Container(
//                                                                                   decoration: BoxDecoration(borderRadius: BorderRadius.circular(2), color: Colors.grey),
//                                                                                   child: const Padding(
//                                                                                     padding: EdgeInsets.all(8.0),
//                                                                                     child: Icon(Icons.visibility_off, color: Colors.white),
//                                                                                   ),
//                                                                                 ),
//                                                                               ),
//                                                                               const SizedBox(
//                                                                                 width: 10,
//                                                                               ),
//                                                                               InkWell(
//                                                                                 onTap: () {
//                                                                                   Navigator.push(
//                                                                                       context,
//                                                                                       MaterialPageRoute(
//                                                                                         builder: (context) => ViewHistory(
//                                                                                           id: mainClientDetail!.data.renewalLists[index].id,
//                                                                                           title: mainClientDetail!.data.renewalLists[index].clientName,
//                                                                                         ),
//                                                                                       ));
//                                                                                 },
//                                                                                 child: Container(
//                                                                                   decoration: BoxDecoration(borderRadius: BorderRadius.circular(2), color: Colors.blueGrey),
//                                                                                   child: const Padding(
//                                                                                     padding: EdgeInsets.all(8.0),
//                                                                                     child: Icon(Icons.history, color: Colors.white),
//                                                                                   ),
//                                                                                 ),
//                                                                               ),
//                                                                             ],
//                                                                           ),
//                                                                         ],
//                                                                       ),
//                                                                     ),
//                                                                   ),
//                                                                 ),
//                                                               );
//                                                             },
//                                                           ),
//                                                         )
//                                                       : Center(
//                                                           child: Column(
//                                                             mainAxisAlignment:
//                                                                 MainAxisAlignment
//                                                                     .center,
//                                                             crossAxisAlignment:
//                                                                 CrossAxisAlignment
//                                                                     .center,
//                                                             children: [
//                                                               SizedBox(
//                                                                 width: 180,
//                                                                 height: 180,
//                                                                 child:
//                                                                     Image.asset(
//                                                                   "assets/icons/nodatafound.png",
//                                                                 ),
//                                                               ),
//                                                               const Text(
//                                                                 'No Data Found',
//                                                                 style: TextStyle(
//                                                                     fontSize:
//                                                                         16,
//                                                                     fontWeight:
//                                                                         FontWeight
//                                                                             .w500),
//                                                               ),
//                                                             ],
//                                                           ),
//                                                         )
//                                                 ],
//                                               )
//                                             : const SizedBox(),
//                             const SizedBox(
//                               height: 70,
//                             )
//                           ],
//                         ),
//                       ),
//                       Container(
//                         height: 60.0,
//                         color: Colors.grey.shade200,
//                         child: Center(
//                             child: Padding(
//                           padding: const EdgeInsets.only(left: 40),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               mainClientDetail!.data.invoice.isNotEmpty
//                                   ? Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.start,
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.center,
//                                       children: [
//                                         SizedBox(
//                                             width: MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 0.5,
//                                             child: const Text(
//                                               'Total Invoice Amount ',
//                                               style: TextStyle(
//                                                   color: Colors.black,
//                                                   fontSize: 15,
//                                                   fontWeight: FontWeight.bold),
//                                             )),
//                                         Text(
//                                           ': ${mainClientDetail!.data.totalInvoiceAmount}',
//                                           style: const TextStyle(
//                                               color: Colors.black,
//                                               fontSize: 15,
//                                               fontWeight: FontWeight.bold),
//                                         ),
//                                       ],
//                                     )
//                                   : const SizedBox(),
//                               mainClientDetail!.data.receipts.isNotEmpty
//                                   ? Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.start,
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.center,
//                                       children: [
//                                         SizedBox(
//                                             width: MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 0.5,
//                                             child: const Text(
//                                               'Total Paid Amount ',
//                                               style: TextStyle(
//                                                   color: Colors.green,
//                                                   fontSize: 15,
//                                                   fontWeight: FontWeight.bold),
//                                             )),
//                                         Text(
//                                           ': ${mainClientDetail!.data.totalReceiptAmount}',
//                                           style: const TextStyle(
//                                               color: Colors.green,
//                                               fontSize: 15,
//                                               fontWeight: FontWeight.bold),
//                                         ),
//                                       ],
//                                     )
//                                   : const SizedBox()
//                             ],
//                           ),
//                         )),
//                       ),
//                     ],
//                   )
//                 : Center(
//                     child: Lottie.asset('assets/main/loading.json',
//                         fit: BoxFit.fill),
//                   ))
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

//   getRenewalReminderMessage(String renewalId, String contactId) async {
//     template = await HttpService.getRenewalReminderMessage(renewalId);
//     if (template != null && template!.status == true) {
//       setState(() {
//         Navigator.pop(context);
//         reminderBottomSheet(renewalId, contactId);
//       });
//     } else {
//       Common.toastMessaage(template!.message, Colors.red);
//       Navigator.pop(context);
//       setState(() {});
//     }
//   }

//   reminderBottomSheet(String id, String contactNo) {
//     showModalBottomSheet(
//       isScrollControlled: true,
//       context: context,
//       builder: (context) {
//         return StatefulBuilder(builder: (context, setState) {
//           return Padding(
//             padding: EdgeInsets.only(
//                 bottom: MediaQuery.of(context).viewInsets.bottom),
//             child: SingleChildScrollView(
//               child: Form(
//                   key: formKey,
//                   child: Container(
//                     padding: const EdgeInsets.all(20.0),
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       crossAxisAlignment: CrossAxisAlignment.stretch,
//                       children: [
//                         const Text(
//                           "Send Reminder",
//                           style: TextStyle(
//                             color: Colors.green,
//                             fontSize: 20,
//                             fontStyle: FontStyle.normal,
//                           ),
//                         ),
//                         const SizedBox(height: 10.0),
//                         TextFormField(
//                           readOnly: true,
//                           controller: recieverName,
//                           validator: (value) {
//                             if (value!.isEmpty) {
//                               return "Please EnterName";
//                             }
//                             return null;
//                           },
//                           decoration: const InputDecoration(
//                               labelText: 'Name',
//                               prefixIcon:
//                                   Icon(Icons.person, color: Colors.grey),
//                               border: OutlineInputBorder(),
//                               focusedBorder: OutlineInputBorder(
//                                 borderSide: BorderSide(color: Colors.grey),
//                               ),
//                               labelStyle: TextStyle(color: Colors.grey)),
//                         ),
//                         const SizedBox(height: 10.0),
//                         TextFormField(
//                           readOnly: true,
//                           controller: contactNumber,
//                           validator: (value) {
//                             if (value!.isEmpty) {
//                               return "Please Enter Contact Number";
//                             }
//                             return null;
//                           },
//                           decoration: const InputDecoration(
//                               labelText: 'Contact No',
//                               prefixIcon: Icon(Icons.phone, color: Colors.grey),
//                               border: OutlineInputBorder(),
//                               focusedBorder: OutlineInputBorder(
//                                 borderSide: BorderSide(color: Colors.grey),
//                               ),
//                               labelStyle: TextStyle(color: Colors.grey)),
//                         ),
//                         const Padding(
//                           padding: EdgeInsets.only(
//                               top: 10.0, left: 4.0, bottom: 4.0),
//                           child: Text("Reminder Message"),
//                         ),
//                         Container(
//                           decoration: BoxDecoration(
//                               border: Border.all(),
//                               borderRadius: BorderRadius.circular(5)),
//                           child: Padding(
//                             padding: const EdgeInsets.all(16.0),
//                             child: Text(template!.data.message),
//                           ),
//                         ),
//                         const SizedBox(height: 20.0),
//                         Container(
//                           height: 40,
//                           width: double.maxFinite,
//                           decoration: const BoxDecoration(
//                             color: Color(0xFF3375e0),
//                             borderRadius: BorderRadius.all(Radius.circular(8)),
//                           ),
//                           child: RawMaterialButton(
//                             onPressed: () async {
//                               Navigator.pop(context);
//                               await postReminder(id, contactNo);
//                             },
//                             child: const Text("Send Reminder",
//                                 style: TextStyle(color: Colors.white)),
//                           ),
//                         )
//                       ],
//                     ),
//                   )),
//             ),
//           );
//         });
//       },
//     );
//   }

//   postReminder(String renewalId, String contactNumber) async {
//     postReminderRes = await HttpService.postReminder(
//         renewalId,
//         contactNumber,
//         template!.data.templateType,
//         template!.data.templateName,
//         template!.data.templateId,
//         template!.data.customerId,
//         template!.data.message);
//     if (postReminderRes != null && postReminderRes!.status == true) {
//       Common.toastMessaage(postReminderRes!.message, Colors.green);
//     } else {
//       Common.toastMessaage(postReminderRes!.message, Colors.red);
//     }
//   }

//   hide(id) async {
//     hideResponse = await HttpService.hideRenewal(id);
//     if (hideResponse != null && hideResponse!.status == true) {
//       Common.toastMessaage(hideResponse!.message, Colors.green);
//     } else {
//       Common.toastMessaage(hideResponse!.message, Colors.red);
//     }
//   }

//   Padding leadListWidget(BuildContext context, int index) {
//     return Padding(
//       padding: const EdgeInsets.only(left: 10, right: 10, bottom: 10),
//       child: GestureDetector(
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//                 builder: (context) => LeadDetails(
//                       widget.token,
//                       updateLeadPermission == "true" ? true : false,
//                       deleteLeadPermission == "true" ? true : false,
//                       cloudCallPermission == "true" ? true : false,
//                       mainClientDetail!.data.leadLists[index].callMasterId,
//                       pageName: "",
//                     )),
//           );
//         },
//         child: Container(
//           width: MediaQuery.of(context).size.width * 1,
//           decoration: BoxDecoration(
//             color: mainClientDetail!.data.leadLists[index].isSelected == false
//                 ? Colors.grey.shade100
//                 : Colors.blue.shade100,
//             boxShadow: const [
//               BoxShadow(
//                 color: Colors.grey,
//                 offset: Offset(2.0, 2.0),
//               )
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
//                                 if (mainClientDetail!
//                                         .data.leadLists[index].priority ==
//                                     '1')
//                                   Container(
//                                     width: 10.0,
//                                     height: 10.0,
//                                     decoration: const BoxDecoration(
//                                       color: Colors.grey,
//                                       shape: BoxShape.circle,
//                                     ),
//                                   ),
//                                 if (mainClientDetail!
//                                         .data.leadLists[index].priority ==
//                                     '2')
//                                   Container(
//                                     width: 10.0,
//                                     height: 10.0,
//                                     decoration: const BoxDecoration(
//                                       color: Colors.green,
//                                       shape: BoxShape.circle,
//                                     ),
//                                   ),
//                                 if (mainClientDetail!
//                                         .data.leadLists[index].priority ==
//                                     '3')
//                                   Container(
//                                     width: 10.0,
//                                     height: 10.0,
//                                     decoration: const BoxDecoration(
//                                       color: Colors.red,
//                                       shape: BoxShape.circle,
//                                     ),
//                                   ),
//                                 if (mainClientDetail!
//                                         .data.leadLists[index].priority ==
//                                     '4')
//                                   Container(
//                                     width: 10.0,
//                                     height: 10.0,
//                                     decoration: const BoxDecoration(
//                                       color: Colors.black,
//                                       shape: BoxShape.circle,
//                                     ),
//                                   ),
//                                 const SizedBox(
//                                   width: 5,
//                                 ),
//                                 SizedBox(
//                                   width:
//                                       MediaQuery.of(context).size.width * .46,
//                                   child: Text(
//                                     mainClientDetail!
//                                         .data.leadLists[index].clientName
//                                         .toString(),
//                                     // mainClientDetail!.data.leadLists.length.toString(),
//                                     style: TextStyle(
//                                         fontSize: 16,
//                                         decoration: mainClientDetail!
//                                                     .data
//                                                     .leadLists[index]
//                                                     .priority ==
//                                                 "4"
//                                             ? TextDecoration.lineThrough
//                                             : null,
//                                         decorationThickness: 1.5,
//                                         decorationColor: Colors.red,
//                                         color: mainClientDetail!.data
//                                                 .leadLists[index].isCustomer
//                                             ? Colors.green
//                                             : Colors.black,
//                                         fontWeight: FontWeight.bold),
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                 ),
//                                 Align(
//                                   alignment: Alignment.topRight,
//                                   child: Container(
//                                     decoration: BoxDecoration(
//                                         color: Colors.pink.shade100,
//                                         borderRadius: BorderRadius.circular(5)),
//                                     child: Padding(
//                                       padding: const EdgeInsets.only(
//                                           left: 5, right: 5, top: 2, bottom: 2),
//                                       child: Text(
//                                         mainClientDetail!
//                                             .data.leadLists[index].leadCategory
//                                             .toString(),
//                                         style: const TextStyle(
//                                           fontSize: 13,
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
//                                   visible: mainClientDetail!.data
//                                               .leadLists[index].categoryCount
//                                               .toString() !=
//                                           "1" &&
//                                       mainClientDetail!.data.leadLists[index]
//                                               .categoryCount
//                                               .toString() !=
//                                           "",
//                                   child: Container(
//                                     height: 20,
//                                     width: 20,
//                                     decoration: const BoxDecoration(
//                                         color: Colors.red,
//                                         shape: BoxShape.circle),
//                                     child: Center(
//                                       child: Text(
//                                         mainClientDetail!
//                                             .data.leadLists[index].categoryCount
//                                             .toString(),
//                                         // mainClientDetail!.data.leadLists.length.toString(),
//                                         style: const TextStyle(
//                                             fontSize: 12,
//                                             color: Colors.white,
//                                             fontWeight: FontWeight.bold),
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
//                     const SizedBox(
//                       height: 3,
//                     ),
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
//                                       mainClientDetail!
//                                           .data.leadLists[index].contactNumber1
//                                           .toString(),
//                                       style: const TextStyle(
//                                           fontSize: 13,
//                                           color: Colors.black54,
//                                           fontWeight: FontWeight.w500),
//                                     ),
//                                     Row(
//                                       mainAxisAlignment:
//                                           MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         SizedBox(
//                                           width: 150,
//                                           child: Text(
//                                             'Assigned to : ${mainClientDetail!.data.leadLists[index].staffName}',
//                                             style: const TextStyle(
//                                                 fontSize: 13,
//                                                 color: Colors.black54,
//                                                 fontWeight: FontWeight.w500),
//                                             overflow: TextOverflow.ellipsis,
//                                           ),
//                                         ),
//                                         Container(
//                                           decoration: BoxDecoration(
//                                               color: _colors[mainClientDetail!
//                                                   .data
//                                                   .leadLists[index]
//                                                   .callResultId],
//                                               borderRadius:
//                                                   BorderRadius.circular(5)),
//                                           child: Padding(
//                                             padding: const EdgeInsets.only(
//                                                 left: 5,
//                                                 right: 5,
//                                                 top: 2,
//                                                 bottom: 2),
//                                             child: Text(
//                                               mainClientDetail!.data
//                                                   .leadLists[index].callResult
//                                                   .toString(),
//                                               style: const TextStyle(
//                                                   fontSize: 13,
//                                                   color: Colors.white,
//                                                   fontWeight: FontWeight.w500),
//                                             ),
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                     const SizedBox(
//                                       height: 2,
//                                     ),
//                                     mainClientDetail!.data.leadLists[index]
//                                                 .callResultId ==
//                                             1
//                                         ? Container(
//                                             decoration: BoxDecoration(
//                                                 color: const Color(0xFFd5f5f4),
//                                                 borderRadius:
//                                                     BorderRadius.circular(5)),
//                                             child: Padding(
//                                               padding: const EdgeInsets.only(
//                                                   left: 5,
//                                                   right: 5,
//                                                   top: 5,
//                                                   bottom: 5),
//                                               child: Row(
//                                                 mainAxisAlignment:
//                                                     MainAxisAlignment.start,
//                                                 crossAxisAlignment:
//                                                     CrossAxisAlignment.center,
//                                                 children: [
//                                                   Image.asset(
//                                                       "assets/icons/calendar.png",
//                                                       width: 20),
//                                                   const SizedBox(
//                                                     width: 15,
//                                                   ),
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
//                                                             fontSize: 13,
//                                                             color:
//                                                                 Colors.black54,
//                                                             fontWeight:
//                                                                 FontWeight
//                                                                     .w500),
//                                                       ),
//                                                       const SizedBox(
//                                                         height: 3,
//                                                       ),
//                                                       Text(
//                                                         mainClientDetail!
//                                                             .data
//                                                             .leadLists[index]
//                                                             .createdDate
//                                                             .toString(),
//                                                         style: const TextStyle(
//                                                             fontSize: 13,
//                                                             color: Colors.black,
//                                                             fontWeight:
//                                                                 FontWeight
//                                                                     .w500),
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
//                                                     color:
//                                                         const Color(0xFFd5f5f4),
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                             5)),
//                                                 child: Padding(
//                                                   padding:
//                                                       const EdgeInsets.only(
//                                                           left: 5,
//                                                           right: 5,
//                                                           top: 5,
//                                                           bottom: 5),
//                                                   child: Row(
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment.start,
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .center,
//                                                     children: [
//                                                       Image.asset(
//                                                           "assets/icons/calendar.png",
//                                                           width: 20),
//                                                       const SizedBox(
//                                                         width: 5,
//                                                       ),
//                                                       Column(
//                                                         children: [
//                                                           const Text(
//                                                             'Called Date',
//                                                             style: TextStyle(
//                                                                 fontSize: 13,
//                                                                 color: Colors
//                                                                     .black54,
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .w500),
//                                                           ),
//                                                           const SizedBox(
//                                                             height: 3,
//                                                           ),
//                                                           Text(
//                                                             mainClientDetail!
//                                                                         .data
//                                                                         .leadLists[
//                                                                             index]
//                                                                         .isCalled ==
//                                                                     false
//                                                                 ? '--'
//                                                                 : mainClientDetail!
//                                                                     .data
//                                                                     .leadLists[
//                                                                         index]
//                                                                     .calledDate
//                                                                     .toString(),
//                                                             style: const TextStyle(
//                                                                 fontSize: 13,
//                                                                 color: Colors
//                                                                     .black,
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .w500),
//                                                           ),
//                                                         ],
//                                                       ),
//                                                     ],
//                                                   ),
//                                                 ),
//                                               ),
//                                               Container(
//                                                 decoration: BoxDecoration(
//                                                     color:
//                                                         const Color(0xFFd5f5f4),
//                                                     borderRadius:
//                                                         BorderRadius.circular(
//                                                             5)),
//                                                 child: Padding(
//                                                   padding:
//                                                       const EdgeInsets.only(
//                                                           left: 5,
//                                                           right: 5,
//                                                           top: 5,
//                                                           bottom: 5),
//                                                   child: Row(
//                                                     mainAxisAlignment:
//                                                         MainAxisAlignment.start,
//                                                     crossAxisAlignment:
//                                                         CrossAxisAlignment
//                                                             .center,
//                                                     children: [
//                                                       Image.asset(
//                                                           "assets/icons/calendar.png",
//                                                           width: 20),
//                                                       const SizedBox(
//                                                         width: 5,
//                                                       ),
//                                                       Column(
//                                                         children: [
//                                                           const Text(
//                                                             'Followup Date',
//                                                             style: TextStyle(
//                                                                 fontSize: 13,
//                                                                 color: Colors
//                                                                     .black54,
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .w500),
//                                                           ),
//                                                           const SizedBox(
//                                                             height: 3,
//                                                           ),
//                                                           Text(
//                                                             mainClientDetail!
//                                                                 .data
//                                                                 .leadLists[
//                                                                     index]
//                                                                 .scheduledDate
//                                                                 .toString(),
//                                                             style: const TextStyle(
//                                                                 fontSize: 13,
//                                                                 color: Colors
//                                                                     .black,
//                                                                 fontWeight:
//                                                                     FontWeight
//                                                                         .w500),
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
//                               constraints: const BoxConstraints(
//                                 maxHeight: 60,
//                               ),
//                               child: Container(
//                                 constraints: const BoxConstraints(
//                                   minHeight: 20,
//                                   minWidth: 20,
//                                   maxHeight: 50,
//                                   maxWidth: 50,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   border:
//                                       Border.all(color: Colors.white, width: 0),
//                                   boxShadow: const [
//                                     BoxShadow(
//                                         color: Colors.grey,
//                                         blurRadius: 5,
//                                         offset: Offset(1, 1)),
//                                   ],
//                                   color: Colors.white,
//                                   shape: BoxShape.circle,
//                                   image: DecorationImage(
//                                       fit: BoxFit.cover,
//                                       image: NetworkImage(mainClientDetail!
//                                           .data.leadLists[index].profilePic
//                                           .toString())),
//                                   // image: AssetImage(
//                                   //     'assets/images/img.jpeg')),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(
//                               height: 10,
//                             ),
//                             InkWell(
//                               onTap: () async {
//                                 if (mainClientDetail!.data.contactNo ==
//                                     "false") {
//                                   showDialog(
//                                       context: context,
//                                       builder: (BuildContext ctx) {
//                                         return AlertDialog(
//                                           title: const Text('Alert !!!'),
//                                           // content: Text(response!
//                                           //     .data.warningMessage
//                                           //     .toString()),
//                                           actions: [
//                                             TextButton(
//                                                 onPressed: () {
//                                                   Navigator.of(context).pop();
//                                                 },
//                                                 child: const Text('Close')),
//                                             TextButton(
//                                                 onPressed: () {
//                                                   // Navigator.push(
//                                                   //   context,
//                                                   //   MaterialPageRoute(
//                                                   //       builder: (context) =>
//                                                   //           LeadDetails(
//                                                   //             widget.token,
//                                                   //             widget.editLead,
//                                                   //             widget.deleteLead,
//                                                   //             widget.cloudCall,
//                                                   //             response!
//                                                   //                 .data
//                                                   //                 .leadData[
//                                                   //                     index]
//                                                   //                 .callMasterId,
//                                                   //             pageName: "",
//                                                   //           )),
//                                                   // );
//                                                 },
//                                                 child: const Text('followup')),
//                                           ],
//                                         );
//                                       });
//                                 } else {
//                                   if (cloudCall == true) {
//                                     chooseCallDialog(context, index);
//                                   } else {
//                                     Common.dialPad(mainClientDetail!
//                                         .data.leadLists[index].contactNumber1);
//                                   }
//                                 }
//                               },
//                               child: Container(
//                                 width: 65,
//                                 height: 30,
//                                 decoration: BoxDecoration(
//                                   color: Colors.green,
//                                   border:
//                                       Border.all(color: Colors.grey.shade300),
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
//                                       SizedBox(
//                                         width: 5,
//                                       ),
//                                       Text('Call',
//                                           style: TextStyle(
//                                               fontFamily: "MontserratMedium",
//                                               fontSize: 14,
//                                               color: Colors.white,
//                                               fontWeight: FontWeight.bold)),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                     const SizedBox(
//                       height: 8,
//                     ),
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
//         context: context,
//         builder: (BuildContext context) {
//           return AlertDialog(
//             scrollable: true,
//             title: const Text('Choose Call Type'),
//             content: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 InkWell(
//                   onTap: () async {
//                     Common.showProgressDialog(context, "Loading..");
//                     CloudCallModel object1 = await HttpService.addCloudCall(
//                         widget.token,
//                         mainClientDetail!.data.leadLists[index].callMasterId,
//                         mainClientDetail!.data.leadLists[index].contactNumber1);
//                     if (object1.data == true) {
//                       if (context.mounted) {
//                         Common.toastMessaage(object1.message, Colors.green);
//                         Navigator.pop(context);
//                         Navigator.pop(context);
//                       }
//                     } else {
//                       Common.toastMessaage(object1.message, Colors.red);
//                       if (context.mounted) {
//                         Navigator.pop(context);
//                       }
//                     }
//                   },
//                   child: SizedBox(
//                     height: 50,
//                     child: Row(
//                       children: [
//                         Container(
//                           height: 30,
//                           width: 30,
//                           decoration: BoxDecoration(
//                               color: Colors.grey.shade300,
//                               borderRadius: BorderRadius.circular(5)),
//                           child: const Icon(
//                             Icons.cloud_circle_rounded,
//                             color: Colors.black,
//                           ),
//                         ),
//                         const SizedBox(
//                           width: 20,
//                         ),
//                         const Text(
//                           'Cloud Call',
//                           style: TextStyle(fontSize: 18),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 const SizedBox(
//                   height: 10,
//                 ),
//                 InkWell(
//                   onTap: () async {
//                     Navigator.pop(context);
//                     Common.dialPad(
//                         mainClientDetail!.data.leadLists[index].contactNumber1);
//                   },
//                   child: SizedBox(
//                       height: 50,
//                       child: Row(
//                         children: [
//                           Container(
//                             height: 30,
//                             width: 30,
//                             decoration: BoxDecoration(
//                                 color: Colors.grey.shade300,
//                                 borderRadius: BorderRadius.circular(5)),
//                             child: const Icon(
//                               Icons.call,
//                               color: Colors.black,
//                             ),
//                           ),
//                           const SizedBox(
//                             width: 20,
//                           ),
//                           const Text(
//                             'Phone Call',
//                             style: TextStyle(fontSize: 18),
//                           ),
//                         ],
//                       )),
//                 ),
//               ],
//             ),
//           );
//         });
//   }
// }
///above old code 

// ignore_for_file: must_be_immutable

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:login2/models/lead_management/cloudCallModel.dart';
import 'package:login2/models/renewal/hide_model.dart';
import 'package:login2/models/renewal/post_reminder.dart';
import 'package:login2/models/renewal/renewal_template_model.dart';
import 'package:login2/screens/accounts/clients/receiptByInvoice.dart';
import 'package:login2/screens/accounts/clients/viewInvoice.dart';
import 'package:login2/screens/accounts/clients/viewReceipt.dart';
import 'package:login2/screens/accounts/renewal_mannagement/custom_renewal.dart';
import 'package:login2/screens/accounts/renewal_mannagement/edit_custom_renewal.dart';
import 'package:login2/screens/accounts/renewal_mannagement/renewal_dashboard.dart';
import 'package:login2/screens/accounts/renewal_mannagement/renewal_followup.dart';
import 'package:login2/screens/accounts/renewal_mannagement/view_history.dart';
import 'package:login2/screens/leadManagement/leadDetails.dart';
import 'package:lottie/lottie.dart';
import 'package:login2/core/theme/app_colors.dart';
import '../../../core/common.dart';
import '../../../models/clients/deleteInvoiceModel.dart';
import '../../../models/clients/deleteMainClientModel.dart';
import '../../../models/clients/mainClientDetailsModel.dart';
import '../../../models/clients/receiptDeleteModel.dart';
import '../../../service/service.dart';
import '../../leadManagement/webview.dart';
import '../renewal_mannagement/edit_quick_renewal.dart';
import '../renewal_mannagement/renew_custom_renewal.dart';
import '../renewal_mannagement/renew_quick_renewal.dart';
import 'addInvoice.dart';
import 'addReceipt.dart';
import 'editClient.dart';
import 'editInvoice.dart';
import 'editRecipt.dart';

class ClientDetails extends StatefulWidget {
  String token;
  String clientId;

  ClientDetails(this.token, this.clientId, {super.key});

  @override
  State<ClientDetails> createState() => _ClientDetailsState();
}

class _ClientDetailsState extends State<ClientDetails> {
  int selectedIndex = 0;
  MainClientDetailsModel? mainClientDetail;
  bool result = true;
  RenewalTemplateModel? template;
  TextEditingController recieverName = TextEditingController();
  TextEditingController contactNumber = TextEditingController();
  final formKey = GlobalKey<FormState>();
  HideModel? hideResponse;
  PostReminderModel? postReminderRes;
  String cloudCall = "";
  final List<Color> _colors = [
    Colors.teal,
    Colors.blueAccent,
    Colors.amberAccent,
    Colors.redAccent,
    Colors.purple,
    Colors.pinkAccent,
    Colors.blueGrey,
    Colors.teal,
    Colors.blueAccent,
    Colors.amberAccent,
    Colors.redAccent,
    Colors.purple,
    Colors.pinkAccent,
    Colors.blueGrey,
    Colors.teal,
    Colors.blueAccent,
    Colors.amberAccent,
    Colors.redAccent,
    Colors.purple,
    Colors.pinkAccent,
    Colors.blueGrey,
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
  String updateLeadPermission = "false";
  String deleteLeadPermission = "false";
  String cloudCallPermission = "false";

  @override
  void initState() {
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
    mainClientDetail = await HttpService.mainClientDetails(
      widget.token,
      widget.clientId,
    );
    if (mainClientDetail != null) {
      setState(() {});
    }
    cloudCall = await Common.getSharedPref("cloudCallPermission");
    cloudCallPermission = await Common.getSharedPref("cloudCallPermission");
    updateLeadPermission = await Common.getSharedPref("updateLeadPermission");
    deleteLeadPermission = await Common.getSharedPref("deleteLeadPermission");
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

  Widget _quickActionIcon({
    required IconData icon,
    required Color color,
    required Color bgColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(9),
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(9),
        ),
        child: Icon(icon, color: color, size: 17),
      ),
    );
  }

  Widget _clientInfoRow({required IconData icon, required String text}) {
    return Row(
      children: [
        Icon(icon, size: 15, color: AppColors.secondaryColor),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: AppColors.onSurface,
            ),
          ),
        ),
      ],
    );
  }

  Widget _tabPill({required int index, required String label}) {
    final bool isSelected = selectedIndex == index;
    return InkWell(
      borderRadius: BorderRadius.circular(9),
      onTap: () async {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryContainer : Colors.white,
          borderRadius: BorderRadius.circular(9),
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : AppColors.outlineVariant,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
            color: isSelected
                ? AppColors.primaryDark
                : AppColors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }

  Widget _emptyStateCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.outlineVariant),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 140,
              height: 140,
              child: Image.asset("assets/icons/nodatafound.png"),
            ),
            const SizedBox(height: 8),
            const Text(
              'No Data Found',
              style: TextStyle(
                fontSize: 15.5,
                fontWeight: FontWeight.w700,
                color: AppColors.onSurface,
              ),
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
                            'Customer Details',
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
            body: mainClientDetail != null
                ? Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      SingleChildScrollView(
                        padding: const EdgeInsets.only(bottom: 78),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 1. CLIENT SUMMARY CARD
                            Padding(
                              padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(14),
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
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          width: 44,
                                          height: 44,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: AppColors.primaryContainer,
                                            border: Border.all(
                                              color: AppColors.outline,
                                              width: 1,
                                            ),
                                          ),
                                          child: ClipOval(
                                            child: Image.asset(
                                              'assets/main/avatar.png',
                                              fit: BoxFit.cover,
                                              errorBuilder: (_, __, ___) =>
                                                  const Icon(
                                                Icons.person,
                                                color: AppColors.primaryColor,
                                                size: 22,
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                mainClientDetail!.data.name
                                                    .toString(),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: const TextStyle(
                                                  fontSize: 15.5,
                                                  fontWeight: FontWeight.w700,
                                                  color: AppColors.onSurface,
                                                ),
                                              ),
                                              const SizedBox(height: 3),
                                              Row(
                                                children: [
                                                  const Icon(
                                                    Icons.phone_outlined,
                                                    size: 13.5,
                                                    color: AppColors
                                                        .onSurfaceVariant,
                                                  ),
                                                  const SizedBox(width: 4),
                                                  Text(
                                                    mainClientDetail!
                                                        .data.contactNo
                                                        .toString(),
                                                    style: const TextStyle(
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: AppColors
                                                          .onSurfaceVariant,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(width: 6),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            _quickActionIcon(
                                              icon: Icons.edit_outlined,
                                              color: AppColors.primaryColor,
                                              bgColor: AppColors.primaryContainer,
                                              onTap: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        EditClients(
                                                      widget.token,
                                                      widget.clientId,
                                                    ),
                                                  ),
                                                ).then((_) {
                                                  getData();
                                                });
                                              },
                                            ),
                                            const SizedBox(width: 6),
                                            _quickActionIcon(
                                              icon: Icons.delete_outline,
                                              color: AppColors.error,
                                              bgColor: AppColors.error
                                                  .withValues(alpha: 0.08),
                                              onTap: () {
                                                showDialog(
                                                  context: context,
                                                  builder:
                                                      (BuildContext context) {
                                                    return AlertDialog(
                                                      shape:
                                                          RoundedRectangleBorder(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(16),
                                                      ),
                                                      scrollable: true,
                                                      title: const Text(
                                                        'Please Confirm',
                                                        style: TextStyle(
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                      ),
                                                      content: const Text(
                                                        'Are you sure to Delete?',
                                                      ),
                                                      actions: [
                                                        TextButton(
                                                          onPressed: () {
                                                            Navigator.of(
                                                              context,
                                                            ).pop();
                                                          },
                                                          child: const Text(
                                                            'No',
                                                            style: TextStyle(
                                                              color: AppColors
                                                                  .onSurfaceVariant,
                                                            ),
                                                          ),
                                                        ),
                                                        ElevatedButton(
                                                          style: ElevatedButton
                                                              .styleFrom(
                                                            backgroundColor:
                                                                AppColors.error,
                                                            foregroundColor:
                                                                Colors.white,
                                                            shape:
                                                                RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                8,
                                                              ),
                                                            ),
                                                          ),
                                                          onPressed: () async {
                                                            Common
                                                                .showProgressDialog(
                                                              context,
                                                              "Loading..",
                                                            );
                                                            DeleteMainClientModel
                                                                deleteClients =
                                                                await HttpService
                                                                    .deleteMainClients(
                                                              widget.token,
                                                              widget.clientId,
                                                            );
                                                            if (deleteClients
                                                                    .data ==
                                                                true) {
                                                              Common
                                                                  .toastMessaage(
                                                                deleteClients
                                                                    .message,
                                                                Colors.green,
                                                              );
                                                              if (context
                                                                  .mounted) {
                                                                Navigator.pop(
                                                                  context,
                                                                );
                                                                Navigator.pop(
                                                                  context,
                                                                );
                                                                Navigator.pop(
                                                                  context,
                                                                );
                                                              }
                                                            } else {
                                                              Common
                                                                  .toastMessaage(
                                                                deleteClients
                                                                    .message,
                                                                Colors.red,
                                                              );
                                                              if (context
                                                                  .mounted) {
                                                                Navigator.of(
                                                                  context,
                                                                ).pop();
                                                              }
                                                            }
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
                                            ),
                                            const SizedBox(width: 6),
                                            _quickActionIcon(
                                              icon: Icons.currency_rupee,
                                              color: AppColors.success,
                                              bgColor: AppColors.success
                                                  .withValues(alpha: 0.10),
                                              onTap: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        AddInvoice(
                                                      widget.token,
                                                      widget.clientId,
                                                    ),
                                                  ),
                                                ).then((_) {
                                                  getData();
                                                });
                                              },
                                            ),
                                            const SizedBox(width: 6),
                                            _quickActionIcon(
                                              icon: Icons.restart_alt,
                                              color: AppColors.primaryDark,
                                              bgColor: AppColors.screenBg,
                                              onTap: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) =>
                                                        CustomRenewal(
                                                      custId: widget.clientId,
                                                      custName: mainClientDetail!
                                                          .data.name
                                                          .toString(),
                                                    ),
                                                  ),
                                                ).then((_) {
                                                  getData();
                                                });
                                              },
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 10),
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(10),
                                      decoration: BoxDecoration(
                                        color: AppColors.screenBg,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Column(
                                        children: [
                                          _clientInfoRow(
                                            icon: Icons.email_outlined,
                                            text: mainClientDetail!
                                                .data.emailId
                                                .toString(),
                                          ),
                                          const SizedBox(height: 6),
                                          _clientInfoRow(
                                            icon: Icons.location_on_outlined,
                                            text: mainClientDetail!
                                                .data.address
                                                .toString(),
                                          ),
                                          const SizedBox(height: 6),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: _clientInfoRow(
                                                  icon: Icons.receipt_long_outlined,
                                                  text:
                                                      'GST: ${mainClientDetail!.data.gstNum}',
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Expanded(
                                                child: _clientInfoRow(
                                                  icon: Icons.pin_drop_outlined,
                                                  text:
                                                      'Pincode: ${mainClientDetail!.data.pincode}',
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            // 2. SECTION TABS
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  children: [
                                    if (mainClientDetail!
                                        .data.invoice.isNotEmpty) ...[
                                      _tabPill(
                                        index: 0,
                                        label: 'Lead Report',
                                      ),
                                      const SizedBox(width: 8),
                                      _tabPill(index: 1, label: 'Invoice'),
                                      const SizedBox(width: 8),
                                    ],
                                    if (mainClientDetail!
                                        .data.receipts.isNotEmpty) ...[
                                      _tabPill(index: 2, label: 'Receipts'),
                                      const SizedBox(width: 8),
                                    ],
                                    if (mainClientDetail!
                                        .data.renewalLists.isNotEmpty)
                                      _tabPill(index: 3, label: 'Renewals'),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 10),

                            // 3. TAB CONTENT
                            selectedIndex == 0
                                ? (mainClientDetail!.data.leadLists.isNotEmpty
                                    ? ListView.builder(
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        shrinkWrap: true,
                                        itemCount: mainClientDetail!
                                            .data.leadLists.length,
                                        itemBuilder: (context, index) {
                                          return leadListWidget(context, index);
                                        },
                                      )
                                    : _emptyStateCard())
                                : selectedIndex == 1
                                    ? (mainClientDetail!.data.invoice.isNotEmpty
                                        ? ListView.builder(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 12,
                                            ),
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemCount: mainClientDetail!
                                                .data.invoice.length,
                                            itemBuilder: (context, index) {
                                              final inv = mainClientDetail!
                                                  .data.invoice[index];
                                              final bool isPaid =
                                                  inv.status.toString() ==
                                                      'Paid';
                                              return Padding(
                                                padding: const EdgeInsets.only(
                                                  bottom: 8,
                                                ),
                                                child: InkWell(
                                                  borderRadius:
                                                      BorderRadius.circular(14),
                                                  onTap: () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            ReceiptByInvoice(
                                                          widget.token,
                                                          inv.invid.toString(),
                                                        ),
                                                      ),
                                                    ).then((_) {
                                                      getData();
                                                    });
                                                  },
                                                  child: Container(
                                                    padding:
                                                        const EdgeInsets.all(
                                                      12,
                                                    ),
                                                    decoration: BoxDecoration(
                                                      color: Colors.white,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                        14,
                                                      ),
                                                      border: Border.all(
                                                        color: AppColors
                                                            .outlineVariant
                                                            .withValues(
                                                                alpha: 0.8),
                                                      ),
                                                    ),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Expanded(
                                                              child: Text(
                                                                "Invoice No : ${inv.invoiceNumber}",
                                                                maxLines: 1,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                style:
                                                                    const TextStyle(
                                                                  fontSize: 15,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w700,
                                                                  color: AppColors
                                                                      .onSurface,
                                                                ),
                                                              ),
                                                            ),
                                                            const SizedBox(
                                                              width: 8,
                                                            ),
                                                            Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .symmetric(
                                                                horizontal: 9,
                                                                vertical: 3,
                                                              ),
                                                              decoration:
                                                                  BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                  20,
                                                                ),
                                                                color: isPaid
                                                                    ? AppColors
                                                                        .success
                                                                        .withValues(
                                                                            alpha: 0.12)
                                                                    : AppColors
                                                                        .error
                                                                        .withValues(
                                                                            alpha: 0.12),
                                                              ),
                                                              child: Text(
                                                                inv.status
                                                                    .toString(),
                                                                style:
                                                                    TextStyle(
                                                                  color: isPaid
                                                                      ? AppColors
                                                                          .success
                                                                      : AppColors
                                                                          .error,
                                                                  fontSize: 12,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w700,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                        const SizedBox(
                                                          height: 6,
                                                        ),
                                                        Text(
                                                          inv.products.length !=
                                                                  1
                                                              ? "Products : ${inv.products[0].productName} + ${inv.products.length - 1} more..."
                                                              : "Products : ${inv.products[0].productName}",
                                                          maxLines: 1,
                                                          overflow:
                                                              TextOverflow
                                                                  .ellipsis,
                                                          style:
                                                              const TextStyle(
                                                            fontSize: 12.5,
                                                            color: AppColors
                                                                .onSurfaceVariant,
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          height: 8,
                                                        ),
                                                        Container(
                                                          width:
                                                              double.infinity,
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(8),
                                                          decoration:
                                                              BoxDecoration(
                                                            color: AppColors
                                                                .screenBg,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                              8,
                                                            ),
                                                          ),
                                                          child: Column(
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                "Total Amount : ₹ ${inv.totalAmount}   •   Paid : ₹ ${inv.paidAmount}",
                                                                maxLines: 1,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                style:
                                                                    const TextStyle(
                                                                  fontSize:
                                                                      12.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                  color: AppColors
                                                                      .onSurface,
                                                                ),
                                                              ),
                                                              const SizedBox(
                                                                height: 3,
                                                              ),
                                                              Text(
                                                                "Balance : ₹ ${inv.balanceAmount}   •   Mode : ${inv.paymentMethod}",
                                                                maxLines: 1,
                                                                overflow:
                                                                    TextOverflow
                                                                        .ellipsis,
                                                                style:
                                                                    TextStyle(
                                                                  color: double.parse(
                                                                              inv.balanceAmount) >
                                                                          0
                                                                      ? AppColors
                                                                          .error
                                                                      : AppColors
                                                                          .onSurfaceVariant,
                                                                  fontSize:
                                                                      12.5,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w600,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          height: 8,
                                                        ),
                                                        Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceBetween,
                                                          children: [
                                                            Row(
                                                              children: [
                                                                const Icon(
                                                                  Icons
                                                                      .calendar_month,
                                                                  color: AppColors
                                                                      .primaryColor,
                                                                  size: 14,
                                                                ),
                                                                const SizedBox(
                                                                  width: 5,
                                                                ),
                                                                Text(
                                                                  inv.invoiceDate
                                                                      .toString(),
                                                                  style:
                                                                      const TextStyle(
                                                                    fontSize:
                                                                        12,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    color: AppColors
                                                                        .onSurface,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            Row(
                                                              children: [
                                                                InkWell(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                    8,
                                                                  ),
                                                                  onTap: () {
                                                                    Navigator
                                                                        .push(
                                                                      context,
                                                                      MaterialPageRoute(
                                                                        builder:
                                                                            (context) =>
                                                                                ViewInvoice(
                                                                          widget
                                                                              .token,
                                                                          inv.invid
                                                                              .toString(),
                                                                          widget
                                                                              .clientId,
                                                                          inv.invoiceNumber
                                                                              .toString(),
                                                                        ),
                                                                      ),
                                                                    ).then((_) {
                                                                      getData();
                                                                    });
                                                                  },
                                                                  child: Container(
                                                                    padding:
                                                                        const EdgeInsets
                                                                            .all(
                                                                      7,
                                                                    ),
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      borderRadius:
                                                                          BorderRadius
                                                                              .circular(
                                                                        8,
                                                                      ),
                                                                      color: AppColors
                                                                          .screenBg,
                                                                    ),
                                                                    child: Image
                                                                        .asset(
                                                                      'assets/icons/pdf.png',
                                                                      height:
                                                                          18,
                                                                      width:
                                                                          18,
                                                                    ),
                                                                  ),
                                                                ),
                                                                if (inv.isPaid ==
                                                                    false) ...[
                                                                  const SizedBox(
                                                                    width: 6,
                                                                  ),
                                                                  _quickActionIcon(
                                                                    icon: Icons
                                                                        .currency_rupee,
                                                                    color: AppColors
                                                                        .primaryDark,
                                                                    bgColor: AppColors
                                                                        .primaryContainer,
                                                                    onTap: () {
                                                                      Navigator
                                                                          .push(
                                                                        context,
                                                                        MaterialPageRoute(
                                                                          builder: (context) =>
                                                                              ReceiptAdd(
                                                                            widget.token,
                                                                            widget.clientId,
                                                                            inv.invid.toString(),
                                                                          ),
                                                                        ),
                                                                      ).then(
                                                                          (_) {
                                                                        getData();
                                                                      });
                                                                    },
                                                                  ),
                                                                ],
                                                                const SizedBox(
                                                                  width: 6,
                                                                ),
                                                                _quickActionIcon(
                                                                  icon: Icons
                                                                      .mode_edit_outlined,
                                                                  color: AppColors
                                                                      .primaryColor,
                                                                  bgColor: AppColors
                                                                      .screenBg,
                                                                  onTap: () {
                                                                    Navigator
                                                                        .push(
                                                                      context,
                                                                      MaterialPageRoute(
                                                                        builder:
                                                                            (context) =>
                                                                                EditInvoice(
                                                                          widget
                                                                              .token,
                                                                          inv.invid
                                                                              .toString(),
                                                                          widget
                                                                              .clientId,
                                                                        ),
                                                                      ),
                                                                    ).then((_) {
                                                                      getData();
                                                                    });
                                                                  },
                                                                ),
                                                                const SizedBox(
                                                                  width: 6,
                                                                ),
                                                                _quickActionIcon(
                                                                  icon: Icons
                                                                      .delete_outline,
                                                                  color: AppColors
                                                                      .error,
                                                                  bgColor: AppColors
                                                                      .error
                                                                      .withValues(
                                                                          alpha: 0.08),
                                                                  onTap: () {
                                                                    showDialog(
                                                                      context:
                                                                          context,
                                                                      builder:
                                                                          (BuildContext
                                                                              context) {
                                                                        return AlertDialog(
                                                                          shape: RoundedRectangleBorder(
                                                                            borderRadius: BorderRadius.circular(16),
                                                                          ),
                                                                          scrollable: true,
                                                                          title: const Text('Please Confirm'),
                                                                          content: const Text('Are you sure to Delete?'),
                                                                          actions: [
                                                                            TextButton(
                                                                              onPressed: () {
                                                                                Navigator.of(context).pop();
                                                                              },
                                                                              child: const Text('No'),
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
                                                                                Common.showProgressDialog(context, "Loading..");
                                                                                DeleteInvoiceModel deleteInvoice = await HttpService.deleteInvoice(widget.token, inv.invid);
                                                                                if (deleteInvoice.data == true) {
                                                                                  Common.toastMessaage(deleteInvoice.message, Colors.green);
                                                                                  if (context.mounted) {
                                                                                    Navigator.pop(context);
                                                                                    Navigator.pop(context);
                                                                                  }
                                                                                } else {
                                                                                  Common.toastMessaage(deleteInvoice.message, Colors.red);
                                                                                  if (context.mounted) {
                                                                                    Navigator.of(context).pop();
                                                                                  }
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
                                                          ],
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          )
                                        : _emptyStateCard())
                                    : selectedIndex == 2
                                        ? (mainClientDetail!
                                                .data.receipts.isNotEmpty
                                            ? ListView.builder(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 12,
                                                ),
                                                physics:
                                                    const NeverScrollableScrollPhysics(),
                                                shrinkWrap: true,
                                                itemCount: mainClientDetail!
                                                    .data.receipts.length,
                                                itemBuilder: (context, index) {
                                                  final rec = mainClientDetail!
                                                      .data.receipts[index];
                                                  return Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                      bottom: 8,
                                                    ),
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                        12,
                                                      ),
                                                      decoration: BoxDecoration(
                                                        color: Colors.white,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                          14,
                                                        ),
                                                        border: Border.all(
                                                          color: AppColors
                                                              .outlineVariant
                                                              .withValues(
                                                                  alpha: 0.8),
                                                        ),
                                                      ),
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Expanded(
                                                                child: Text(
                                                                  "Receipt No : ${rec.receiptNumber.toString()}",
                                                                  maxLines: 1,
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
                                                              ),
                                                              const SizedBox(
                                                                width: 8,
                                                              ),
                                                              Container(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .symmetric(
                                                                  horizontal:
                                                                      9,
                                                                  vertical: 3,
                                                                ),
                                                                decoration:
                                                                    BoxDecoration(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                    20,
                                                                  ),
                                                                  color: AppColors
                                                                      .success
                                                                      .withValues(
                                                                          alpha: 0.12),
                                                                ),
                                                                child: Text(
                                                                  "₹ ${rec.paidAmount.toString()}",
                                                                  style:
                                                                      const TextStyle(
                                                                    color: AppColors
                                                                        .success,
                                                                    fontSize:
                                                                        12,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w700,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          const SizedBox(
                                                            height: 5,
                                                          ),
                                                          Text(
                                                            "Invoice No : ${rec.invoiceNumber.toString()}",
                                                            maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                            style:
                                                                const TextStyle(
                                                              fontSize: 12.5,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color: AppColors
                                                                  .onSurfaceVariant,
                                                            ),
                                                          ),
                                                          const SizedBox(
                                                            height: 4,
                                                          ),
                                                          Row(
                                                            children: [
                                                              const Icon(
                                                                Icons
                                                                    .person_outline,
                                                                color: AppColors
                                                                    .secondaryColor,
                                                                size: 14,
                                                              ),
                                                              const SizedBox(
                                                                width: 5,
                                                              ),
                                                              Expanded(
                                                                child: Text(
                                                                  "Collected by : ${rec.collectedBy.toString()}",
                                                                  maxLines: 1,
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                  style:
                                                                      const TextStyle(
                                                                    fontSize:
                                                                        12.5,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600,
                                                                    color: AppColors
                                                                        .onSurface,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          const SizedBox(
                                                            height: 8,
                                                          ),
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Row(
                                                                children: [
                                                                  const Icon(
                                                                    Icons
                                                                        .calendar_month,
                                                                    color: AppColors
                                                                        .primaryColor,
                                                                    size: 14,
                                                                  ),
                                                                  const SizedBox(
                                                                    width: 5,
                                                                  ),
                                                                  Text(
                                                                    rec.receiptDate
                                                                        .toString(),
                                                                    style:
                                                                        const TextStyle(
                                                                      fontSize:
                                                                          12,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                      color: AppColors
                                                                          .onSurface,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                              Row(
                                                                children: [
                                                                  _quickActionIcon(
                                                                    icon: Icons
                                                                        .local_print_shop_outlined,
                                                                    color: AppColors
                                                                        .primaryDark,
                                                                    bgColor: AppColors
                                                                        .primaryContainer,
                                                                    onTap: () {
                                                                      Navigator
                                                                          .push(
                                                                        context,
                                                                        MaterialPageRoute(
                                                                          builder: (context) =>
                                                                              ViewReceipt(
                                                                            widget.token,
                                                                            rec.receiptId.toString(),
                                                                            widget.clientId,
                                                                            rec.receiptNumber.toString(),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    },
                                                                  ),
                                                                  const SizedBox(
                                                                    width: 6,
                                                                  ),
                                                                  _quickActionIcon(
                                                                    icon: Icons
                                                                        .mode_edit_outlined,
                                                                    color: AppColors
                                                                        .primaryColor,
                                                                    bgColor: AppColors
                                                                        .screenBg,
                                                                    onTap: () {
                                                                      Navigator
                                                                          .push(
                                                                        context,
                                                                        MaterialPageRoute(
                                                                          builder: (context) =>
                                                                              EditReceipt(
                                                                            widget.token,
                                                                            rec.receiptId.toString(),
                                                                          ),
                                                                        ),
                                                                      );
                                                                    },
                                                                  ),
                                                                  const SizedBox(
                                                                    width: 6,
                                                                  ),
                                                                  _quickActionIcon(
                                                                    icon: Icons
                                                                        .delete_outline,
                                                                    color: AppColors
                                                                        .error,
                                                                    bgColor: AppColors
                                                                        .error
                                                                        .withValues(
                                                                            alpha: 0.08),
                                                                    onTap: () {
                                                                      showDialog(
                                                                        context: context,
                                                                        builder: (BuildContext context) {
                                                                          return AlertDialog(
                                                                            shape: RoundedRectangleBorder(
                                                                              borderRadius: BorderRadius.circular(16),
                                                                            ),
                                                                            scrollable: true,
                                                                            title: const Text('Please Confirm'),
                                                                            content: const Text('Are you sure to Delete?'),
                                                                            actions: [
                                                                              TextButton(
                                                                                onPressed: () {
                                                                                  Navigator.of(context).pop();
                                                                                },
                                                                                child: const Text('No'),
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
                                                                                  Common.showProgressDialog(context, "Loading..");
                                                                                  ReceiptDeleteModel deleteReceipt = await HttpService.deleteReceipt(widget.token, rec.receiptId.toString());
                                                                                  if (deleteReceipt.data == true) {
                                                                                    Common.toastMessaage(deleteReceipt.message, Colors.green);
                                                                                    if (context.mounted) {
                                                                                      Navigator.pop(context);
                                                                                      Navigator.pop(context);
                                                                                    }
                                                                                  } else {
                                                                                    Common.toastMessaage(deleteReceipt.message, Colors.red);
                                                                                    if (context.mounted) {
                                                                                      Navigator.of(context).pop();
                                                                                    }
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
                                                                  if (rec
                                                                          .uploadedFile !=
                                                                      '') ...[
                                                                    const SizedBox(
                                                                      width: 6,
                                                                    ),
                                                                    _quickActionIcon(
                                                                      icon: Icons
                                                                          .screenshot,
                                                                      color: AppColors
                                                                          .success,
                                                                      bgColor: AppColors
                                                                          .success
                                                                          .withValues(
                                                                              alpha: 0.10),
                                                                      onTap:
                                                                          () {
                                                                        Navigator.push(
                                                                          context,
                                                                          MaterialPageRoute(
                                                                            builder: (context) => WebViewPage(
                                                                              'image',
                                                                              rec.uploadedFile.toString(),
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                    ),
                                                                  ],
                                                                ],
                                                              ),
                                                            ],
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                },
                                              )
                                            : _emptyStateCard())
                                        : selectedIndex == 3
                                            ? (mainClientDetail!
                                                    .data.renewalLists.isNotEmpty
                                                ? ListView.builder(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                    ),
                                                    physics:
                                                        const NeverScrollableScrollPhysics(),
                                                    shrinkWrap: true,
                                                    itemCount: mainClientDetail!
                                                        .data
                                                        .renewalLists
                                                        .length,
                                                    itemBuilder:
                                                        (context, index) {
                                                      final ren =
                                                          mainClientDetail!
                                                              .data
                                                              .renewalLists[
                                                                  index];
                                                      final bool isRenewed =
                                                          ren.isRenewed == true;
                                                      return Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                          bottom: 8,
                                                        ),
                                                        child: GestureDetector(
                                                          onTap: () {
                                                            if (ren.isRenewed ==
                                                                false) {
                                                              setState(() {
                                                                Navigator
                                                                    .push(
                                                                  context,
                                                                  MaterialPageRoute(
                                                                    builder:
                                                                        (context) =>
                                                                            RenewalFollowup(
                                                                      ren.id,
                                                                      DateTime
                                                                          .now(),
                                                                    ),
                                                                  ),
                                                                ).then((_) {
                                                                  getData();
                                                                });
                                                              });
                                                            }
                                                          },
                                                          child: Container(
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(
                                                              12,
                                                            ),
                                                            decoration:
                                                                BoxDecoration(
                                                              color:
                                                                  Colors.white,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                14,
                                                              ),
                                                              border: Border
                                                                  .all(
                                                                color: AppColors
                                                                    .outlineVariant
                                                                    .withValues(
                                                                        alpha: 0.8),
                                                              ),
                                                            ),
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Row(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Expanded(
                                                                      child:
                                                                          Column(
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.start,
                                                                        children: [
                                                                          Text(
                                                                            ren.products.toString(),
                                                                            maxLines: 1,
                                                                            overflow: TextOverflow.ellipsis,
                                                                            style: const TextStyle(
                                                                              fontSize: 15,
                                                                              fontWeight: FontWeight.w700,
                                                                              color: AppColors.onSurface,
                                                                            ),
                                                                          ),
                                                                          const SizedBox(height: 4),
                                                                          Text(
                                                                            ren.contactNo.toString(),
                                                                            maxLines: 1,
                                                                            overflow: TextOverflow.ellipsis,
                                                                            style: const TextStyle(
                                                                              fontSize: 12.5,
                                                                              color: AppColors.onSurfaceVariant,
                                                                            ),
                                                                          ),
                                                                          const SizedBox(height: 4),
                                                                          Text(
                                                                            "${ren.startDate} To ${ren.endDate}",
                                                                            maxLines: 1,
                                                                            overflow: TextOverflow.ellipsis,
                                                                            style: const TextStyle(
                                                                              fontSize: 12,
                                                                              fontWeight: FontWeight.w600,
                                                                              color: AppColors.onSurface,
                                                                            ),
                                                                          ),
                                                                          const SizedBox(height: 4),
                                                                          Text(
                                                                            "₹ ${ren.cost}/-",
                                                                            style: const TextStyle(
                                                                              fontSize: 15,
                                                                              fontWeight: FontWeight.w700,
                                                                              color: AppColors.primaryColor,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ),
                                                                    const SizedBox(
                                                                      width: 8,
                                                                    ),
                                                                    Column(
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .end,
                                                                      children: [
                                                                        Container(
                                                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                                                          decoration: BoxDecoration(
                                                                            color: isRenewed ? AppColors.success.withValues(alpha: 0.12) : AppColors.error.withValues(alpha: 0.12),
                                                                            borderRadius: BorderRadius.circular(20),
                                                                          ),
                                                                          child: Text(
                                                                            isRenewed ? "Renewed" : "Not Renewed",
                                                                            style: TextStyle(
                                                                              fontSize: 11.5,
                                                                              fontWeight: FontWeight.w700,
                                                                              color: isRenewed ? AppColors.success : AppColors.error,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                        const SizedBox(height: 6),
                                                                        Container(
                                                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                                                          decoration: BoxDecoration(
                                                                            color: AppColors.primaryContainer,
                                                                            borderRadius: BorderRadius.circular(7),
                                                                          ),
                                                                          child: Text(
                                                                            ren.remainingDays.toString(),
                                                                            style: const TextStyle(
                                                                              fontSize: 11.5,
                                                                              fontWeight: FontWeight.w700,
                                                                              color: AppColors.primaryDark,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  ],
                                                                ),
                                                                const SizedBox(
                                                                  height: 10,
                                                                ),
                                                                Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .end,
                                                                  children: [
                                                                    if (ren.isRenewed ==
                                                                        false) ...[
                                                                      InkWell(
                                                                        borderRadius:
                                                                            BorderRadius.circular(8),
                                                                        onTap:
                                                                            () async {
                                                                          Common.showProgressDialog(context, "Loading..");
                                                                          getRenewalReminderMessage(ren.id, ren.contactNo);
                                                                          recieverName.text = ren.clientName;
                                                                          contactNumber.text = ren.contactNo;
                                                                        },
                                                                        child: Container(
                                                                          width: 32,
                                                                          height: 32,
                                                                          padding: const EdgeInsets.all(6),
                                                                          decoration: BoxDecoration(
                                                                            borderRadius: BorderRadius.circular(8),
                                                                            color: AppColors.screenBg,
                                                                          ),
                                                                          child: Image.asset("assets/icons/whatsapp_white.png", color: AppColors.success),
                                                                        ),
                                                                      ),
                                                                      const SizedBox(width: 6),
                                                                      _quickActionIcon(
                                                                        icon: Icons.restart_alt,
                                                                        color: AppColors.success,
                                                                        bgColor: AppColors.success.withValues(alpha: 0.10),
                                                                        onTap: () {
                                                                          if (ren.isRenewed == "quick") {
                                                                            Navigator.push(
                                                                              context,
                                                                              MaterialPageRoute(
                                                                                builder: (context) => RenewQuickRenewal(id: ren.id),
                                                                              ),
                                                                            ).then((_) {
                                                                              getData();
                                                                            });
                                                                          } else {
                                                                            Navigator.push(
                                                                              context,
                                                                              MaterialPageRoute(
                                                                                builder: (context) => RenewCustomRenewal(
                                                                                  renId: ren.id,
                                                                                  renewalType: ren.renewalType,
                                                                                ),
                                                                              ),
                                                                            ).then((_) {
                                                                              getData();
                                                                            });
                                                                          }
                                                                        },
                                                                      ),
                                                                      const SizedBox(width: 6),
                                                                      _quickActionIcon(
                                                                        icon: Icons.edit_outlined,
                                                                        color: AppColors.primaryColor,
                                                                        bgColor: AppColors.primaryContainer,
                                                                        onTap: () {
                                                                          if (ren.renewalType == "quick") {
                                                                            Navigator.push(
                                                                              context,
                                                                              MaterialPageRoute(
                                                                                builder: (context) => EditQuickRenewalScreen(id: ren.id),
                                                                              ),
                                                                            ).then((r) {
                                                                              getData();
                                                                            });
                                                                          } else {
                                                                            Navigator.push(
                                                                              context,
                                                                              MaterialPageRoute(
                                                                                builder: (context) => EditCustomRenewal(
                                                                                  renId: ren.id,
                                                                                  renewalType: ren.renewalType,
                                                                                ),
                                                                              ),
                                                                            ).then((_) {
                                                                              getData();
                                                                            });
                                                                          }
                                                                        },
                                                                      ),
                                                                      const SizedBox(width: 6),
                                                                    ],
                                                                    _quickActionIcon(
                                                                      icon: Icons.visibility_off_outlined,
                                                                      color: AppColors.onSurfaceVariant,
                                                                      bgColor: AppColors.screenBg,
                                                                      onTap: () {
                                                                        showDialog(
                                                                          context: context,
                                                                          builder: (BuildContext context) {
                                                                            return AlertDialog(
                                                                              shape: RoundedRectangleBorder(
                                                                                borderRadius: BorderRadius.circular(16),
                                                                              ),
                                                                              scrollable: true,
                                                                              title: const Text('Please Confirm'),
                                                                              content: const Text('Are you sure to Hide?'),
                                                                              actions: [
                                                                                TextButton(
                                                                                  onPressed: () {
                                                                                    Navigator.of(context).pop();
                                                                                  },
                                                                                  child: const Text('No'),
                                                                                ),
                                                                                ElevatedButton(
                                                                                  style: ElevatedButton.styleFrom(
                                                                                    backgroundColor: AppColors.primaryColor,
                                                                                    foregroundColor: Colors.white,
                                                                                    shape: RoundedRectangleBorder(
                                                                                      borderRadius: BorderRadius.circular(8),
                                                                                    ),
                                                                                  ),
                                                                                  onPressed: () async {
                                                                                    Navigator.push(
                                                                                      context,
                                                                                      MaterialPageRoute(
                                                                                        builder: (context) => const RenewalDashboard(),
                                                                                      ),
                                                                                    );
                                                                                    await hide(ren.id);
                                                                                    getData();
                                                                                  },
                                                                                  child: const Text('Yes'),
                                                                                ),
                                                                              ],
                                                                            );
                                                                          },
                                                                        );
                                                                      },
                                                                    ),
                                                                    const SizedBox(width: 6),
                                                                    _quickActionIcon(
                                                                      icon: Icons.history,
                                                                      color: AppColors.primaryDark,
                                                                      bgColor: AppColors.screenBg,
                                                                      onTap: () {
                                                                        Navigator.push(
                                                                          context,
                                                                          MaterialPageRoute(
                                                                            builder: (context) => ViewHistory(
                                                                              id: ren.id,
                                                                              title: ren.clientName,
                                                                            ),
                                                                          ),
                                                                        );
                                                                      },
                                                                    ),
                                                                  ],
                                                                ),
                                                              ],
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  )
                                                : _emptyStateCard())
                                            : const SizedBox(),
                          ],
                        ),
                      ),

                      // 4. BOTTOM SUMMARY BAR
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: const Border(
                            top: BorderSide(color: AppColors.outlineVariant),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryColor
                                  .withValues(alpha: 0.06),
                              blurRadius: 8,
                              offset: const Offset(0, -2),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (mainClientDetail!.data.invoice.isNotEmpty)
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Total Invoice Amount',
                                    style: TextStyle(
                                      color: AppColors.onSurface,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    '₹ ${mainClientDetail!.data.totalInvoiceAmount}',
                                    style: const TextStyle(
                                      color: AppColors.primaryColor,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            if (mainClientDetail!.data.receipts.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Total Paid Amount',
                                    style: TextStyle(
                                      color: AppColors.success,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    '₹ ${mainClientDetail!.data.totalReceiptAmount}',
                                    style: const TextStyle(
                                      color: AppColors.success,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ],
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

  getRenewalReminderMessage(String renewalId, String contactId) async {
    template = await HttpService.getRenewalReminderMessage(renewalId);
    if (template != null && template!.status == true) {
      setState(() {
        Navigator.pop(context);
        reminderBottomSheet(renewalId, contactId);
      });
    } else {
      Common.toastMessaage(template!.message, Colors.red);
      Navigator.pop(context);
      setState(() {});
    }
  }

  reminderBottomSheet(String id, String contactNo) {
    showModalBottomSheet(
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
        side: BorderSide(color: AppColors.outlineVariant),
      ),
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 18),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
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
                                Icons.notifications_active_outlined,
                                size: 18,
                                color: AppColors.primaryColor,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Expanded(
                              child: Text(
                                "Send Reminder",
                                style: TextStyle(
                                  color: AppColors.onSurface,
                                  fontSize: 16.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          readOnly: true,
                          controller: recieverName,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.onSurface,
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Please EnterName";
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            labelText: 'Name',
                            labelStyle: const TextStyle(
                              fontSize: 13,
                              color: AppColors.onSurfaceVariant,
                            ),
                            filled: true,
                            fillColor: AppColors.screenBg,
                            prefixIcon: const Icon(
                              Icons.person_outline,
                              size: 19,
                              color: AppColors.secondaryColor,
                            ),
                            border: OutlineInputBorder(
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
                        const SizedBox(height: 12),
                        TextFormField(
                          readOnly: true,
                          controller: contactNumber,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.onSurface,
                          ),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Please Enter Contact Number";
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            labelText: 'Contact No',
                            labelStyle: const TextStyle(
                              fontSize: 13,
                              color: AppColors.onSurfaceVariant,
                            ),
                            filled: true,
                            fillColor: AppColors.screenBg,
                            prefixIcon: const Icon(
                              Icons.phone_outlined,
                              size: 19,
                              color: AppColors.secondaryColor,
                            ),
                            border: OutlineInputBorder(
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
                        const Padding(
                          padding: EdgeInsets.only(
                            top: 12.0,
                            left: 2.0,
                            bottom: 6.0,
                          ),
                          child: Text(
                            "Reminder Message",
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.onSurface,
                            ),
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14.0),
                          decoration: BoxDecoration(
                            color: AppColors.screenBg,
                            border: Border.all(color: AppColors.outlineVariant),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            template!.data.message,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.onSurface,
                            ),
                          ),
                        ),
                        const SizedBox(height: 18.0),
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
                            onPressed: () async {
                              Navigator.pop(context);
                              await postReminder(id, contactNo);
                            },
                            child: const Text(
                              "Send Reminder",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 14.5,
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
          },
        );
      },
    );
  }

  postReminder(String renewalId, String contactNumber) async {
    postReminderRes = await HttpService.postReminder(
      renewalId,
      contactNumber,
      template!.data.templateType,
      template!.data.templateName,
      template!.data.templateId,
      template!.data.customerId,
      template!.data.message,
    );
    if (postReminderRes != null && postReminderRes!.status == true) {
      Common.toastMessaage(postReminderRes!.message, Colors.green);
    } else {
      Common.toastMessaage(postReminderRes!.message, Colors.red);
    }
  }

  hide(id) async {
    hideResponse = await HttpService.hideRenewal(id);
    if (hideResponse != null && hideResponse!.status == true) {
      Common.toastMessaage(hideResponse!.message, Colors.green);
    } else {
      Common.toastMessaage(hideResponse!.message, Colors.red);
    }
  }

  Widget leadListWidget(BuildContext context, int index) {
    final lead = mainClientDetail!.data.leadLists[index];
    final bool selected = lead.isSelected == true;
    final bool showCount =
        lead.categoryCount.toString() != "1" &&
        lead.categoryCount.toString() != "";

    final int? statusIdx = int.tryParse(lead.callResultId.toString());
    final Color resultColor =
        (statusIdx != null && statusIdx >= 0 && statusIdx < _colors.length)
            ? _colors[statusIdx]
            : AppColors.warning;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => LeadDetails(
                widget.token,
                updateLeadPermission == "true" ? true : false,
                deleteLeadPermission == "true" ? true : false,
                cloudCallPermission == "true" ? true : false,
                lead.callMasterId,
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
                        lead.profilePic.toString(),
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
                                color: _priorityColor(lead.priority),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                lead.clientName.toString(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: lead.isCustomer
                                      ? AppColors.success
                                      : AppColors.onSurface,
                                  decoration: lead.priority.toString() == "4"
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
                                lead.contactNumber1.toString(),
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
                        if (mainClientDetail!.data.contactNo == "false") {
                          showDialog(
                            context: context,
                            builder: (BuildContext ctx) {
                              return AlertDialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                                title: const Text('Alert !!!'),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    child: const Text('Close'),
                                  ),
                                  TextButton(
                                    onPressed: () {},
                                    child: const Text('followup'),
                                  ),
                                ],
                              );
                            },
                          );
                        } else {
                          if (cloudCall == true) {
                            chooseCallDialog(context, index);
                          } else {
                            Common.dialPad(lead.contactNumber1);
                          }
                        }
                      },
                      child: const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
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
                      padding: const EdgeInsets.symmetric(
                        horizontal: 7,
                        vertical: 2.5,
                      ),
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
                              lead.leadCategory.toString(),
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
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                              ),
                              alignment: Alignment.center,
                              decoration: const BoxDecoration(
                                color: AppColors.primaryColor,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(8),
                                ),
                              ),
                              child: Text(
                                lead.categoryCount.toString(),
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
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: resultColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      lead.callResult.toString(),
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
                      lead.staffName.toString(),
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
              if (lead.callResultId.toString() == '1')
                _compactDateChip('Created Time', lead.createdDate.toString())
              else
                Row(
                  children: [
                    Expanded(
                      child: _compactDateChip(
                        'Called Date',
                        lead.isCalled == false
                            ? '--'
                            : lead.calledDate.toString(),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: _compactDateChip(
                        'Followup Date',
                        lead.scheduledDate.toString(),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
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
                    mainClientDetail!.data.leadLists[index].callMasterId,
                    mainClientDetail!.data.leadLists[index].contactNumber1,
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
                  Common.dialPad(
                    mainClientDetail!.data.leadLists[index].contactNumber1,
                  );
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