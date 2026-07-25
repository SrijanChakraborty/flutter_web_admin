import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../core/constants/app_colors.dart';
import '../../core/responsive/AppResponsive.dart';
import '../../core/routes/app_routes.dart';
import '../../model/user_model.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  int _rowsPerPage = 10;
  int _currentPage = 1;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  late List<UserModel> _userList;

  @override
  void initState() {
    super.initState();
    // Dummy Data for Users
    _userList = List.generate(
      50,
          (index) => UserModel(
        id: "USR20${100 + index}",
        name: "Customer ${index + 1}",
        email: "customer${index + 1}@gmail.com",
        phone: "018${10000000 + index}",
        password: "123",
        role: "VEHICLE_OWNER",
        isActive: index % 2 == 0,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = AppResponsive.isMobile(context);

    // Filter Logic
    final filteredList = _userList.where((item) {
      final query = _searchQuery.toLowerCase();
      return item.name.toLowerCase().contains(query) ||
          item.id.toLowerCase().contains(query);
    }).toList();

    // Pagination
    final int totalEntries = filteredList.length;
    final int startIndex = (_currentPage - 1) * _rowsPerPage;
    int endIndex = startIndex + _rowsPerPage;
    if (endIndex > totalEntries) endIndex = totalEntries;

    final paginatedList = (startIndex < totalEntries)
        ? filteredList.sublist(startIndex, endIndex)
        : <UserModel>[];

    final int totalPages = (totalEntries / _rowsPerPage).ceil();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('User Management', style: TextStyle(fontSize: isMobile ? 18 : 22, fontWeight: FontWeight.bold, color: AppColors.slate900)),
              if (!isMobile) const Text('Home / User Management / Users', style: TextStyle(color: AppColors.slate500, fontSize: 13)),
            ],
          ),
          const SizedBox(height: 20),

          // Main Card
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.slate200),
              boxShadow: [BoxShadow(color: AppColors.slate900.withOpacity(0.04), blurRadius: 16, offset: const Offset(0, 4))],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Add User Button (Redirects to New Page)
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Get.toNamed(RouteNames.addUser);
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.blue600, padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12)),
                    icon: const Icon(Icons.person_add_rounded, color: Colors.white, size: 20),
                    label: const Text("Add User", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
                const Divider(height: 1, color: AppColors.slate200),

                // Controls
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Flex(
                    direction: isMobile ? Axis.vertical : Axis.horizontal,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Text("Show ", style: TextStyle(color: AppColors.slate600, fontSize: 13)),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            decoration: BoxDecoration(border: Border.all(color: AppColors.slate300), borderRadius: BorderRadius.circular(6)),
                            child: DropdownButton<int>(
                              value: _rowsPerPage,
                              underline: const SizedBox(),
                              items: [10, 25, 50, _userList.length].map((int val) {
                                return DropdownMenuItem<int>(value: val, child: Text(val == _userList.length ? "All" : "$val"));
                              }).toList(),
                              onChanged: (newVal) {
                                if (newVal != null) {
                                  setState(() {
                                    _rowsPerPage = newVal;
                                    _currentPage = 1;
                                  });
                                }
                              },
                            ),
                          ),
                          const Text(" entries", style: TextStyle(color: AppColors.slate600, fontSize: 13)),
                        ],
                      ),
                      if (isMobile) const SizedBox(height: 12),
                      SizedBox(
                        width: isMobile ? double.infinity : 260,
                        height: 38,
                        child: TextField(
                          controller: _searchController,
                          onChanged: (value) => setState(() { _searchQuery = value; _currentPage = 1; }),
                          decoration: InputDecoration(
                            hintText: "Search Name / User ID...",
                            prefixIcon: const Icon(Icons.search_rounded, size: 18, color: AppColors.slate400),
                            contentPadding: EdgeInsets.zero,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
                          ),
                        ),
                      )
                    ],
                  ),
                ),

                // Data Table
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: DataTable(
                    columns: const [
                      DataColumn(label: Text("#", style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text("User ID", style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text("Name", style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text("Phone No.", style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text("KYC Status", style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text("Status", style: TextStyle(fontWeight: FontWeight.bold))),
                      DataColumn(label: Text("Actions", style: TextStyle(fontWeight: FontWeight.bold))),
                    ],
                    rows: List.generate(paginatedList.length, (index) {
                      final item = paginatedList[index];
                      return DataRow(cells: [
                        DataCell(Text("${startIndex + index + 1}")),
                        DataCell(Text(item.id, style: const TextStyle(fontWeight: FontWeight.bold))),
                        DataCell(Text(item.name)),
                        DataCell(Text(item.phone)),
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: Colors.amber.withOpacity(0.15), borderRadius: BorderRadius.circular(4)),
                            child: const Text("Not Submitted", style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 12)),
                          ),
                        ),
                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: item.isActive ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1), borderRadius: BorderRadius.circular(4)),
                            child: Text(item.isActive ? "Active" : "Inactive", style: TextStyle(color: item.isActive ? Colors.green : Colors.red, fontWeight: FontWeight.bold, fontSize: 12)),
                          ),
                        ),
                        DataCell(Row(
                          children: [
                            IconButton(icon: const Icon(Icons.visibility_outlined, size: 18, color: AppColors.blue600), onPressed: () {}),
                            IconButton(icon: const Icon(Icons.lock_outline_rounded, size: 18, color: Colors.orange), onPressed: () {}),
                          ],
                        )),
                      ]);
                    }),
                  ),
                ),

                // Pagination Footer
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Flex(
                    direction: isMobile ? Axis.vertical : Axis.horizontal,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(totalEntries == 0 ? "Showing 0 to 0 of 0 entries" : "Showing ${startIndex + 1} to $endIndex of $totalEntries entries", style: const TextStyle(color: AppColors.slate600, fontSize: 13)),
                      if (isMobile) const SizedBox(height: 12),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          OutlinedButton(onPressed: _currentPage > 1 ? () => setState(() => _currentPage--) : null, child: const Text("Previous")),
                          const SizedBox(width: 8),
                          Container(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8), decoration: BoxDecoration(color: AppColors.blue600, borderRadius: BorderRadius.circular(6)), child: Text("$_currentPage", style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                          const SizedBox(width: 8),
                          OutlinedButton(onPressed: _currentPage < totalPages ? () => setState(() => _currentPage++) : null, child: const Text("Next")),
                        ],
                      ),
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}