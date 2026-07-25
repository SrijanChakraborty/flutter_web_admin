import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/sub_admin_controller/sub_admin_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/responsive/AppResponsive.dart';
import '../../core/routes/app_routes.dart';
import '../../utils/app_toast.dart';
import '../../widget/admin_shell.dart';

class SubAdminScreen extends StatelessWidget {
  const SubAdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AdminShell(child: _SubAdminBody());
  }
}

class _SubAdminBody extends StatefulWidget {
  const _SubAdminBody();

  @override
  State<_SubAdminBody> createState() => _SubAdminBodyState();
}

class _SubAdminBodyState extends State<_SubAdminBody> {
  final SubAdminController controller = Get.put(SubAdminController());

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
                'Sub Admin',
                style: TextStyle(
                  fontSize: isMobile ? 18 : 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.slate900,
                ),
              ),
              if (!isMobile)
                const Text(
                  'Home / Users Management / Sub Admin',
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
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Sub Admin List",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.slate800,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: () {
                          Get.toNamed(RouteNames.addSubAdmin);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.blue600,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 12,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        icon: const Icon(
                          Icons.add_circle_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                        label: const Text(
                          "Add Sub Admin",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, color: AppColors.slate200),

                // Search & Entries Control Bar
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Flex(
                    direction: isMobile ? Axis.vertical : Axis.horizontal,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Obx(() {
                        const int allValue = -1;
                        final List<DropdownMenuItem<int>> dropdownItems = const [
                          DropdownMenuItem<int>(value: 10, child: Text("10")),
                          DropdownMenuItem<int>(value: 25, child: Text("25")),
                          DropdownMenuItem<int>(value: 50, child: Text("50")),
                          DropdownMenuItem<int>(value: allValue, child: Text("All")),
                        ];
                        final int currentValue = controller.rowsPerPage.value;

                        return Row(
                          children: [
                            const Text(
                              "Show ",
                              style: TextStyle(color: AppColors.slate600, fontSize: 13),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.slate300),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<int>(
                                  value: dropdownItems.any((e) => e.value == currentValue)
                                      ? currentValue
                                      : allValue,
                                  items: dropdownItems,
                                  onChanged: (value) {
                                    if (value == null) return;
                                    if (value == allValue) {
                                      controller.setRowsPerPage(-1);
                                    } else {
                                      controller.setRowsPerPage(value);
                                    }
                                  },
                                ),
                              ),
                            ),
                            const Text(
                              " entries",
                              style: TextStyle(
                                color: AppColors.slate600,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        );
                      }),
                      if (isMobile) const SizedBox(height: 12),
                      SizedBox(
                        width: isMobile ? double.infinity : 260,
                        height: 38,
                        child: TextField(
                          controller: controller.searchController,
                          onChanged: (val) => controller.setSearchQuery(val),
                          decoration: InputDecoration(
                            hintText: "Search Name / ID...",
                            prefixIcon: const Icon(
                              Icons.search_rounded,
                              size: 18,
                              color: AppColors.slate400,
                            ),
                            contentPadding: EdgeInsets.zero,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // 🔹 TABLE SECTION — এখানেই আসল ফিক্স
                Obx(() {
                  final paginatedList = controller.paginatedList;
                  final bool isAllSelected = controller.rowsPerPage.value == -1;
                  final int startIndex = isAllSelected
                      ? 0
                      : (controller.currentPage.value - 1) * controller.rowsPerPage.value;

                  Widget buildSortableHeader({
                    required String label,
                    required int columnIndex,
                  }) {
                    final bool isSelected = controller.sortColumnIndex.value == columnIndex;
                    return Text(
                      label.toUpperCase(),
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: isSelected ? const Color(0xFF2563EB) : const Color(0xFF475569),
                        fontSize: 12,
                        letterSpacing: 0.5,
                      ),
                    );
                  }

                  Widget buildActionButton({
                    required IconData icon,
                    required Color color,
                    required Color bgColor,
                    required String tooltip,
                    required VoidCallback onTap,
                  }) {
                    return Tooltip(
                      message: tooltip,
                      child: InkWell(
                        onTap: onTap,
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: bgColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(icon, size: 16, color: color),
                        ),
                      ),
                    );
                  }

                  // 🔹 কলাম লিস্ট — সবসময় দরকার, data থাকুক বা না থাকুক
                  final columns = [
                    const DataColumn(
                      label: Text(
                        "#",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF475569),
                          fontSize: 12,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    DataColumn(
                      label: buildSortableHeader(label: "Name", columnIndex: 1),
                      onSort: (index, asc) => controller.sortData(index, asc),
                    ),
                    DataColumn(
                      label: buildSortableHeader(label: "Email", columnIndex: 2),
                      onSort: (index, asc) => controller.sortData(index, asc),
                    ),
                    DataColumn(
                      label: buildSortableHeader(label: "Role", columnIndex: 3),
                      onSort: (index, asc) => controller.sortData(index, asc),
                    ),
                    const DataColumn(
                      label: Text(
                        "ADMIN TYPE",
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF475569),
                          fontSize: 12,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const DataColumn(
                      label: Text("STATUS", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                    ),
                    const DataColumn(
                      label: Text("AVATAR", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                    ),
                    const DataColumn(
                      label: Text("ACTIONS", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
                    ),
                  ];

                  // 🔹 rows — data থাকলে map হবে, না থাকলে খালি লিস্ট
                  final rows = paginatedList.isEmpty
                      ? <DataRow>[]
                      : List.generate(paginatedList.length, (index) {
                    final item = paginatedList[index];
                    return DataRow(
                      cells: [
                        DataCell(Text("${startIndex + index + 1}")),
                        DataCell(Text(item.name, style: const TextStyle(fontWeight: FontWeight.w600))),
                        DataCell(Text(item.email)),
                        DataCell(Text(item.role)),
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF1F5F9),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              item.role.replaceAll('_', ' ').toUpperCase(),
                              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: item.isActive ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              item.isActive ? "Active" : "Inactive",
                              style: TextStyle(
                                color: item.isActive ? const Color(0xFF15803D) : const Color(0xFFB91C1C),
                                fontWeight: FontWeight.w600,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                        DataCell(
                          Container(
                            width: 36,
                            height: 36,
                            decoration: const BoxDecoration(color: Color(0xFFE0F2FE), shape: BoxShape.circle),
                            child: const Icon(Icons.person_rounded, color: Color(0xFF0284C7), size: 20),
                          ),
                        ),
                        DataCell(
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              buildActionButton(
                                icon: Icons.lock_open_rounded,
                                color: const Color(0xFF0D9488),
                                bgColor: const Color(0xFFCCFBF1),
                                tooltip: "Unlock",
                                onTap: () {},
                              ),
                              const SizedBox(width: 6),
                              buildActionButton(
                                icon: Icons.edit_rounded,
                                color: const Color(0xFF2563EB),
                                bgColor: const Color(0xFFDBEAFE),
                                tooltip: "Edit",
                                onTap: () {},
                              ),
                              const SizedBox(width: 6),
                              buildActionButton(
                                icon: Icons.info_outline_rounded,
                                color: const Color(0xFF16A34A),
                                bgColor: const Color(0xFFDCFCE7),
                                tooltip: "Details",
                                onTap: () {},
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  });

                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: LayoutBuilder(
                      builder: (context, cardConstraints) {
                        return Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFE2E8F0)),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            // 🔹 এখন Column-এর ভেতরে: উপরে হেডারসহ টেবিল, নিচে (data না থাকলে) empty state
                            child: Column(
                              children: [
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: ConstrainedBox(
                                    constraints: BoxConstraints(
                                      minWidth: isMobile ? 750 : cardConstraints.maxWidth,
                                    ),
                                    child: DataTable(
                                      headingRowHeight: 48,
                                      dataRowMaxHeight: 64,
                                      dataRowMinHeight: 56,
                                      horizontalMargin: 20,
                                      columnSpacing: 24,
                                      headingRowColor: WidgetStateProperty.all(const Color(0xFFF8FAFC)),
                                      sortColumnIndex: controller.sortColumnIndex.value,
                                      sortAscending: controller.isAscending.value,
                                      columns: columns,
                                      rows: rows, // 🔹 খালি হলে শুধু header দেখাবে, কোনো data row থাকবে না
                                    ),
                                  ),
                                ),

                                // 🔹 data না থাকলে হেডারের ঠিক নিচে এই empty state দেখাবে
                                if (paginatedList.isEmpty)
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 20),
                                    alignment: Alignment.center,
                                    child: const Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(Icons.search_off_rounded, size: 56, color: Color(0xFF94A3B8)),
                                        SizedBox(height: 12),
                                        Text(
                                          "No Sub Admin found!",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF475569),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }),

                // Pagination Footer
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Obx(() {
                    final int total = controller.totalEntries;
                    final bool isAllSelected = controller.rowsPerPage.value == -1;

                    final int start = total == 0
                        ? 0
                        : (isAllSelected
                        ? 1
                        : ((controller.currentPage.value - 1) * controller.rowsPerPage.value) + 1);

                    int end = isAllSelected
                        ? total
                        : controller.currentPage.value * controller.rowsPerPage.value;

                    if (end > total) end = total;

                    final int totalPages = controller.totalPages;
                    final int currentPage = controller.currentPage.value;
                    final List<int> visiblePages = controller.visiblePageNumbers;

                    return Flex(
                      direction: isMobile ? Axis.vertical : Axis.horizontal,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Showing $start to $end of $total entries",
                          style: const TextStyle(color: AppColors.slate600, fontSize: 13),
                        ),
                        if (isMobile) const SizedBox(height: 12),
                        if (!isAllSelected && totalPages > 1)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              OutlinedButton(
                                onPressed: currentPage > 1 ? () => controller.previousPage() : null,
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
                                    onTap: () {
                                      controller.currentPage.value = page;
                                    },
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
                                  child: Text(
                                    "...",
                                    style: TextStyle(color: AppColors.slate600, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                              const SizedBox(width: 6),
                              OutlinedButton(
                                onPressed: currentPage < totalPages ? () => controller.nextPage() : null,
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
          ),
        ],
      ),
    );
  }
}

// 🔹 Custom Text Input Field with Validation Red Border
Widget _buildValidatedInputField({
  required TextEditingController controller,
  required String label,
  required String hint,
  required IconData icon,
  required String? Function(String?) validator,
  bool isPassword = false,
  TextInputType keyboardType = TextInputType.text,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.slate800),
      ),
      const SizedBox(height: 6),
      TextFormField(
        controller: controller,
        obscureText: isPassword,
        keyboardType: keyboardType,
        style: const TextStyle(fontSize: 13, color: AppColors.slate900),
        validator: validator,
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: AppColors.slate400, fontSize: 13),
          prefixIcon: Icon(icon, size: 18, color: AppColors.slate400),
          contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
          filled: true,
          fillColor: Colors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.slate300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.blue600, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.red, width: 1.5),
          ),
          errorStyle: const TextStyle(color: Colors.redAccent, fontSize: 11, height: 1.2),
        ),
      ),
    ],
  );
}

// 🔹 Custom Role Dropdown Field
Widget _buildRoleDropdownField({
  required String? selectedRole,
  required Function(String?) onChanged,
  required String? Function(String?) validator,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text("Role", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.slate800)),
      const SizedBox(height: 6),
      DropdownButtonFormField<String>(
        value: selectedRole,
        validator: validator,
        onChanged: onChanged,
        style: const TextStyle(fontSize: 13, color: AppColors.slate900),
        decoration: InputDecoration(
          hintText: "Select Role",
          hintStyle: const TextStyle(color: AppColors.slate400, fontSize: 13),
          prefixIcon: const Icon(Icons.admin_panel_settings_outlined, size: 18, color: AppColors.slate400),
          contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
          filled: true,
          fillColor: Colors.white,
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.slate300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: AppColors.blue600, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.redAccent, width: 1.2),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.red, width: 1.5),
          ),
          errorStyle: const TextStyle(color: Colors.redAccent, fontSize: 11, height: 1.2),
        ),
        items: const [
          DropdownMenuItem(value: "SUB_ADMIN", child: Text("Sub Admin")),
          DropdownMenuItem(value: "MANAGER", child: Text("Manager")),
          DropdownMenuItem(value: "EDITOR", child: Text("Editor")),
        ],
      ),
    ],
  );
}