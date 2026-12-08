// import 'package:connectivity_plus/connectivity_plus.dart';
// import 'package:lottie/lottie.dart';
// import 'package:login2/core/theme/app_colors.dart';
// import '../../core/common.dart';
// import '../../models/userManagement/deleteDesignationModel.dart';
// import '../../models/userManagement/designationListModel.dart';
// import '../../screens/userManagement/addDesignationPage.dart';
// import '../../screens/userManagement/editDesignation.dart';
// import '../../service/service.dart';
// import 'package:flutter/material.dart';

// // ignore: must_be_immutable
// class DesignationList extends StatefulWidget {
//   String token;

//   DesignationList(this.token, {super.key});
//   @override
//   State<DesignationList> createState() => _DesignationListState();
// }

// class _DesignationListState extends State<DesignationList> {
//   bool? result = true;
//   bool? result1 = true;
//   DesignationListModel? designationList;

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
//     designationList = await HttpService.designationList(widget.token);
//     if (designationList != null) {
//       setState(() {});
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return RefreshIndicator(
//       onRefresh: () async {
//         getData();
//         return;
//       },
//       child: result == true
//           ? Scaffold(
//             backgroundColor: AppColors.screenBg,
//               appBar: PreferredSize(
//                 preferredSize: Size.fromHeight(
//                   MediaQuery.of(context).size.height * 0.08,
//                 ),
//                 child: Container(
//                   padding: EdgeInsets.only(
//                     top: MediaQuery.of(context).padding.top,
//                   ),
//                   decoration: const BoxDecoration(
//                     gradient: AppColors.primaryGradient,
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.only(
//                       left: 10.0,
//                       top: 10.0,
//                       bottom: 10.0,
//                       right: 10,
//                     ),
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
//                                   border: Border.all(color: Colors.white),
//                                   shape: BoxShape.circle,
//                                 ),
//                                 child: const Icon(
//                                   Icons.arrow_back_ios_outlined,
//                                   color: Colors.white,
//                                   size: 16,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 25),
//                             const Text(
//                               'Designation',
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 18,
//                               ),
//                             ),
//                           ],
//                         ),
//                         Padding(
//                           padding: const EdgeInsets.only(
//                             top: 10,
//                             bottom: 10,
//                             right: 10,
//                           ),
//                           child: InkWell(
//                             onTap: () {
//                               Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) =>
//                                       AddDesignationPage(widget.token),
//                                 ),
//                               ).then((r) async {
//                                 getData();
//                               });
//                             },
//                             child: Container(
//                               width: MediaQuery.of(context).size.width * .2,
//                               decoration: BoxDecoration(
//                                 border: Border.all(
//                                   color: Colors.grey,
//                                   width: 0,
//                                 ),
//                                 color: const Color(0xFFd5f5f4),
//                                 borderRadius: const BorderRadius.all(
//                                   Radius.circular(6),
//                                 ),
//                               ),
//                               child: const Center(
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Icon(
//                                       Icons.add_circle_outline,
//                                       color: Color(0xFF3c9f9a),
//                                       size: 18,
//                                     ),
//                                     SizedBox(width: 5),
//                                     Text(
//                                       'Add',
//                                       style: TextStyle(
//                                         color: Color(0xFF3c9f9a),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//               body: designationList != null
//                   ? ListView.separated(
//                       itemCount: designationList!.data!.length,
//                       separatorBuilder: (_, __) => const Divider(height: 0),
//                       itemBuilder: (context, index) {
//                         return Padding(
//                           padding: const EdgeInsets.only(left: 15, right: 15),
//                           child: SizedBox(
//                             height: 60,
//                             child: Center(
//                               child: Row(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text(
//                                     designationList!.data![index].designation
//                                         .toString(),
//                                     style: const TextStyle(
//                                       fontSize: 16,
//                                       fontWeight: FontWeight.w400,
//                                     ),
//                                   ),
//                                   Row(
//                                     children: [
//                                       InkWell(
//                                         onTap: () {
//                                           Navigator.push(
//                                             context,
//                                             MaterialPageRoute(
//                                               builder: (context) =>
//                                                   EditDesignationPage(
//                                                     widget.token,
//                                                     designationList!
//                                                         .data![index]
//                                                         .id
//                                                         .toString(),
//                                                   ),
//                                             ),
//                                           ).then((r) async {
//                                             getData();
//                                           });
//                                         },
//                                         child: const Icon(
//                                           Icons.edit,
//                                           color: Colors.blueAccent,
//                                         ),
//                                       ),
//                                       const SizedBox(width: 10),
//                                       InkWell(
//                                         onTap: () {
//                                           showDialog(
//                                             context: context,
//                                             builder: (BuildContext context) {
//                                               return AlertDialog(
//                                                 scrollable: true,
//                                                 title: const Text(
//                                                   'Please Confirm',
//                                                 ),
//                                                 content: const Text(
//                                                   'Are you sure to Delete?',
//                                                 ),
//                                                 actions: [
//                                                   TextButton(
//                                                     onPressed: () {
//                                                       Navigator.of(
//                                                         context,
//                                                       ).pop();
//                                                     },
//                                                     child: const Text('No'),
//                                                   ),
//                                                   TextButton(
//                                                     onPressed: () async {
//                                                       DeleteDesignationModel
//                                                       delete =
//                                                           await HttpService.deleteDesignation(
//                                                             widget.token,
//                                                             designationList!
//                                                                 .data![index]
//                                                                 .id
//                                                                 .toString(),
//                                                           );
//                                                       if (delete.data == true) {
//                                                         Common.toastMessaage(
//                                                           delete.message,
//                                                           Colors.green,
//                                                         );
//                                                         if (mounted) {
//                                                           Navigator.pop(
//                                                             context,
//                                                           );
//                                                           getData();
//                                                         }
//                                                       } else {
//                                                         Common.toastMessaage(
//                                                           delete.message,
//                                                           Colors.red,
//                                                         );
//                                                         if (mounted) {
//                                                           Navigator.of(
//                                                             context,
//                                                           ).pop();
//                                                         }
//                                                       }
//                                                     },
//                                                     child: const Text('Yes'),
//                                                   ),
//                                                 ],
//                                               );
//                                             },
//                                           );
//                                         },
//                                         child: const Icon(
//                                           Icons.delete,
//                                           color: Colors.red,
//                                         ),
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         );
//                       },
//                     )
//                   : Center(
//                       child: Lottie.asset(
//                         'assets/main/loading.json',
//                         fit: BoxFit.fill,
//                       ),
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
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 15),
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
//                                   color: Colors.black,
//                                   fontSize: 13,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//     );
//   }
// }
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:lottie/lottie.dart';
import 'package:login2/core/theme/app_colors.dart';
import '../../core/common.dart';
import '../../models/userManagement/deleteDesignationModel.dart';
import '../../models/userManagement/designationListModel.dart';
import '../../screens/userManagement/addDesignationPage.dart';
import '../../screens/userManagement/editDesignation.dart';
import '../../service/service.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class DesignationList extends StatefulWidget {
  String token;

  DesignationList(this.token, {super.key});
  @override
  State<DesignationList> createState() => _DesignationListState();
}

class _DesignationListState extends State<DesignationList> {
  bool? result = true;
  bool? result1 = true;
  DesignationListModel? designationList;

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
    designationList = await HttpService.designationList(widget.token);
    if (designationList != null) {
      setState(() {});
    }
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
      child: result == true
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
                              'Designation',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 6,
                            bottom: 6,
                            right: 4,
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      AddDesignationPage(widget.token),
                                ),
                              ).then((r) async {
                                getData();
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryContainer,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: AppColors.outlineVariant.withValues(
                                    alpha: 0.6,
                                  ),
                                ),
                              ),
                              child: const Center(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.add_rounded,
                                      color: AppColors.primaryDark,
                                      size: 18,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      'Add',
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primaryDark,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              body: designationList != null
                  ? (designationList!.data!.isNotEmpty
                        ? ListView.separated(
                            padding: const EdgeInsets.fromLTRB(12, 12, 12, 20),
                            itemCount: designationList!.data!.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              final item = designationList!.data![index];
                              final String title = item.designation.toString();
                              final String id = item.id.toString();

                              return Container(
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
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 11,
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 36,
                                        height: 36,
                                        decoration: BoxDecoration(
                                          color: AppColors.primaryContainer,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        child: const Icon(
                                          Icons.badge_outlined,
                                          size: 18,
                                          color: AppColors.primaryColor,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Text(
                                          title,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                            fontSize: 14.5,
                                            fontWeight: FontWeight.w700,
                                            color: AppColors.onSurface,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          InkWell(
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (context) =>
                                                      EditDesignationPage(
                                                        widget.token,
                                                        id,
                                                      ),
                                                ),
                                              ).then((r) async {
                                                getData();
                                              });
                                            },
                                            child: Container(
                                              padding: const EdgeInsets.all(6),
                                              decoration: BoxDecoration(
                                                color:
                                                    AppColors.primaryContainer,
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              child: const Icon(
                                                Icons.edit_outlined,
                                                size: 17,
                                                color: AppColors.primaryColor,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          InkWell(
                                            borderRadius: BorderRadius.circular(
                                              8,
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
                                                            ctx,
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
                                                        style: ElevatedButton.styleFrom(
                                                          backgroundColor:
                                                              AppColors.error,
                                                          foregroundColor:
                                                              Colors.white,
                                                          shape: RoundedRectangleBorder(
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                  10,
                                                                ),
                                                          ),
                                                        ),
                                                        onPressed: () async {
                                                          DeleteDesignationModel
                                                          delete =
                                                              await HttpService.deleteDesignation(
                                                                widget.token,
                                                                id,
                                                              );
                                                          if (delete.data ==
                                                              true) {
                                                            Common.toastMessaage(
                                                              delete.message,
                                                              Colors.green,
                                                            );
                                                            if (mounted) {
                                                              Navigator.pop(
                                                                ctx,
                                                              );
                                                              getData();
                                                            }
                                                          } else {
                                                            Common.toastMessaage(
                                                              delete.message,
                                                              Colors.red,
                                                            );
                                                            if (mounted) {
                                                              Navigator.of(
                                                                ctx,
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
                                            child: Container(
                                              padding: const EdgeInsets.all(6),
                                              decoration: BoxDecoration(
                                                color: AppColors.error
                                                    .withValues(alpha: 0.08),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              child: const Icon(
                                                Icons.delete_outline,
                                                size: 17,
                                                color: AppColors.error,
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
                          )
                        : Center(
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: AppColors.outlineVariant.withValues(
                                      alpha: 0.8,
                                    ),
                                  ),
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 44,
                                      height: 44,
                                      decoration: const BoxDecoration(
                                        color: AppColors.primaryContainer,
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.badge_outlined,
                                        size: 22,
                                        color: AppColors.primaryColor,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    const Text(
                                      'No Designations Found',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.onSurfaceVariant,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ))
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
            ),
    );
  }
}
