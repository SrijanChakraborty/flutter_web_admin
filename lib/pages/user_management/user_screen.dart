import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/user_controller/user_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/responsive/AppResponsive.dart';
import '../../core/routes/app_routes.dart';
import '../../model/user_model.dart';
import '../../widget/admin_shell.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AdminShell(child: _UserBody());
  }
}

class _UserBody extends StatefulWidget {
  const _UserBody();

  @override
  State<_UserBody> createState() => _UserBodyState();
}

class _UserBodyState extends State<_UserBody> {
  late final UserController controller;

  @override
  void initState() {
    super.initState();
    if (!Get.isRegistered<UserController>()) {
      controller = Get.put(UserController(), permanent: true);
    } else {
      controller = Get.find<UserController>();
    }
  }

  // 🔹 1. KYC Action Modal Dialog
  void _showKycVerificationDialog(BuildContext context, UserModel user) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Container(
          width: 420,
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.verified_user_rounded, color: AppColors.blue600, size: 22),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          "Verify KYC (${user.name})",
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded, size: 20),
                    onPressed: () => Navigator.pop(context),
                  )
                ],
              ),
              const Divider(),
              const SizedBox(height: 10),

              _buildKycDetailRow("Aadhaar Number", (user.aadhaar != null && user.aadhaar!.isNotEmpty) ? user.aadhaar! : "Not Provided"),
              const SizedBox(height: 12),
              _buildKycDetailRow("PAN Card Number", (user.pan != null && user.pan!.isNotEmpty) ? user.pan! : "Not Provided"),
              const SizedBox(height: 12),
              _buildKycDetailRow("Current Status", user.kycStatus),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      controller.rejectKyc(user);
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.redAccent),
                    ),
                    child: const Text("Reject", style: TextStyle(color: Colors.redAccent)),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      controller.approveKyc(user);
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    icon: const Icon(Icons.check_rounded, color: Colors.white, size: 18),
                    label: const Text(
                      "Approve KYC",
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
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

  // 🔹 2. Only View User Details Dialog
  void _showUserDetailsDialog(BuildContext context, UserModel user) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Container(
          width: 400,
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text("User Details", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  IconButton(icon: const Icon(Icons.close_rounded, size: 20), onPressed: () => Navigator.pop(context)),
                ],
              ),
              const Divider(),
              const SizedBox(height: 10),
              _buildKycDetailRow("User ID", user.id),
              const SizedBox(height: 8),
              _buildKycDetailRow("Full Name", user.name),
              const SizedBox(height: 8),
              _buildKycDetailRow("Phone", user.phone),
              const SizedBox(height: 8),
              _buildKycDetailRow("Email", user.email),
              const SizedBox(height: 8),
              _buildKycDetailRow("KYC Status", user.kycStatus),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildKycDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: AppColors.slate600, fontSize: 13)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.slate900)),
      ],
    );
  }

  Widget _buildKycStatusBadge(String status) {
    Color bgColor;
    Color textColor;
    String label;

    switch (status.toUpperCase()) {
      case 'APPROVED':
      case 'VERIFIED':
        bgColor = Colors.green.withOpacity(0.15);
        textColor = Colors.green.shade700;
        label = "APPROVED";
        break;
      case 'PENDING':
        bgColor = Colors.blue.withOpacity(0.15);
        textColor = Colors.blue.shade700;
        label = "Pending";
        break;
      case 'NOT_SUBMITTED':
      default:
        bgColor = Colors.amber.withOpacity(0.15);
        textColor = Colors.amber.shade800;
        label = "Not Submitted";
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: textColor,
          fontWeight: FontWeight.bold,
          fontSize: 11,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = AppResponsive.isMobile(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'User Management',
                style: TextStyle(
                  fontSize: isMobile ? 18 : 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.slate900,
                ),
              ),
              if (!isMobile)
                const Text(
                  'Home / User Management / Users',
                  style: TextStyle(color: AppColors.slate500, fontSize: 13),
                ),
            ],
          ),
          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.slate200),
              boxShadow: [
                BoxShadow(
                  color: AppColors.slate900.withOpacity(0.04),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ElevatedButton.icon(
                    onPressed: () => Get.toNamed(RouteNames.addUser),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blue600,
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    icon: const Icon(Icons.person_add_rounded, color: Colors.white, size: 20),
                    label: const Text("Add User", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
                const Divider(height: 1, color: AppColors.slate200),

                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Flex(
                    direction: isMobile ? Axis.vertical : Axis.horizontal,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Obx(
                            () => Row(
                          children: [
                            const Text("Show ", style: TextStyle(color: AppColors.slate600, fontSize: 13)),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.slate300),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<int>(
                                  value: controller.rowsPerPage.value,
                                  items: const [
                                    DropdownMenuItem<int>(value: 10, child: Text("10")),
                                    DropdownMenuItem<int>(value: 25, child: Text("25")),
                                    DropdownMenuItem<int>(value: 50, child: Text("50")),
                                    DropdownMenuItem<int>(value: -1, child: Text("All")),
                                  ],
                                  onChanged: (newVal) {
                                    if (newVal != null) {
                                      controller.rowsPerPage.value = newVal;
                                      controller.currentPage.value = 1;
                                    }
                                  },
                                ),
                              ),
                            ),
                            const Text(" entries", style: TextStyle(color: AppColors.slate600, fontSize: 13, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                      if (isMobile) const SizedBox(height: 12),
                      SizedBox(
                        width: isMobile ? double.infinity : 260,
                        height: 38,
                        child: TextField(
                          controller: controller.searchController,
                          onChanged: (value) {
                            controller.searchQuery.value = value;
                            controller.currentPage.value = 1;
                          },
                          decoration: InputDecoration(
                            hintText: "Search Name / ID",
                            prefixIcon: const Icon(Icons.search_rounded, size: 18, color: AppColors.slate400),
                            contentPadding: EdgeInsets.zero,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
                          ),
                        ),
                      )
                    ],
                  ),
                ),

                Obx(() {
                  final paginatedList = controller.paginatedList;

                  if (paginatedList.isEmpty) {
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(40),
                      alignment: Alignment.center,
                      child: const Column(
                        children: [
                          Icon(Icons.search_off_rounded, size: 48, color: AppColors.slate400),
                          SizedBox(height: 12),
                          Text("No Users Found!", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.slate600)),
                        ],
                      ),
                    );
                  }

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.slate200),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minWidth: isMobile ? 650 : MediaQuery.of(context).size.width - 290,
                            ),
                            child: DataTable(
                              headingRowHeight: 48,
                              dataRowMaxHeight: 52,
                              dataRowMinHeight: 48,
                              horizontalMargin: 20,
                              columnSpacing: 24,
                              headingRowColor: WidgetStateProperty.all(AppColors.blue600),
                              columns: const [
                                DataColumn(label: Text("#", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13))),
                                DataColumn(label: Text("User ID", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13))),
                                DataColumn(label: Text("Name", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13))),
                                DataColumn(label: Text("Phone No.", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13))),
                                DataColumn(label: Text("KYC Status", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13))),
                                DataColumn(label: Text("Status", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13))),
                                DataColumn(label: Text("Actions", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13))),
                              ],
                              rows: List.generate(paginatedList.length, (index) {
                                final item = paginatedList[index];
                                final bool isEven = index % 2 == 0;
                                final bool isAlreadyVerified = item.kycStatus.toUpperCase() == 'APPROVED' || item.kycStatus.toUpperCase() == 'VERIFIED';

                                return DataRow(
                                  color: WidgetStateProperty.all(isEven ? Colors.white : AppColors.slate50),
                                  cells: [
                                    DataCell(Text("${controller.startIndex + index + 1}", style: const TextStyle(color: AppColors.slate600, fontSize: 13))),
                                    DataCell(Text(item.id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
                                    DataCell(
                                      Row(
                                        children: [
                                          CircleAvatar(
                                            radius: 14,
                                            backgroundColor: AppColors.blue50,
                                            child: Text(
                                              item.name.isNotEmpty ? item.name[0].toUpperCase() : 'U',
                                              style: const TextStyle(color: AppColors.blue600, fontWeight: FontWeight.bold, fontSize: 12),
                                            ),
                                          ),
                                          const SizedBox(width: 10),
                                          Text(item.name, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.slate800, fontSize: 13)),
                                        ],
                                      ),
                                    ),
                                    DataCell(Text(item.phone, style: const TextStyle(color: AppColors.slate600, fontSize: 13))),
                                    DataCell(_buildKycStatusBadge(item.kycStatus)),
                                    DataCell(
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: item.isActive ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(20),
                                          border: Border.all(
                                            color: item.isActive ? Colors.green.withOpacity(0.3) : Colors.red.withOpacity(0.3),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Container(
                                              width: 6,
                                              height: 6,
                                              decoration: BoxDecoration(
                                                color: item.isActive ? Colors.green : Colors.red,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                            const SizedBox(width: 6),
                                            Text(
                                              item.isActive ? "Active" : "Inactive",
                                              style: TextStyle(color: item.isActive ? Colors.green : Colors.red, fontWeight: FontWeight.bold, fontSize: 11),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),

                                    // 🔷 ACTIONS COLUMN
                                    DataCell(
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          // 1. Lock/Unlock Button
                                          Tooltip(
                                            message: item.isActive ? "Lock User" : "Unlock User",
                                            child: InkWell(
                                              onTap: () => controller.toggleUserLock(item),
                                              borderRadius: BorderRadius.circular(8),
                                              child: Container(
                                                padding: const EdgeInsets.all(7),
                                                decoration: BoxDecoration(
                                                  color: item.isActive ? const Color(0xFFE6F9F3) : const Color(0xFFFFEAEA),
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                child: Icon(
                                                  item.isActive ? Icons.lock_open_rounded : Icons.lock_rounded,
                                                  size: 16,
                                                  color: item.isActive ? const Color(0xFF00A676) : const Color(0xFFEF4444),
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 6),

                                          // 2. 🛡️ VERIFY KYC BUTTON
                                          Tooltip(
                                            message: isAlreadyVerified ? "Already Verified" : "Verify KYC",
                                            child: InkWell(
                                              onTap: isAlreadyVerified
                                                  ? null
                                                  : () => _showKycVerificationDialog(context, item),
                                              borderRadius: BorderRadius.circular(8),
                                              child: Container(
                                                padding: const EdgeInsets.all(7),
                                                decoration: BoxDecoration(
                                                  color: isAlreadyVerified
                                                      ? const Color(0xFFF1F5F9)
                                                      : const Color(0xFFE0F2FE),
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                child: Icon(
                                                  Icons.verified_user_rounded,
                                                  size: 16,
                                                  color: isAlreadyVerified
                                                      ? const Color(0xFF94A3B8)
                                                      : const Color(0xFF0284C7),
                                                ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 6),

                                          // 3. Edit Button
                                          Tooltip(
                                            message: "Edit User",
                                            child: InkWell(
                                              onTap: () {},
                                              borderRadius: BorderRadius.circular(8),
                                              child: Container(
                                                padding: const EdgeInsets.all(7),
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFFEBF2FF),
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                child: const Icon(Icons.edit_rounded, size: 16, color: Color(0xFF2563EB)),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 6),

                                          // 4. Info (i) Button
                                          Tooltip(
                                            message: "View Details",
                                            child: InkWell(
                                              onTap: () => _showUserDetailsDialog(context, item),
                                              borderRadius: BorderRadius.circular(8),
                                              child: Container(
                                                padding: const EdgeInsets.all(7),
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFFE6F9F3),
                                                  borderRadius: BorderRadius.circular(8),
                                                ),
                                                child: const Icon(Icons.info_outline_rounded, size: 16, color: Color(0xFF00A676)),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              }),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),

                // 📱 Responsive Pagination Footer
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Obx(() {
                    final int totalEntries = controller.totalEntries;
                    final int startIndex = controller.startIndex;
                    final int endIndex = controller.endIndex;
                    final int totalPages = controller.totalPages;
                    final int currentPage = controller.currentPage.value;
                    final bool isAllSelected = controller.rowsPerPage.value == -1;
                    final List<int> visiblePages = controller.visiblePageNumbers;

                    final int startMsg = totalEntries == 0 ? 0 : startIndex + 1;

                    return Flex(
                      direction: isMobile ? Axis.vertical : Axis.horizontal,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Showing $startMsg to $endIndex of $totalEntries entries",
                          style: const TextStyle(color: AppColors.slate600, fontSize: 13),
                        ),
                        if (isMobile) const SizedBox(height: 12),

                        if (!isAllSelected && totalPages > 1)
                          isMobile
                          // 📱 Mobile Specific Compact Pagination (Prev [Page 1 of 5] Next)
                              ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              OutlinedButton(
                                onPressed: currentPage > 1 ? () => controller.currentPage.value-- : null,
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: const Text("Previous", style: TextStyle(fontSize: 12)),
                              ),
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: AppColors.slate100,
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  "$currentPage / $totalPages",
                                  style: const TextStyle(color: AppColors.slate800, fontWeight: FontWeight.bold, fontSize: 12),
                                ),
                              ),
                              const SizedBox(width: 8),
                              OutlinedButton(
                                onPressed: currentPage < totalPages ? () => controller.currentPage.value++ : null,
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: const Text("Next", style: TextStyle(fontSize: 12)),
                              ),
                            ],
                          )
                          // 💻 Desktop Sliding Number Pagination (Previous 1 2 3 ... Next)
                              : Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              OutlinedButton(
                                onPressed: currentPage > 1 ? () => controller.currentPage.value-- : null,
                                style: OutlinedButton.styleFrom(
                                  shape: const StadiumBorder(),
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                ),
                                child: const Text("Previous"),
                              ),
                              const SizedBox(width: 6),

                              ...visiblePages.map((page) {
                                final bool isSelected = page == currentPage;
                                return Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 3.0),
                                  child: InkWell(
                                    onTap: () => controller.currentPage.value = page,
                                    borderRadius: BorderRadius.circular(8),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: isSelected ? AppColors.blue600 : Colors.transparent,
                                        borderRadius: BorderRadius.circular(8),
                                        border: isSelected ? null : Border.all(color: AppColors.slate300),
                                      ),
                                      child: Text(
                                        "$page",
                                        style: TextStyle(
                                          color: isSelected ? Colors.white : AppColors.slate800,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }),

                              if (visiblePages.isNotEmpty && visiblePages.last < totalPages) ...[
                                const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 4.0),
                                  child: Text("...", style: TextStyle(color: AppColors.slate600, fontWeight: FontWeight.bold)),
                                ),
                              ],

                              const SizedBox(width: 6),

                              OutlinedButton(
                                onPressed: currentPage < totalPages ? () => controller.currentPage.value++ : null,
                                style: OutlinedButton.styleFrom(
                                  shape: const StadiumBorder(),
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                ),
                                child: const Text("Next"),
                              ),
                            ],
                          ),
                      ],
                    );
                  }),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}