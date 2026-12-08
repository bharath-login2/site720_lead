// import 'package:flutter/material.dart';
// import 'package:intl/intl.dart';
// import 'package:login2/core/theme/app_colors.dart';
// import 'package:login2/models/expense/targetGroupModel.dart';
// import 'package:login2/models/staff_report/staff_details_model.dart';
// import 'package:login2/screens/staff_reports/achievementDetailspage.dart';
// import 'package:login2/service/service.dart';

// class ViewAllTargetReportPage extends StatefulWidget {
//   String id;
//   ViewAllTargetReportPage({super.key, required this.id});

//   @override
//   State<ViewAllTargetReportPage> createState() =>
//       _ViewAllTargetReportPageState();
// }

// class _ViewAllTargetReportPageState extends State<ViewAllTargetReportPage> {
//   final TextEditingController _searchController = TextEditingController();
//   DateTime? _fromDate;
//   DateTime? _toDate;

//   List<TargetGroupAll> allReports = [];
//   List<TargetGroupAll> filteredReports = [];
//   UserDashboardModel? staffDetails;
//   bool isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     _initializeDates();
//     _fetchTargetReportData();
//     getStaffDetails();
//   }

//   void _initializeDates() {
//     final now = DateTime.now();
//     _fromDate = DateTime(now.year, now.month, 1);
//     _toDate = now;
//   }

//   Future<void> _fetchTargetReportData() async {
//     setState(() => isLoading = true);
//     final fromStr =
//         _fromDate != null ? _fromDate!.toIso8601String().split('T').first : '';
//     final toStr =
//         _toDate != null ? _toDate!.toIso8601String().split('T').first : '';

//     final result = await HttpService.getAllTargetReport(fromStr, toStr);
//     if (result != null && result.status) {
//       setState(() {
//         allReports = List<TargetGroupAll>.from(result.data);
//         filteredReports = allReports;
//         isLoading = false;
//       });
//     } else {
//       setState(() {
//         filteredReports = [];
//         isLoading = false;
//       });
//     }
//   }

//   getStaffDetails() async {
//     final fromStr =
//         _fromDate != null ? _fromDate!.toIso8601String().split('T').first : '';
//     final toStr =
//         _toDate != null ? _toDate!.toIso8601String().split('T').first : '';

//     staffDetails =
//         await HttpService.getStaffDashboard(widget.id, fromStr, toStr);

//     if (staffDetails != null && staffDetails!.status == true) {
//       setState(() {});
//     } else {}
//   }

//   void _filterReports() {
//     final query = _searchController.text.toLowerCase();
//     setState(() {
//       filteredReports = allReports.where((report) {
//         final name = report.groupName.toLowerCase();
//         return name.contains(query);
//       }).toList();
//     });
//   }

//   Future<void> _selectDate(BuildContext context, bool isFromDate) async {
//     final picked = await showDatePicker(
//       context: context,
//       initialDate: isFromDate ? _fromDate! : _toDate!,
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2100),
//     );
//     if (picked != null) {
//       setState(() {
//         if (isFromDate) {
//           _fromDate = picked;
//         } else {
//           _toDate = picked;
//         }
//       });
//       _fetchTargetReportData();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//   title: const Text("All Target Reports"),
//   foregroundColor: Colors.white,
//   backgroundColor: Colors.transparent,
//   elevation: 0,
//   scrolledUnderElevation: 0,
//   flexibleSpace: Container(
//     decoration: const BoxDecoration(
//       gradient: AppColors.primaryGradient,
//     ),
//   ),
// ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             TextField(
//               controller: _searchController,
//               decoration: InputDecoration(
//                 hintText: 'Search by Group Name',
//                 prefixIcon: const Icon(Icons.search),
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//               ),
//               onChanged: (_) => _filterReports(),
//             ),
//             const SizedBox(height: 12),
//             Row(
//               children: [
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: () => _selectDate(context, true),
//                     child: Container(
//                       padding: const EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         border: Border.all(color: Colors.grey.shade400),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Text(
//                         'From: ${DateFormat('dd-MM-yyyy').format(_fromDate!)}',
//                         style: const TextStyle(fontWeight: FontWeight.w500),
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 10),
//                 Expanded(
//                   child: GestureDetector(
//                     onTap: () => _selectDate(context, false),
//                     child: Container(
//                       padding: const EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         border: Border.all(color: Colors.grey.shade400),
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Text(
//                         'To: ${DateFormat('dd-MM-yyyy').format(_toDate!)}',
//                         style: const TextStyle(fontWeight: FontWeight.w500),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 16),
//             Expanded(
//               child: isLoading
//                   ? const Center(child: CircularProgressIndicator())
//                   : filteredReports.isEmpty
//                       ? const Center(child: Text("No target reports found"))
//                       : ListView.builder(
//                           itemCount: filteredReports.length,
//                           itemBuilder: (context, index) {
//                             final report = filteredReports[index];
//                             return Card(
//                               margin: const EdgeInsets.symmetric(vertical: 6),
//                               shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(12)),
//                               elevation: 2,
//                               child: ListTile(
//                                   leading: Icon(
//                                     report.isGroup == "Y"
//                                         ? Icons.groups_2
//                                         : Icons.person,
//                                     color: Colors.indigo,
//                                     size: 28,
//                                   ),
//                                   title: Text(
//                                     report.groupName,
//                                     style: const TextStyle(
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 16),
//                                   ),
//                                   subtitle: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     children: [
//                                       const SizedBox(height: 4),
//                                       Text("Staff: ${report.staffName}"),
//                                       Text("Target: ₹${report.targetAmount}"),
//                                       Text(
//                                           "Achieved: ₹${report.totalAchieved}"),
//                                     ],
//                                   ),
//                                   trailing: const Icon(
//                                       Icons.arrow_forward_ios_rounded,
//                                       size: 18),
//                                   // onTap: () {
//                                   //   final target =
//                                   //       staffDetails?.data.userTarget[index];
//                                   //   final fromStr = _fromDate != null
//                                   //       ? _fromDate!
//                                   //           .toIso8601String()
//                                   //           .split('T')
//                                   //           .first
//                                   //       : '';
//                                   //   final toStr = _toDate != null
//                                   //       ? _toDate!
//                                   //           .toIso8601String()
//                                   //           .split('T')
//                                   //           .first
//                                   //       : '';

//                                   //   if (target != null) {
//                                   //     Navigator.push(
//                                   //       context,
//                                   //       MaterialPageRoute(
//                                   //         builder: (context) =>
//                                   //             AchievementDetailsPage(
//                                   //           targetData: target,
//                                   //           targetFromDate:
//                                   //               DateTime.tryParse(fromStr),
//                                   //           targetToDate:
//                                   //               DateTime.tryParse(toStr),
//                                   //         ),
//                                   //       ),
//                                   //     );
//                                   //   } else {
//                                   //     debugPrint("Target data is null");
//                                   //   }
//                                   // },
//                                   onTap: () {
//                                     final report = filteredReports[
//                                         index];
//                                     final matchingTarget = staffDetails
//                                         ?.data.userTarget
//                                         .where((t) => t.groupId == report.id)
//                                         .cast<UserTarget?>()
//                                         .firstWhere(
//                                           (t) => t != null,
//                                           orElse: () => null,
//                                         );

//                                     if (matchingTarget != null) {
//                                       final fromStr = _fromDate != null
//                                           ? _fromDate!
//                                               .toIso8601String()
//                                               .split('T')
//                                               .first
//                                           : '';
//                                       final toStr = _toDate != null
//                                           ? _toDate!
//                                               .toIso8601String()
//                                               .split('T')
//                                               .first
//                                           : '';

//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (context) =>
//                                               AchievementDetailsPage(
//                                             targetData: matchingTarget,
//                                             targetFromDate:
//                                                 DateTime.tryParse(fromStr),
//                                             targetToDate:
//                                                 DateTime.tryParse(toStr),
//                                           ),
//                                         ),
//                                       );
//                                     } else {
//                                       debugPrint(
//                                           "❌ No matching target found for group ID: ${report.id}");
//                                     }
//                                   }),
//                             );
//                           },
//                         ),
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:login2/core/theme/app_colors.dart';
import 'package:login2/models/expense/targetGroupModel.dart';
import 'package:login2/models/staff_report/staff_details_model.dart';
import 'package:login2/screens/staff_reports/achievementDetailspage.dart';
import 'package:login2/service/service.dart';

class ViewAllTargetReportPage extends StatefulWidget {
  String id;
  ViewAllTargetReportPage({super.key, required this.id});

  @override
  State<ViewAllTargetReportPage> createState() =>
      _ViewAllTargetReportPageState();
}

class _ViewAllTargetReportPageState extends State<ViewAllTargetReportPage> {
  final TextEditingController _searchController = TextEditingController();
  DateTime? _fromDate;
  DateTime? _toDate;

  List<TargetGroupAll> allReports = [];
  List<TargetGroupAll> filteredReports = [];
  UserDashboardModel? staffDetails;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _initializeDates();
    _fetchTargetReportData();
    getStaffDetails();
  }

  void _initializeDates() {
    final now = DateTime.now();
    _fromDate = DateTime(now.year, now.month, 1);
    _toDate = now;
  }

  Future<void> _fetchTargetReportData() async {
    setState(() => isLoading = true);
    final fromStr = _fromDate != null
        ? _fromDate!.toIso8601String().split('T').first
        : '';
    final toStr = _toDate != null
        ? _toDate!.toIso8601String().split('T').first
        : '';

    final result = await HttpService.getAllTargetReport(fromStr, toStr);
    if (result != null && result.status) {
      setState(() {
        allReports = List<TargetGroupAll>.from(result.data);
        filteredReports = allReports;
        isLoading = false;
      });
    } else {
      setState(() {
        filteredReports = [];
        isLoading = false;
      });
    }
  }

  getStaffDetails() async {
    final fromStr = _fromDate != null
        ? _fromDate!.toIso8601String().split('T').first
        : '';
    final toStr = _toDate != null
        ? _toDate!.toIso8601String().split('T').first
        : '';

    staffDetails = await HttpService.getStaffDashboard(
      widget.id,
      fromStr,
      toStr,
    );

    if (staffDetails != null && staffDetails!.status == true) {
      setState(() {});
    } else {}
  }

  void _filterReports() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredReports = allReports.where((report) {
        final name = report.groupName.toLowerCase();
        return name.contains(query);
      }).toList();
    });
  }

  Future<void> _selectDate(BuildContext context, bool isFromDate) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isFromDate ? _fromDate! : _toDate!,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryColor,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: AppColors.onSurface,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        if (isFromDate) {
          _fromDate = picked;
        } else {
          _toDate = picked;
        }
      });
      _fetchTargetReportData();
    }
  }

  Widget _datePickerTile({
    required String label,
    required DateTime? date,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(11),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
        decoration: BoxDecoration(
          color: AppColors.screenBg,
          border: Border.all(color: AppColors.outlineVariant),
          borderRadius: BorderRadius.circular(11),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_today_outlined,
              size: 14,
              color: AppColors.primaryColor,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                '$label: ${date != null ? DateFormat('dd-MM-yyyy').format(date) : '--'}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.onSurface,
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
    return Scaffold(
      backgroundColor: AppColors.screenBg,
      appBar: AppBar(
        title: const Text(
          "All Target Reports",
          style: TextStyle(
            fontSize: 17.5,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        foregroundColor: Colors.white,
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
        ),
      ),
      body: Column(
        children: [
          // FILTER HEADER PANEL
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.onSurface,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    hintText: 'Search by Group Name',
                    hintStyle: const TextStyle(
                      fontSize: 13,
                      color: AppColors.onSurfaceVariant,
                    ),
                    filled: true,
                    fillColor: AppColors.screenBg,
                    prefixIcon: const Icon(
                      Icons.search,
                      size: 19,
                      color: AppColors.secondaryColor,
                    ),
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
                  ),
                  onChanged: (_) => _filterReports(),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: _datePickerTile(
                        label: 'From',
                        date: _fromDate,
                        onTap: () => _selectDate(context, true),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _datePickerTile(
                        label: 'To',
                        date: _toDate,
                        onTap: () => _selectDate(context, false),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: AppColors.outlineVariant),

          // TARGET REPORT LIST
          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryColor,
                    ),
                  )
                : filteredReports.isEmpty
                ? Center(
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
                                Icons.track_changes_outlined,
                                size: 22,
                                color: AppColors.primaryColor,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              "No target reports found",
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
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 20),
                    itemCount: filteredReports.length,
                    itemBuilder: (context, index) {
                      final report = filteredReports[index];
                      final double targetVal =
                          double.tryParse(report.targetAmount.toString()) ?? 0;
                      final double achievedVal =
                          double.tryParse(report.totalAchieved.toString()) ?? 0;
                      final double progress = targetVal > 0
                          ? (achievedVal / targetVal).clamp(0.0, 1.0)
                          : 0.0;

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          // onTap: () {
                          //   final target =
                          //       staffDetails?.data.userTarget[index];
                          //   final fromStr = _fromDate != null
                          //       ? _fromDate!
                          //           .toIso8601String()
                          //           .split('T')
                          //           .first
                          //       : '';
                          //   final toStr = _toDate != null
                          //       ? _toDate!
                          //           .toIso8601String()
                          //           .split('T')
                          //           .first
                          //       : '';

                          //   if (target != null) {
                          //     Navigator.push(
                          //       context,
                          //       MaterialPageRoute(
                          //         builder: (context) =>
                          //             AchievementDetailsPage(
                          //           targetData: target,
                          //           targetFromDate:
                          //               DateTime.tryParse(fromStr),
                          //           targetToDate:
                          //               DateTime.tryParse(toStr),
                          //         ),
                          //       ),
                          //     );
                          //   } else {
                          //     debugPrint("Target data is null");
                          //   }
                          // },
                          onTap: () {
                            final report = filteredReports[index];
                            final matchingTarget = staffDetails?.data.userTarget
                                .where((t) => t.groupId == report.id)
                                .cast<UserTarget?>()
                                .firstWhere(
                                  (t) => t != null,
                                  orElse: () => null,
                                );

                            if (matchingTarget != null) {
                              final fromStr = _fromDate != null
                                  ? _fromDate!
                                        .toIso8601String()
                                        .split('T')
                                        .first
                                  : '';
                              final toStr = _toDate != null
                                  ? _toDate!.toIso8601String().split('T').first
                                  : '';

                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AchievementDetailsPage(
                                    targetData: matchingTarget,
                                    targetFromDate: DateTime.tryParse(fromStr),
                                    targetToDate: DateTime.tryParse(toStr),
                                  ),
                                ),
                              );
                            } else {
                              debugPrint(
                                "❌ No matching target found for group ID: ${report.id}",
                              );
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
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
                                Row(
                                  children: [
                                    Container(
                                      width: 38,
                                      height: 38,
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryContainer,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Icon(
                                        report.isGroup == "Y"
                                            ? Icons.groups_2_outlined
                                            : Icons.person_outline,
                                        color: AppColors.primaryColor,
                                        size: 20,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            report.groupName,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 14.5,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.onSurface,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            "Staff: ${report.staffName}",
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w500,
                                              color: AppColors.onSurfaceVariant,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Icon(
                                      Icons.chevron_right_rounded,
                                      size: 20,
                                      color: AppColors.onSurfaceVariant,
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.screenBg,
                                    borderRadius: BorderRadius.circular(9),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Target: ₹${report.targetAmount}",
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.onSurface,
                                        ),
                                      ),
                                      Text(
                                        "Achieved: ₹${report.totalAchieved}",
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.primaryColor,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 7),
                                LinearProgressIndicator(
                                  borderRadius: BorderRadius.circular(8),
                                  backgroundColor: AppColors.screenBg,
                                  value: progress,
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                        AppColors.primaryColor,
                                      ),
                                  minHeight: 6,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
