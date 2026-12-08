// // ignore_for_file: must_be_immutable

// import 'dart:developer';
// import 'dart:io';

// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:date_time_picker/date_time_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:login2/models/clients/editReceiptDetailsModel.dart';
// import 'package:lottie/lottie.dart';
// import 'package:login2/core/theme/app_colors.dart';
// import '../../../core/common.dart';
// import '../../../models/clients/editReceiptModel.dart';
// import '../../../models/clients/receiptFileDeleteModel.dart';
// import '../../../service/service.dart';

// class EditReceipt extends StatefulWidget {
//   String token;
//   String receiptId;
//   EditReceipt(this.token, this.receiptId, {super.key});

//   @override
//   State<EditReceipt> createState() => _EditReceiptState();
// }

// class _EditReceiptState extends State<EditReceipt> {
//   var fromdate = DateTime.now();
//   EditReceiptModelDetailsModel? receiptDetails;
//   bool result = true;
//   String? paymentMethod;
//   TextEditingController payAmount = TextEditingController();
//   List<Staff> items = [];
//   List<Staff> filteredItems = [];
//   String collectedBy = "";
//   String collectedByName = "Account Head";
//   TextEditingController search = TextEditingController();
//   String? templateImage;
//   List<TargetGroup> targets = [];
//   List<TargetGroup> filteredTargets = [];
//   List targetGroups = [];
//   List targetGroupNames = [];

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

//     receiptDetails =
//         await HttpService.editReceiptDetails(widget.token, widget.receiptId);
//     if (receiptDetails != null) {
//       targets = receiptDetails!.data.targetGroups;
//       filteredTargets.addAll(targets);
//       filteredItems.addAll(receiptDetails!.data.staff);
//       items.addAll(receiptDetails!.data.staff);
//       setState(() {
//         if (receiptDetails!.data.collectedBy != '0') {
//           collectedByName = receiptDetails!.data.collectedStaff.toString();
//           collectedBy = receiptDetails!.data.collectedBy.toString();
//         }
//         if (receiptDetails!.data.paymentMethod != '0') {
//           paymentMethod = receiptDetails!.data.paymentMethod;
//         }
//         payAmount.text = receiptDetails!.data.paidAmount.toString();
//         fromdate = DateTime.parse(receiptDetails!.data.receiptDate.toString());
//       });
//       log(collectedByName);
//       for (int i = 0; i < receiptDetails!.data.selectedGroups.length; i++) {
//         targetGroups.add(receiptDetails!.data.selectedGroups[i].groupId);
//         targetGroupNames.add(receiptDetails!.data.selectedGroups[i].groupName);
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return result == true
//         ? Scaffold(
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
//                       left: 10.0, top: 10.0, bottom: 10.0),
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
//                             'Receipt',
//                             style: TextStyle(color: Colors.white, fontSize: 18),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//             body: receiptDetails != null
//                 ? SingleChildScrollView(
//                     child: Column(
//                       children: [
//                         const SizedBox(
//                           height: 20,
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Container(
//                               constraints: const BoxConstraints(
//                                 maxHeight: 60,
//                               ),
//                               child: Container(
//                                 constraints: const BoxConstraints(
//                                   minHeight: 20,
//                                   minWidth: 20,
//                                   maxHeight: 60,
//                                   maxWidth: 60,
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
//                                   image: const DecorationImage(
//                                       fit: BoxFit.cover,
//                                       image:
//                                           AssetImage('assets/main/avatar.png')),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(
//                               width: 20,
//                             ),
//                             Column(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   receiptDetails!.data.clientName.toString(),
//                                   style: const TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w500),
//                                 ),
//                                 Text(
//                                   'Receipt No: ${receiptDetails!.data.displayRecNumber}',
//                                   style: const TextStyle(
//                                       fontSize: 15,
//                                       fontWeight: FontWeight.w400),
//                                 ),
//                                 Text(
//                                   'Invoice No: ${receiptDetails!.data.displayInvNumber}',
//                                   style: const TextStyle(
//                                       fontSize: 15,
//                                       fontWeight: FontWeight.w400),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                         const SizedBox(
//                           height: 10,
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.only(left: 10, right: 10),
//                           child: Column(
//                             mainAxisAlignment: MainAxisAlignment.start,
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Text('Pay Date',
//                                   style: TextStyle(
//                                     fontSize: 15,
//                                     fontWeight: FontWeight.w500,
//                                   )),
//                               const SizedBox(
//                                 height: 5,
//                               ),
//                               SizedBox(
//                                 width: MediaQuery.of(context).size.width * 1,
//                                 child: Center(
//                                   child: DateTimePicker(
//                                     decoration: InputDecoration(
//                                         contentPadding: const EdgeInsets.all(3),
//                                         filled: true,
//                                         //<-- SEE HERE
//                                         fillColor: Colors.white,
//                                         prefixIcon: const Icon(
//                                           Icons.arrow_right,
//                                           color: Colors.grey,
//                                         ),
//                                         counterText: "",
//                                         hintText: 'From Date',
//                                         isDense: true,
//                                         border: OutlineInputBorder(
//                                             borderSide: BorderSide(
//                                                 color: Colors.purple.shade100),
//                                             borderRadius:
//                                                 BorderRadius.circular(5))),
//                                     initialValue: fromdate.toString(),
//                                     type: DateTimePickerType.date,

//                                     //controller: fromDate,
//                                     firstDate: DateTime(1995),
//                                     lastDate: DateTime.now()
//                                         .add(const Duration(days: 365)),
//                                     // This will add one year from current date
//                                     validator: (value) {
//                                       return null;
//                                     },
//                                     onChanged: (value) {
//                                       if (value.isNotEmpty) {
//                                         setState(() {
//                                           fromdate = DateTime.parse(value);
//                                         });
//                                       }
//                                     },
//                                     // We can also use onSaved
//                                     onSaved: (value) {
//                                       if (value!.isNotEmpty) {
//                                         fromdate = DateTime.parse(value);
//                                       }
//                                     },
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(
//                           height: 10,
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.only(left: 10, right: 10),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Column(
//                                 mainAxisAlignment: MainAxisAlignment.start,
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   const Text('Account Head',
//                                       style: TextStyle(
//                                         fontSize: 15,
//                                         fontWeight: FontWeight.w500,
//                                       )),
//                                   const SizedBox(
//                                     height: 5,
//                                   ),
//                                   SizedBox(
//                                     width: MediaQuery.of(context).size.width *
//                                         0.45,
//                                     child: GestureDetector(
//                                       onTap: () {
//                                         collectedStaffDialog(context);
//                                       },
//                                       child: Container(
//                                         width:
//                                             MediaQuery.of(context).size.width *
//                                                 0.45,
//                                         decoration: BoxDecoration(
//                                           color: Colors.white,
//                                           border:
//                                               Border.all(color: Colors.black),
//                                           borderRadius:
//                                               BorderRadius.circular(4),
//                                         ),
//                                         child: Center(
//                                             child: Padding(
//                                           padding: const EdgeInsets.symmetric(
//                                               horizontal: 16.0, vertical: 12.0),
//                                           child: SizedBox(
//                                               width: MediaQuery.of(context)
//                                                       .size
//                                                       .width *
//                                                   0.45,
//                                               child: Text(
//                                                 collectedByName,
//                                                 overflow: TextOverflow.ellipsis,
//                                               )),
//                                         )),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                               Column(
//                                 mainAxisAlignment: MainAxisAlignment.start,
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   const Text('Payment Method',
//                                       style: TextStyle(
//                                         fontSize: 15,
//                                         fontWeight: FontWeight.w500,
//                                       )),
//                                   const SizedBox(
//                                     height: 5,
//                                   ),
//                                   SizedBox(
//                                     width: MediaQuery.of(context).size.width *
//                                         0.45,
//                                     child: FormField<String>(
//                                       builder: (FormFieldState<String> state) {
//                                         return Container(
//                                           width: MediaQuery.of(context)
//                                                   .size
//                                                   .width *
//                                               0.43,
//                                           decoration: BoxDecoration(
//                                               border: Border.all(
//                                                   color: Colors.grey.shade900,
//                                                   width: 0),
//                                               color: Colors.white,
//                                               borderRadius:
//                                                   const BorderRadius.all(
//                                                       Radius.circular(5))),
//                                           child: DropdownButtonHideUnderline(
//                                             child: DropdownButton<String>(
//                                               isExpanded: true,
//                                               hint: const Padding(
//                                                 padding:
//                                                     EdgeInsets.only(left: 20),
//                                                 child: Text('Payment Method'),
//                                               ),
//                                               value: paymentMethod,
//                                               items: receiptDetails!
//                                                   .data.paymentMethods
//                                                   .map((data) {
//                                                 return DropdownMenuItem(
//                                                   value: data.id.toString(),
//                                                   child: Padding(
//                                                     padding:
//                                                         const EdgeInsets.only(
//                                                             left: 20),
//                                                     child: Text(
//                                                         data.name.toString()),
//                                                   ),
//                                                 );
//                                               }).toList(),
//                                               onChanged: (newValue1) {
//                                                 setState(() {
//                                                   paymentMethod = newValue1;
//                                                 });
//                                               },
//                                             ),
//                                           ),
//                                         );
//                                       },
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(
//                           height: 10,
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 10.0),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.end,
//                             crossAxisAlignment: CrossAxisAlignment.center,
//                             children: [
//                               const Text('Target Group :',
//                                   style: TextStyle(
//                                     fontSize: 15,
//                                     fontWeight: FontWeight.w500,
//                                   )),
//                               const SizedBox(
//                                 width: 15,
//                               ),
//                               SizedBox(
//                                 width: MediaQuery.of(context).size.width * 0.6,
//                                 child: GestureDetector(
//                                   onTap: () {
//                                     targetGroupDialog(context);
//                                   },
//                                   child: Container(
//                                     width:
//                                         MediaQuery.of(context).size.width * 1,
//                                     height: 50,
//                                     decoration: BoxDecoration(
//                                         border: Border.all(),
//                                         borderRadius: BorderRadius.circular(5),
//                                         color: Colors.white),
//                                     child: targetGroups.isEmpty
//                                         ? const Padding(
//                                             padding: EdgeInsets.only(
//                                                 left: 10, top: 15, bottom: 10),
//                                             child: Text('Target Group'))
//                                         : Padding(
//                                             padding: const EdgeInsets.only(
//                                                 right: 40),
//                                             child: SizedBox(
//                                               height: 35,
//                                               child: ListView.builder(
//                                                 scrollDirection:
//                                                     Axis.horizontal,
//                                                 itemCount:
//                                                     targetGroupNames.length,
//                                                 itemBuilder: (context, i) {
//                                                   return Padding(
//                                                     padding:
//                                                         const EdgeInsets.only(
//                                                             left: 5, right: 5),
//                                                     child: InkWell(
//                                                       onTap: () {
//                                                         setState(() {});
//                                                       },
//                                                       child: Row(
//                                                         children: [
//                                                           Container(
//                                                             height: 35,
//                                                             decoration: BoxDecoration(
//                                                                 border: Border.all(
//                                                                     color: Colors
//                                                                         .grey,
//                                                                     width: 0),
//                                                                 color: Colors
//                                                                     .white,
//                                                                 borderRadius: const BorderRadius
//                                                                     .only(
//                                                                     topLeft: Radius
//                                                                         .circular(
//                                                                             6),
//                                                                     bottomLeft:
//                                                                         Radius.circular(
//                                                                             6))),
//                                                             child: Center(
//                                                               child: Row(
//                                                                 mainAxisAlignment:
//                                                                     MainAxisAlignment
//                                                                         .center,
//                                                                 children: [
//                                                                   Padding(
//                                                                     padding:
//                                                                         const EdgeInsets
//                                                                             .all(
//                                                                             10),
//                                                                     child: Text(
//                                                                       targetGroupNames[
//                                                                           i],
//                                                                       style:
//                                                                           const TextStyle(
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
//                                                                   context:
//                                                                       context,
//                                                                   builder:
//                                                                       (BuildContext
//                                                                           context) {
//                                                                     return AlertDialog(
//                                                                       title: const Text(
//                                                                           'Please Confirm'),
//                                                                       content:
//                                                                           const Text(
//                                                                               'Are you sure to Remove this Number?'),
//                                                                       actions: [
//                                                                         TextButton(
//                                                                             onPressed:
//                                                                                 () {
//                                                                               Navigator.of(context).pop();
//                                                                             },
//                                                                             child:
//                                                                                 const Text('No')),
//                                                                         TextButton(
//                                                                             onPressed:
//                                                                                 () async {
//                                                                               setState(() {
//                                                                                 targetGroupNames.remove(targetGroupNames[i]);
//                                                                                 targetGroups.remove(targetGroups[i]);
//                                                                               });
//                                                                               Navigator.of(context).pop();
//                                                                             },
//                                                                             child:
//                                                                                 const Text('Yes')),
//                                                                       ],
//                                                                     );
//                                                                   });
//                                                             },
//                                                             child: Container(
//                                                               height: 35,
//                                                               width: 30,
//                                                               decoration: BoxDecoration(
//                                                                   border: Border.all(
//                                                                       color: Colors
//                                                                           .grey,
//                                                                       width: 0),
//                                                                   color: Colors
//                                                                       .grey
//                                                                       .shade100,
//                                                                   borderRadius: const BorderRadius
//                                                                       .only(
//                                                                       topRight:
//                                                                           Radius.circular(
//                                                                               6),
//                                                                       bottomRight:
//                                                                           Radius.circular(
//                                                                               6))),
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
//                                           ),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(
//                           height: 10,
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.all(1),
//                           child: Table(
//                             columnWidths: {
//                               0: FixedColumnWidth(
//                                   MediaQuery.of(context).size.width *
//                                       0.6), // Using 10%
//                               1: FixedColumnWidth(
//                                   MediaQuery.of(context).size.width *
//                                       0.4), // Using 30%
//                             },
//                             children: [
//                               TableRow(
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(1),
//                                   color: const Color(0xFFece9fd),
//                                 ),
//                                 children: const [
//                                   Padding(
//                                     padding: EdgeInsets.all(8.0),
//                                     child: Text('Particulars',
//                                         style: TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.bold),
//                                         textAlign: TextAlign.center),
//                                   ),
//                                   Padding(
//                                     padding: EdgeInsets.all(8.0),
//                                     child: Text('Amount',
//                                         style: TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.bold),
//                                         textAlign: TextAlign.center),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.all(1.0),
//                           child: Table(
//                             columnWidths: {
//                               0: FixedColumnWidth(
//                                   MediaQuery.of(context).size.width *
//                                       0.6), // Using 10%
//                               1: FixedColumnWidth(
//                                   MediaQuery.of(context).size.width *
//                                       0.4), // Using 30%
//                             },
//                             children: [
//                               // Each TableRow represents a row in the Table
//                               TableRow(
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(1),
//                                   color: const Color(0xFFF3F3F3),
//                                 ),
//                                 children: [
//                                   Padding(
//                                     padding: const EdgeInsets.all(8.0),
//                                     child: Text(
//                                       receiptDetails!.data.particulars
//                                           .toString(),
//                                       maxLines: 2,
//                                       overflow: TextOverflow.ellipsis,
//                                       style: const TextStyle(fontSize: 12),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.all(8.0),
//                                     child: Text(
//                                       receiptDetails!.data.totalAmount
//                                           .toString(),
//                                       maxLines: 2,
//                                       overflow: TextOverflow.ellipsis,
//                                       style: const TextStyle(fontSize: 12),
//                                       textAlign: TextAlign.center,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.all(1),
//                           child: Table(
//                             columnWidths: {
//                               0: FixedColumnWidth(
//                                   MediaQuery.of(context).size.width *
//                                       0.6), // Using 10%
//                               1: FixedColumnWidth(
//                                   MediaQuery.of(context).size.width *
//                                       0.4), // Using 30%
//                             },
//                             children: [
//                               TableRow(
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(1),
//                                   color: const Color(0xFFece9fd),
//                                 ),
//                                 children: [
//                                   const Padding(
//                                     padding: EdgeInsets.all(8.0),
//                                     child: Text('Total Amount Due',
//                                         style: TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.bold),
//                                         textAlign: TextAlign.center),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.all(8.0),
//                                     child: Text(
//                                         receiptDetails!.data.amountDue
//                                             .toString(),
//                                         style: const TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.bold),
//                                         textAlign: TextAlign.center),
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.all(1),
//                           child: Table(
//                             columnWidths: {
//                               0: FixedColumnWidth(
//                                   MediaQuery.of(context).size.width *
//                                       0.6), // Using 10%
//                               1: FixedColumnWidth(
//                                   MediaQuery.of(context).size.width *
//                                       0.4), // Using 30%
//                             },
//                             children: [
//                               TableRow(
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(1),
//                                   color: const Color(0xFFece9fd),
//                                 ),
//                                 children: [
//                                   const Padding(
//                                     padding: EdgeInsets.only(
//                                         left: 8, right: 8, top: 15),
//                                     child: Text('Amount Received',
//                                         style: TextStyle(
//                                             fontSize: 12,
//                                             fontWeight: FontWeight.bold),
//                                         textAlign: TextAlign.center),
//                                   ),
//                                   Padding(
//                                     padding: const EdgeInsets.only(right: 10),
//                                     child: SizedBox(
//                                       width: MediaQuery.of(context).size.width *
//                                           0.45,
//                                       child: TextFormField(
//                                         controller: payAmount,
//                                         keyboardType: TextInputType.number,
//                                         decoration: const InputDecoration(
//                                             contentPadding: EdgeInsets.only(
//                                                 left: 10, top: 2, bottom: 2),
//                                             //labelText: 'Amount',
//                                             fillColor: Colors.white,
//                                             filled: true,
//                                             border: OutlineInputBorder(),
//                                             focusedBorder: OutlineInputBorder(
//                                               borderSide: BorderSide(
//                                                   color: Colors.grey),
//                                             ),
//                                             labelStyle:
//                                                 TextStyle(color: Colors.grey)),
//                                       ),
//                                     ),
//                                   )
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                         const SizedBox(
//                           height: 15,
//                         ),
//                         receiptDetails!.data.uploadedImg == ''
//                             ? Container(
//                                 child: paymentMethod == '2'
//                                     ? Container(
//                                         child: templateImage == null
//                                             ? Padding(
//                                                 padding: const EdgeInsets.only(
//                                                     right: 10),
//                                                 child: Align(
//                                                   alignment: Alignment.topRight,
//                                                   child: InkWell(
//                                                     onTap: _selectFile,
//                                                     child: Container(
//                                                         width:
//                                                             MediaQuery.of(
//                                                                         context)
//                                                                     .size
//                                                                     .width *
//                                                                 0.4,
//                                                         height: 35,
//                                                         decoration: BoxDecoration(
//                                                             color: Colors
//                                                                 .grey.shade300,
//                                                             borderRadius:
//                                                                 BorderRadius
//                                                                     .circular(
//                                                                         5)),
//                                                         child: const Padding(
//                                                           padding:
//                                                               EdgeInsets.only(
//                                                                   left: 10,
//                                                                   right: 10,
//                                                                   top: 5,
//                                                                   bottom: 5),
//                                                           child: Center(
//                                                               child: Text(
//                                                                   'Choose File')),
//                                                         )),
//                                                   ),
//                                                 ),
//                                               )
//                                             : Padding(
//                                                 padding: const EdgeInsets.only(
//                                                     right: 10),
//                                                 child: Stack(
//                                                   children: [
//                                                     Align(
//                                                       alignment:
//                                                           Alignment.topRight,
//                                                       child: InkWell(
//                                                         onTap: _selectFile,
//                                                         child: Container(
//                                                             width: MediaQuery.of(
//                                                                         context)
//                                                                     .size
//                                                                     .width *
//                                                                 0.6,
//                                                             height: 80,
//                                                             decoration: BoxDecoration(
//                                                                 color: Colors
//                                                                     .grey
//                                                                     .shade300,
//                                                                 borderRadius:
//                                                                     BorderRadius
//                                                                         .circular(
//                                                                             5)),
//                                                             child: Padding(
//                                                               padding:
//                                                                   const EdgeInsets
//                                                                       .only(
//                                                                 right: 10,
//                                                               ),
//                                                               child: Row(
//                                                                 children: [
//                                                                   Container(
//                                                                     height: 80,
//                                                                     width: 90,
//                                                                     decoration:
//                                                                         BoxDecoration(
//                                                                       image:
//                                                                           DecorationImage(
//                                                                         fit: BoxFit
//                                                                             .fitWidth,
//                                                                         image:
//                                                                             FileImage(
//                                                                           File(
//                                                                               templateImage!),
//                                                                         ),
//                                                                       ),
//                                                                     ),
//                                                                     // Add your image widget here
//                                                                   ),
//                                                                   const SizedBox(
//                                                                     width: 20,
//                                                                   ),
//                                                                   const Center(
//                                                                       child: Text(
//                                                                           'Change File')),
//                                                                 ],
//                                                               ),
//                                                             )),
//                                                       ),
//                                                     ),
//                                                     Positioned(
//                                                       right: 0.0,
//                                                       top: 0.0,
//                                                       child: InkWell(
//                                                         onTap: () {
//                                                           templateImage = null;
//                                                           setState(() {});
//                                                         },
//                                                         child: const Icon(
//                                                           Icons.remove_circle,
//                                                           color: Colors.red,
//                                                         ),
//                                                       ),
//                                                     )
//                                                   ],
//                                                 ),
//                                               ))
//                                     : const SizedBox(),
//                               )
//                             : Padding(
//                                 padding: const EdgeInsets.only(right: 10),
//                                 child: Stack(
//                                   children: [
//                                     Align(
//                                       alignment: Alignment.topRight,
//                                       child: Container(
//                                           width: MediaQuery.of(context)
//                                                   .size
//                                                   .width *
//                                               0.6,
//                                           height: 80,
//                                           decoration: BoxDecoration(
//                                               color: Colors.grey.shade300,
//                                               borderRadius:
//                                                   BorderRadius.circular(5)),
//                                           child: Padding(
//                                             padding: const EdgeInsets.only(
//                                               right: 10,
//                                             ),
//                                             child: Row(
//                                               children: [
//                                                 Container(
//                                                   height: 80,
//                                                   width: 90,
//                                                   decoration: BoxDecoration(
//                                                     image: DecorationImage(
//                                                       fit: BoxFit.fitWidth,
//                                                       image: NetworkImage(
//                                                         receiptDetails!
//                                                             .data.uploadedImg
//                                                             .toString(),
//                                                       ),
//                                                     ),
//                                                   ),
//                                                   // Add your image widget here
//                                                 ),
//                                                 const SizedBox(
//                                                   width: 20,
//                                                 ),
//                                                 const Center(
//                                                     child: Text('Remove')),
//                                               ],
//                                             ),
//                                           )),
//                                     ),
//                                     Positioned(
//                                       right: 0.0,
//                                       top: 0.0,
//                                       child: InkWell(
//                                         onTap: () {
//                                           showDialog(
//                                               context: context,
//                                               builder: (BuildContext context) {
//                                                 return AlertDialog(
//                                                   scrollable: true,
//                                                   title: const Text(
//                                                       'Please Confirm'),
//                                                   content: const Text(
//                                                       'Are you sure to Delete?'),
//                                                   actions: [
//                                                     TextButton(
//                                                         onPressed: () {
//                                                           Navigator.of(context)
//                                                               .pop();
//                                                         },
//                                                         child:
//                                                             const Text('No')),
//                                                     TextButton(
//                                                         onPressed: () async {
//                                                           ReceiptFileDeleteModel
//                                                               deleteReceiptFile =
//                                                               await HttpService
//                                                                   .deleteReceiptFile(
//                                                                       widget
//                                                                           .token,
//                                                                       receiptDetails!
//                                                                           .data
//                                                                           .receiptId);
//                                                           if (deleteReceiptFile
//                                                                   .data ==
//                                                               true) {
//                                                             Common.toastMessaage(
//                                                                 deleteReceiptFile
//                                                                     .message,
//                                                                 Colors.green);
//                                                             if (context
//                                                                 .mounted) {
//                                                               Navigator.push(
//                                                                 context,
//                                                                 MaterialPageRoute(
//                                                                     builder: (context) => EditReceipt(
//                                                                         widget
//                                                                             .token,
//                                                                         widget
//                                                                             .receiptId)),
//                                                               );
//                                                             }
//                                                           } else {
//                                                             Common.toastMessaage(
//                                                                 deleteReceiptFile
//                                                                     .message,
//                                                                 Colors.red);
//                                                             if (context
//                                                                 .mounted) {
//                                                               Navigator.of(
//                                                                       context)
//                                                                   .pop();
//                                                             }
//                                                           }
//                                                         },
//                                                         child:
//                                                             const Text('Yes')),
//                                                   ],
//                                                 );
//                                               });
//                                         },
//                                         child: const Icon(
//                                           Icons.remove_circle,
//                                           color: Colors.red,
//                                         ),
//                                       ),
//                                     )
//                                   ],
//                                 ),
//                               ),
//                         const SizedBox(
//                           height: 30,
//                         ),
//                         InkWell(
//                           onTap: () async {
//                             if (payAmount.text.isEmpty) {
//                               Common.toastMessaage(
//                                   'Type Valid pay amount', Colors.red);
//                             } else if (double.parse(payAmount.text) >
//                                 double.parse(receiptDetails!.data.checkAmount
//                                     .toString())) {
//                               Common.toastMessaage(
//                                   'Maximum Amount Received can be ${receiptDetails!.data.checkAmount}',
//                                   Colors.red);
//                             } else {
//                               if (context.mounted) {
//                                 Common.showProgressDialog(context, "Loading..");
//                               }
//                               EditReceiptModel object =
//                                   await HttpService.editReceipt(
//                                       widget.token,
//                                       widget.receiptId,
//                                       fromdate,
//                                       payAmount.text,
//                                       collectedBy,
//                                       paymentMethod,
//                                       templateImage,
//                                       targetGroups);

//                               if (object.data == true) {
//                                 Common.toastMessaage(
//                                     object.message, Colors.green);

//                                 if (context.mounted) {
//                                   Navigator.pop(context);
//                                   Navigator.pop(context);
//                                 }
//                               } else {
//                                 Common.toastMessaage(
//                                     object.message, Colors.red);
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
//                               child: Text('Submit',
//                                   style: TextStyle(
//                                       fontSize: 18,
//                                       color: Colors.white,
//                                       fontWeight: FontWeight.w500)),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(
//                           height: 30,
//                         ),
//                       ],
//                     ),
//                   )
//                 : Center(
//                     child: Lottie.asset('assets/main/loading.json',
//                         fit: BoxFit.fill),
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

//   Future<dynamic> collectedStaffDialog(BuildContext context) {
//     return showDialog(
//       context: context,
//       builder: (context) {
//         return StatefulBuilder(builder: (context, setState) {
//           return AlertDialog(
//             content: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: TextField(
//                     controller: search,
//                     autocorrect: false,
//                     keyboardType: TextInputType.visiblePassword,
//                     autofocus: true,
//                     onChanged: (value) {
//                       setState(() {
//                         filteredItems = items
//                             .where((item) => item.staffName
//                                 .toLowerCase()
//                                 .contains(value.toLowerCase()))
//                             .toList();
//                       });
//                     },
//                     decoration: const InputDecoration(
//                       contentPadding: EdgeInsets.all(8),
//                       hintText: 'Search',
//                       prefixIcon: Icon(Icons.search),
//                     ),
//                   ),
//                 ),
//                 SizedBox(
//                   height: MediaQuery.of(context).size.height * .3,
//                   width: MediaQuery.of(context).size.width * .8,
//                   child: ListView.builder(
//                     itemCount: filteredItems.length,
//                     physics: const ScrollPhysics(),
//                     shrinkWrap: true,
//                     itemBuilder: (context, index) {
//                       return ListTile(
//                           onTap: () {
//                             collectedByName = filteredItems[index].staffName;
//                             collectedBy = filteredItems[index].userId;
//                             filteredItems.addAll(items);
//                             setState(() {});
//                             if (context.mounted) {
//                               Navigator.pop(context);
//                             }
//                           },
//                           title: SizedBox(
//                               width: MediaQuery.of(context).size.width * 1,
//                               child: Text(
//                                 filteredItems[index].staffName,
//                                 overflow: TextOverflow.ellipsis,
//                               )));
//                     },
//                   ),
//                 )
//               ],
//             ),
//             actions: [
//               TextButton(
//                   onPressed: () {
//                     search.clear();
//                     filteredItems.addAll(items);
//                     if (context.mounted) {
//                       Navigator.pop(context);
//                     }
//                   },
//                   child: const Text("Close")),
//             ],
//           );
//         });
//       },
//     );
//   }

//   pickTemplateImage(context, source) async {
//     try {
//       Navigator.pop(context);
//       final pickedFile = await ImagePicker().pickImage(source: source);
//       //await _picker.getImage(source: ImageSource.camera, imageQuality: 100);
//       setState(() {
//         templateImage = pickedFile!.path;
//       });
//       // ignore: empty_catches
//     } catch (e) {}
//   }

//   _selectFile() {
//     showModalBottomSheet(
//       context: context,
//       builder: ((builder) {
//         return Container(
//           height: 100.0,
//           width: MediaQuery.of(context).size.width * 1,
//           margin: const EdgeInsets.symmetric(
//             horizontal: 20,
//             vertical: 20,
//           ),
//           child: Column(
//             children: <Widget>[
//               const Text(
//                 "Choose  photo",
//                 style: TextStyle(
//                   fontSize: 20.0,
//                 ),
//               ),
//               const SizedBox(
//                 height: 20,
//               ),
//               Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: <Widget>[
//                     InkWell(
//                       onTap: () async {
//                         await pickTemplateImage(context, ImageSource.camera);
//                       },
//                       child: const Column(
//                         children: [Icon(Icons.camera), Text('Camera')],
//                       ),
//                     ),
//                     const SizedBox(
//                       width: 30,
//                     ),
//                     InkWell(
//                       onTap: () async {
//                         await pickTemplateImage(context, ImageSource.gallery);
//                       },
//                       child: const Column(
//                         children: [
//                           Icon(Icons.image),
//                           Text('Gallery'),
//                         ],
//                       ),
//                     ),
//                   ])
//             ],
//           ),
//         );
//       }),
//     );
//   }

//   Future<dynamic> targetGroupDialog(BuildContext context) {
//     return showDialog(
//       context: context,
//       builder: (context) {
//         return StatefulBuilder(builder: (context, setState) {
//           return AlertDialog(
//             content: SingleChildScrollView(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: TextField(
//                       autocorrect: false,
//                       keyboardType: TextInputType.visiblePassword,
//                       autofocus: true,
//                       onChanged: (value) {
//                         setState(() {
//                           filteredTargets = targets
//                               .where((item) => item.groupName
//                                   .toLowerCase()
//                                   .contains(value.toLowerCase()))
//                               .toList();
//                         });
//                       },
//                       decoration: const InputDecoration(
//                         contentPadding: EdgeInsets.all(8),
//                         hintText: 'Search',
//                         prefixIcon: Icon(Icons.search),
//                       ),
//                     ),
//                   ),
//                   SizedBox(
//                     height: MediaQuery.of(context).size.height * .32,
//                     width: MediaQuery.of(context).size.width * .8,
//                     child: ListView.builder(
//                       // Remove NeverScrollableScrollPhysics to enable scrolling
//                       shrinkWrap: true,
//                       itemCount: filteredTargets.length,
//                       itemBuilder: (context, ind) {
//                         return CheckboxListTile(
//                           title: SizedBox(
//                             width: 200,
//                             child: Text(
//                               filteredTargets[ind].groupName.toString(),
//                               style: const TextStyle(
//                                   color: Colors.black,
//                                   fontWeight: FontWeight.w400,
//                                   fontSize: 14),
//                             ),
//                           ),
//                           value: targetGroups
//                                   .contains(filteredTargets[ind].id.toString())
//                               ? true
//                               : false,
//                           onChanged: (bool? value) {
//                             setState(() {
//                               if (value == true) {
//                                 targetGroups
//                                     .add(filteredTargets[ind].id.toString());
//                                 targetGroupNames.add(
//                                     filteredTargets[ind].groupName.toString());
//                               } else {
//                                 targetGroups
//                                     .remove(filteredTargets[ind].id.toString());
//                                 targetGroupNames.remove(
//                                     filteredTargets[ind].groupName.toString());
//                               }
//                             });
//                           },
//                           controlAffinity: ListTileControlAffinity.leading,
//                         );
//                       },
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             actions: [
//               TextButton(
//                 onPressed: () {
//                   filteredTargets.clear();
//                   filteredTargets.addAll(targets);
//                   if (context.mounted) {
//                     Navigator.pop(context);
//                   }
//                 },
//                 child: const Text("Done"),
//               ),
//             ],
//           );
//         });
//       },
//     );
//   }
// }

///above is old code
// ignore_for_file: must_be_immutable

import 'dart:developer';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:date_time_picker/date_time_picker.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:login2/models/clients/editReceiptDetailsModel.dart';
import 'package:lottie/lottie.dart';
import 'package:login2/core/theme/app_colors.dart';
import '../../../core/common.dart';
import '../../../models/clients/editReceiptModel.dart';
import '../../../models/clients/receiptFileDeleteModel.dart';
import '../../../service/service.dart';

class EditReceipt extends StatefulWidget {
  String token;
  String receiptId;
  EditReceipt(this.token, this.receiptId, {super.key});

  @override
  State<EditReceipt> createState() => _EditReceiptState();
}

class _EditReceiptState extends State<EditReceipt> {
  var fromdate = DateTime.now();
  EditReceiptModelDetailsModel? receiptDetails;
  bool result = true;
  String? paymentMethod;
  TextEditingController payAmount = TextEditingController();
  List<Staff> items = [];
  List<Staff> filteredItems = [];
  String collectedBy = "";
  String collectedByName = "Account Head";
  TextEditingController search = TextEditingController();
  String? templateImage;
  List<TargetGroup> targets = [];
  List<TargetGroup> filteredTargets = [];
  List targetGroups = [];
  List targetGroupNames = [];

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

    receiptDetails = await HttpService.editReceiptDetails(
      widget.token,
      widget.receiptId,
    );
    if (receiptDetails != null) {
      targets = receiptDetails!.data.targetGroups;
      filteredTargets.addAll(targets);
      filteredItems.addAll(receiptDetails!.data.staff);
      items.addAll(receiptDetails!.data.staff);
      setState(() {
        if (receiptDetails!.data.collectedBy != '0') {
          collectedByName = receiptDetails!.data.collectedStaff.toString();
          collectedBy = receiptDetails!.data.collectedBy.toString();
        }
        if (receiptDetails!.data.paymentMethod != '0') {
          paymentMethod = receiptDetails!.data.paymentMethod;
        }
        payAmount.text = receiptDetails!.data.paidAmount.toString();
        fromdate = DateTime.parse(receiptDetails!.data.receiptDate.toString());
      });
      log(collectedByName);
      for (int i = 0; i < receiptDetails!.data.selectedGroups.length; i++) {
        targetGroups.add(receiptDetails!.data.selectedGroups[i].groupId);
        targetGroupNames.add(receiptDetails!.data.selectedGroups[i].groupName);
      }
    }
  }

  Widget _sectionCard({required List<Widget> children}) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.85),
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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  InputDecoration _dialogSearchDecoration() {
    return InputDecoration(
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      hintText: 'Search...',
      hintStyle: const TextStyle(
        color: AppColors.onSurfaceVariant,
        fontSize: 13,
      ),
      filled: true,
      fillColor: AppColors.screenBg,
      prefixIcon: const Icon(
        Icons.search,
        size: 18,
        color: AppColors.secondaryColor,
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
                    right: 10.0,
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
                            'Receipt',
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
            body: receiptDetails != null
                ? SingleChildScrollView(
                    padding: const EdgeInsets.only(top: 8, bottom: 24),
                    child: Column(
                      children: [
                        // CLIENT & RECEIPT SUMMARY CARD
                        _sectionCard(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 58,
                                  height: 58,
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryContainer,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppColors.primaryColor.withValues(
                                        alpha: 0.3,
                                      ),
                                      width: 2,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: AppColors.primaryColor
                                            .withValues(alpha: 0.08),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                    image: const DecorationImage(
                                      fit: BoxFit.cover,
                                      image: AssetImage(
                                        'assets/main/avatar.png',
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        receiptDetails!.data.clientName
                                            .toString(),
                                        style: const TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primaryDark,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Receipt No: ${receiptDetails!.data.displayRecNumber}',
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.onSurface,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        'Invoice No: ${receiptDetails!.data.displayInvNumber}',
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w500,
                                          color: AppColors.onSurfaceVariant,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),

                        // PAYMENT DETAILS FORM CARD
                        _sectionCard(
                          children: [
                            const Text(
                              'Pay Date',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primaryDark,
                              ),
                            ),
                            const SizedBox(height: 6),
                            DateTimePicker(
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w600,
                                color: AppColors.onSurface,
                              ),
                              decoration: InputDecoration(
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 10,
                                ),
                                filled: true,
                                fillColor: AppColors.screenBg,
                                prefixIcon: const Icon(
                                  Icons.calendar_month_outlined,
                                  size: 18,
                                  color: AppColors.secondaryColor,
                                ),
                                counterText: "",
                                hintText: 'From Date',
                                isDense: true,
                                enabledBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                    color: AppColors.outlineVariant,
                                  ),
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderSide: const BorderSide(
                                    color: AppColors.primaryColor,
                                    width: 1.4,
                                  ),
                                  borderRadius: BorderRadius.circular(11),
                                ),
                              ),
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
                                    fromdate = DateTime.parse(value);
                                  });
                                }
                              },
                              // We can also use onSaved
                              onSaved: (value) {
                                if (value!.isNotEmpty) {
                                  fromdate = DateTime.parse(value);
                                }
                              },
                            ),
                            const SizedBox(height: 14),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Account Head',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primaryDark,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      GestureDetector(
                                        onTap: () {
                                          collectedStaffDialog(context);
                                        },
                                        child: Container(
                                          height: 42,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.screenBg,
                                            border: Border.all(
                                              color: AppColors.outlineVariant,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              11,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  collectedByName,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: const TextStyle(
                                                    fontSize: 13,
                                                    fontWeight: FontWeight.w600,
                                                    color: AppColors.onSurface,
                                                  ),
                                                ),
                                              ),
                                              const Icon(
                                                Icons.arrow_drop_down,
                                                color: AppColors.secondaryColor,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Payment Method',
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primaryDark,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      FormField<String>(
                                        builder: (FormFieldState<String> state) {
                                          return Container(
                                            height: 42,
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                            ),
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: AppColors.outlineVariant,
                                              ),
                                              color: AppColors.screenBg,
                                              borderRadius:
                                                  BorderRadius.circular(11),
                                            ),
                                            child: DropdownButtonHideUnderline(
                                              child: DropdownButton<String>(
                                                isExpanded: true,
                                                hint: const Text(
                                                  'Payment Method',
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                    fontSize: 12.5,
                                                    color: AppColors
                                                        .onSurfaceVariant,
                                                  ),
                                                ),
                                                value: paymentMethod,
                                                items: receiptDetails!
                                                    .data
                                                    .paymentMethods
                                                    .map((data) {
                                                      return DropdownMenuItem(
                                                        value: data.id
                                                            .toString(),
                                                        child: Text(
                                                          data.name.toString(),
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 13,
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
                                                onChanged: (newValue1) {
                                                  setState(() {
                                                    paymentMethod = newValue1;
                                                  });
                                                },
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const Text(
                                  'Target Group :',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primaryDark,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () {
                                      targetGroupDialog(context);
                                    },
                                    child: Container(
                                      height: 44,
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: AppColors.outlineVariant,
                                        ),
                                        borderRadius: BorderRadius.circular(11),
                                        color: AppColors.screenBg,
                                      ),
                                      child: targetGroups.isEmpty
                                          ? const Padding(
                                              padding: EdgeInsets.symmetric(
                                                horizontal: 12,
                                                vertical: 12,
                                              ),
                                              child: Text(
                                                'Target Group',
                                                style: TextStyle(
                                                  fontSize: 13,
                                                  color: AppColors
                                                      .onSurfaceVariant,
                                                ),
                                              ),
                                            )
                                          : Padding(
                                              padding: const EdgeInsets.only(
                                                right: 8,
                                              ),
                                              child: SizedBox(
                                                height: 34,
                                                child: ListView.builder(
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  itemCount:
                                                      targetGroupNames.length,
                                                  itemBuilder: (context, i) {
                                                    return Padding(
                                                      padding:
                                                          const EdgeInsets.only(
                                                            left: 6,
                                                            right: 2,
                                                            top: 5,
                                                            bottom: 5,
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
                                                                borderRadius:
                                                                    const BorderRadius.only(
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
                                                                    targetGroupNames[i],
                                                                    style: const TextStyle(
                                                                      fontSize:
                                                                          12,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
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
                                                                        context,
                                                                      ) {
                                                                        return AlertDialog(
                                                                          backgroundColor:
                                                                              Colors.white,
                                                                          shape: RoundedRectangleBorder(
                                                                            borderRadius: BorderRadius.circular(
                                                                              16,
                                                                            ),
                                                                          ),
                                                                          title: const Text(
                                                                            'Please Confirm',
                                                                            style: TextStyle(
                                                                              fontWeight: FontWeight.w700,
                                                                              color: AppColors.primaryDark,
                                                                            ),
                                                                          ),
                                                                          content: const Text(
                                                                            'Are you sure to Remove this Number?',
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
                                                                                  color: AppColors.onSurfaceVariant,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            TextButton(
                                                                              onPressed: () async {
                                                                                setState(
                                                                                  () {
                                                                                    targetGroupNames.remove(
                                                                                      targetGroupNames[i],
                                                                                    );
                                                                                    targetGroups.remove(
                                                                                      targetGroups[i],
                                                                                    );
                                                                                  },
                                                                                );
                                                                                Navigator.of(
                                                                                  context,
                                                                                ).pop();
                                                                              },
                                                                              child: const Text(
                                                                                'Yes',
                                                                                style: TextStyle(
                                                                                  color: AppColors.error,
                                                                                  fontWeight: FontWeight.w700,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                          ],
                                                                        );
                                                                      },
                                                                );
                                                              },
                                                              child: Container(
                                                                height: 32,
                                                                width: 28,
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
                                                                  color:
                                                                      AppColors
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
                                            ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),

                        // PARTICULARS, DUE, AMOUNT & ATTACHMENT CARD
                        _sectionCard(
                          children: [
                            Table(
                              columnWidths: {
                                0: FixedColumnWidth(
                                  MediaQuery.of(context).size.width * 0.52,
                                ), // Using 10%
                                1: FixedColumnWidth(
                                  MediaQuery.of(context).size.width * 0.36,
                                ), // Using 30%
                              },
                              children: [
                                TableRow(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: AppColors.primaryContainer,
                                  ),
                                  children: const [
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text(
                                        'Particulars',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primaryDark,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text(
                                        'Amount',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primaryDark,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Table(
                              columnWidths: {
                                0: FixedColumnWidth(
                                  MediaQuery.of(context).size.width * 0.52,
                                ), // Using 10%
                                1: FixedColumnWidth(
                                  MediaQuery.of(context).size.width * 0.36,
                                ), // Using 30%
                              },
                              children: [
                                // Each TableRow represents a row in the Table
                                TableRow(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: AppColors.screenBg,
                                  ),
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(9.0),
                                      child: Text(
                                        receiptDetails!.data.particulars
                                            .toString(),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.onSurface,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(9.0),
                                      child: Text(
                                        receiptDetails!.data.totalAmount
                                            .toString(),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.onSurface,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Table(
                              columnWidths: {
                                0: FixedColumnWidth(
                                  MediaQuery.of(context).size.width * 0.52,
                                ), // Using 10%
                                1: FixedColumnWidth(
                                  MediaQuery.of(context).size.width * 0.36,
                                ), // Using 30%
                              },
                              children: [
                                TableRow(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: AppColors.primaryContainer
                                        .withValues(alpha: 0.6),
                                  ),
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.all(9.0),
                                      child: Text(
                                        'Total Amount Due',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primaryDark,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.all(9.0),
                                      child: Text(
                                        receiptDetails!.data.amountDue
                                            .toString(),
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primaryDark,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Expanded(
                                  child: Text(
                                    'Amount Received',
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.primaryDark,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                SizedBox(
                                  width:
                                      MediaQuery.of(context).size.width * 0.42,
                                  child: TextFormField(
                                    controller: payAmount,
                                    keyboardType: TextInputType.number,
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w600,
                                      color: AppColors.onSurface,
                                    ),
                                    decoration: InputDecoration(
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 8,
                                          ),
                                      //labelText: 'Amount',
                                      fillColor: AppColors.screenBg,
                                      filled: true,
                                      enabledBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                          color: AppColors.outlineVariant,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderSide: const BorderSide(
                                          color: AppColors.primaryColor,
                                          width: 1.4,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      labelStyle: const TextStyle(
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            receiptDetails!.data.uploadedImg == ''
                                ? Container(
                                    child: paymentMethod == '2'
                                        ? Container(
                                            child: templateImage == null
                                                ? Align(
                                                    alignment:
                                                        Alignment.centerRight,
                                                    child: InkWell(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                      onTap: _selectFile,
                                                      child: Container(
                                                        width:
                                                            MediaQuery.of(
                                                              context,
                                                            ).size.width *
                                                            0.42,
                                                        height: 38,
                                                        decoration: BoxDecoration(
                                                          color: AppColors
                                                              .primaryContainer,
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),
                                                          border: Border.all(
                                                            color: AppColors
                                                                .outlineVariant,
                                                          ),
                                                        ),
                                                        child: const Center(
                                                          child: Text(
                                                            'Choose File',
                                                            style: TextStyle(
                                                              fontSize: 12.5,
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
                                                  )
                                                : Stack(
                                                    children: [
                                                      Align(
                                                        alignment: Alignment
                                                            .centerRight,
                                                        child: InkWell(
                                                          borderRadius:
                                                              BorderRadius.circular(
                                                                10,
                                                              ),
                                                          onTap: _selectFile,
                                                          child: Container(
                                                            width:
                                                                MediaQuery.of(
                                                                  context,
                                                                ).size.width *
                                                                0.62,
                                                            height: 80,
                                                            decoration: BoxDecoration(
                                                              color: AppColors
                                                                  .screenBg,
                                                              borderRadius:
                                                                  BorderRadius.circular(
                                                                    10,
                                                                  ),
                                                              border: Border.all(
                                                                color: AppColors
                                                                    .outlineVariant,
                                                              ),
                                                            ),
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets.only(
                                                                    right: 10,
                                                                  ),
                                                              child: Row(
                                                                children: [
                                                                  ClipRRect(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                          8,
                                                                        ),
                                                                    child: Container(
                                                                      height:
                                                                          76,
                                                                      width: 84,
                                                                      decoration: BoxDecoration(
                                                                        image: DecorationImage(
                                                                          fit: BoxFit
                                                                              .cover,
                                                                          image: FileImage(
                                                                            File(
                                                                              templateImage!,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      // Add your image widget here
                                                                    ),
                                                                  ),
                                                                  const SizedBox(
                                                                    width: 14,
                                                                  ),
                                                                  const Expanded(
                                                                    child: Text(
                                                                      'Change File',
                                                                      style: TextStyle(
                                                                        fontSize:
                                                                            12.5,
                                                                        fontWeight:
                                                                            FontWeight.w600,
                                                                        color: AppColors
                                                                            .primaryDark,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                      Positioned(
                                                        right: 2.0,
                                                        top: 2.0,
                                                        child: InkWell(
                                                          onTap: () {
                                                            templateImage =
                                                                null;
                                                            setState(() {});
                                                          },
                                                          child: const Icon(
                                                            Icons.remove_circle,
                                                            color:
                                                                AppColors.error,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                          )
                                        : const SizedBox(),
                                  )
                                : Stack(
                                    children: [
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: Container(
                                          width:
                                              MediaQuery.of(
                                                context,
                                              ).size.width *
                                              0.62,
                                          height: 80,
                                          decoration: BoxDecoration(
                                            color: AppColors.screenBg,
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                            border: Border.all(
                                              color: AppColors.outlineVariant,
                                            ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.only(
                                              right: 10,
                                            ),
                                            child: Row(
                                              children: [
                                                ClipRRect(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  child: Container(
                                                    height: 76,
                                                    width: 84,
                                                    decoration: BoxDecoration(
                                                      image: DecorationImage(
                                                        fit: BoxFit.cover,
                                                        image: NetworkImage(
                                                          receiptDetails!
                                                              .data
                                                              .uploadedImg
                                                              .toString(),
                                                        ),
                                                      ),
                                                    ),
                                                    // Add your image widget here
                                                  ),
                                                ),
                                                const SizedBox(width: 14),
                                                const Expanded(
                                                  child: Text(
                                                    'Remove',
                                                    style: TextStyle(
                                                      fontSize: 12.5,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color:
                                                          AppColors.onSurface,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        right: 2.0,
                                        top: 2.0,
                                        child: InkWell(
                                          onTap: () {
                                            showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return AlertDialog(
                                                  backgroundColor: Colors.white,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          16,
                                                        ),
                                                  ),
                                                  scrollable: true,
                                                  title: const Text(
                                                    'Please Confirm',
                                                    style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      color:
                                                          AppColors.primaryDark,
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
                                                    TextButton(
                                                      onPressed: () async {
                                                        ReceiptFileDeleteModel
                                                        deleteReceiptFile =
                                                            await HttpService.deleteReceiptFile(
                                                              widget.token,
                                                              receiptDetails!
                                                                  .data
                                                                  .receiptId,
                                                            );
                                                        if (deleteReceiptFile
                                                                .data ==
                                                            true) {
                                                          Common.toastMessaage(
                                                            deleteReceiptFile
                                                                .message,
                                                            Colors.green,
                                                          );
                                                          if (context.mounted) {
                                                            Navigator.push(
                                                              context,
                                                              MaterialPageRoute(
                                                                builder: (context) =>
                                                                    EditReceipt(
                                                                      widget
                                                                          .token,
                                                                      widget
                                                                          .receiptId,
                                                                    ),
                                                              ),
                                                            );
                                                          }
                                                        } else {
                                                          Common.toastMessaage(
                                                            deleteReceiptFile
                                                                .message,
                                                            Colors.red,
                                                          );
                                                          if (context.mounted) {
                                                            Navigator.of(
                                                              context,
                                                            ).pop();
                                                          }
                                                        }
                                                      },
                                                      child: const Text(
                                                        'Yes',
                                                        style: TextStyle(
                                                          color:
                                                              AppColors.error,
                                                          fontWeight:
                                                              FontWeight.w700,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                );
                                              },
                                            );
                                          },
                                          child: const Icon(
                                            Icons.remove_circle,
                                            color: AppColors.error,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          child: SizedBox(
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
                                if (payAmount.text.isEmpty) {
                                  Common.toastMessaage(
                                    'Type Valid pay amount',
                                    Colors.red,
                                  );
                                } else if (double.parse(payAmount.text) >
                                    double.parse(
                                      receiptDetails!.data.checkAmount
                                          .toString(),
                                    )) {
                                  Common.toastMessaage(
                                    'Maximum Amount Received can be ${receiptDetails!.data.checkAmount}',
                                    Colors.red,
                                  );
                                } else {
                                  if (context.mounted) {
                                    Common.showProgressDialog(
                                      context,
                                      "Loading..",
                                    );
                                  }
                                  EditReceiptModel object =
                                      await HttpService.editReceipt(
                                        widget.token,
                                        widget.receiptId,
                                        fromdate,
                                        payAmount.text,
                                        collectedBy,
                                        paymentMethod,
                                        templateImage,
                                        targetGroups,
                                      );

                                  if (object.data == true) {
                                    Common.toastMessaage(
                                      object.message,
                                      Colors.green,
                                    );

                                    if (context.mounted) {
                                      Navigator.pop(context);
                                      Navigator.pop(context);
                                    }
                                  } else {
                                    Common.toastMessaage(
                                      object.message,
                                      Colors.red,
                                    );
                                  }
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
                        ),
                        const SizedBox(height: 16),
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

  Future<dynamic> collectedStaffDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: TextField(
                      controller: search,
                      autocorrect: false,
                      keyboardType: TextInputType.visiblePassword,
                      autofocus: true,
                      onChanged: (value) {
                        setState(() {
                          filteredItems = items
                              .where(
                                (item) => item.staffName.toLowerCase().contains(
                                  value.toLowerCase(),
                                ),
                              )
                              .toList();
                        });
                      },
                      decoration: _dialogSearchDecoration(),
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height * .3,
                    width: MediaQuery.of(context).size.width * .8,
                    child: ListView.builder(
                      itemCount: filteredItems.length,
                      physics: const ScrollPhysics(),
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 3),
                          child: Container(
                            decoration: BoxDecoration(
                              color: AppColors.screenBg,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: AppColors.outlineVariant,
                              ),
                            ),
                            child: ListTile(
                              onTap: () {
                                collectedByName =
                                    filteredItems[index].staffName;
                                collectedBy = filteredItems[index].userId;
                                filteredItems.addAll(items);
                                setState(() {});
                                if (context.mounted) {
                                  Navigator.pop(context);
                                }
                              },
                              title: SizedBox(
                                width: MediaQuery.of(context).size.width * 1,
                                child: Text(
                                  filteredItems[index].staffName,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.onSurface,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    search.clear();
                    filteredItems.addAll(items);
                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  },
                  child: const Text(
                    "Close",
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  pickTemplateImage(context, source) async {
    try {
      Navigator.pop(context);
      final pickedFile = await ImagePicker().pickImage(source: source);
      //await _picker.getImage(source: ImageSource.camera, imageQuality: 100);
      setState(() {
        templateImage = pickedFile!.path;
      });
      // ignore: empty_catches
    } catch (e) {}
  }

  _selectFile() {
    showModalBottomSheet(
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      context: context,
      builder: ((builder) {
        return Container(
          height: 120.0,
          width: MediaQuery.of(context).size.width * 1,
          margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            children: <Widget>[
              const Text(
                "Choose  photo",
                style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primaryDark,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  InkWell(
                    onTap: () async {
                      await pickTemplateImage(context, ImageSource.camera);
                    },
                    child: const Column(
                      children: [
                        Icon(
                          Icons.camera_alt_outlined,
                          color: AppColors.primaryColor,
                        ),
                        SizedBox(height: 4),
                        Text('Camera', style: TextStyle(fontSize: 12.5)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 36),
                  InkWell(
                    onTap: () async {
                      await pickTemplateImage(context, ImageSource.gallery);
                    },
                    child: const Column(
                      children: [
                        Icon(
                          Icons.photo_library_outlined,
                          color: AppColors.primaryColor,
                        ),
                        SizedBox(height: 4),
                        Text('Gallery', style: TextStyle(fontSize: 12.5)),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }

  Future<dynamic> targetGroupDialog(BuildContext context) {
    return showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: TextField(
                        autocorrect: false,
                        keyboardType: TextInputType.visiblePassword,
                        autofocus: true,
                        onChanged: (value) {
                          setState(() {
                            filteredTargets = targets
                                .where(
                                  (item) => item.groupName
                                      .toLowerCase()
                                      .contains(value.toLowerCase()),
                                )
                                .toList();
                          });
                        },
                        decoration: _dialogSearchDecoration(),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height * .32,
                      width: MediaQuery.of(context).size.width * .8,
                      child: ListView.builder(
                        // Remove NeverScrollableScrollPhysics to enable scrolling
                        shrinkWrap: true,
                        itemCount: filteredTargets.length,
                        itemBuilder: (context, ind) {
                          return CheckboxListTile(
                            activeColor: AppColors.primaryColor,
                            title: SizedBox(
                              width: 200,
                              child: Text(
                                filteredTargets[ind].groupName.toString(),
                                style: const TextStyle(
                                  color: AppColors.onSurface,
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            value:
                                targetGroups.contains(
                                  filteredTargets[ind].id.toString(),
                                )
                                ? true
                                : false,
                            onChanged: (bool? value) {
                              setState(() {
                                if (value == true) {
                                  targetGroups.add(
                                    filteredTargets[ind].id.toString(),
                                  );
                                  targetGroupNames.add(
                                    filteredTargets[ind].groupName.toString(),
                                  );
                                } else {
                                  targetGroups.remove(
                                    filteredTargets[ind].id.toString(),
                                  );
                                  targetGroupNames.remove(
                                    filteredTargets[ind].groupName.toString(),
                                  );
                                }
                              });
                            },
                            controlAffinity: ListTileControlAffinity.leading,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.buttonPrimaryBg,
                    foregroundColor: AppColors.buttonPrimaryFg,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: () {
                    filteredTargets.clear();
                    filteredTargets.addAll(targets);
                    if (context.mounted) {
                      Navigator.pop(context);
                    }
                  },
                  child: const Text("Done"),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
