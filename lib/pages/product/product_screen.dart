import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/product_controller/product_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/responsive/AppResponsive.dart';
import '../../model/product_model.dart';
import '../../widget/admin_shell.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AdminShell(child: _ProductBody());
  }
}

class _ProductBody extends StatefulWidget {
  const _ProductBody();

  @override
  State<_ProductBody> createState() => _ProductBodyState();
}

class _ProductBodyState extends State<_ProductBody> {
  late final ProductController controller;

  @override
  void initState() {
    super.initState();
    if (!Get.isRegistered<ProductController>()) {
      controller = Get.put(ProductController(), permanent: true);
    } else {
      controller = Get.find<ProductController>();
    }
  }

  // 🔹 Product Details View Dialog
  void _showProductDetailsDialog(BuildContext context, ProductModel product) {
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
                  const Text("Product Details", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  IconButton(icon: const Icon(Icons.close_rounded, size: 20), onPressed: () => Navigator.pop(context)),
                ],
              ),
              const Divider(),
              const SizedBox(height: 10),
              Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    product.imageUrl,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => const Icon(Icons.broken_image_rounded, size: 50, color: AppColors.slate400),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _buildDetailRow("Product ID", product.id),
              const SizedBox(height: 8),
              _buildDetailRow("Product Name", product.name),
              const SizedBox(height: 8),
              _buildDetailRow("Category", product.category),
              const SizedBox(height: 8),
              _buildDetailRow("Product Type", product.productType),
              const SizedBox(height: 8),
              // 🔹 ডলার বাদ দেওয়া হয়েছে
              _buildDetailRow("Price", product.price.toStringAsFixed(2)),
              const SizedBox(height: 8),
              _buildDetailRow("Status", product.isActive ? "Active" : "Blocked"),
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

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: AppColors.slate600, fontSize: 13)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: AppColors.slate900)),
      ],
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
                'Products Management',
                style: TextStyle(
                  fontSize: isMobile ? 18 : 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.slate900,
                ),
              ),
              if (!isMobile)
                const Text(
                  'Home / Products Management / Products',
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
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.blue600,
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                    ),
                    icon: const Icon(Icons.add_shopping_cart_rounded, color: Colors.white, size: 20),
                    label: const Text("Add Product", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
                const Divider(height: 1, color: AppColors.slate200),

                // Controls Row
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
                            hintText: "Search Product Name...",
                            prefixIcon: const Icon(Icons.search_rounded, size: 18, color: AppColors.slate400),
                            contentPadding: EdgeInsets.zero,
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
                          ),
                        ),
                      )
                    ],
                  ),
                ),

                // Table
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
                          Text("No Products Found!", style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.slate600)),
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
                        // 🔹 FIX: LayoutBuilder দিয়ে actual available width নেওয়া হচ্ছে,
                        // fixed 290 sidebar offset বাদ দিয়ে — drawer খোলা/বন্ধ
                        // যেকোনো অবস্থায় table পুরো width নেবে।
                        child: LayoutBuilder(
                          builder: (context, tableConstraints) {
                            final double availableWidth = tableConstraints.maxWidth;

                            return SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: ConstrainedBox(
                                constraints: BoxConstraints(
                                  minWidth: isMobile ? 800 : availableWidth,
                                ),
                                child: Theme(
                                  data: Theme.of(context).copyWith(
                                    iconTheme: const IconThemeData(color: Colors.white),
                                  ),
                                  child: DataTable(
                                    headingRowHeight: 48,
                                    dataRowMaxHeight: 56,
                                    dataRowMinHeight: 48,
                                    horizontalMargin: 20,
                                    columnSpacing: 24,
                                    headingRowColor: WidgetStateProperty.all(AppColors.blue600),
                                    sortColumnIndex: controller.sortColumnIndex.value,
                                    sortAscending: controller.isAscending.value,
                                    columns: [
                                      const DataColumn(label: Text("#", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13))),
                                      DataColumn(
                                        label: const Text("PRODUCT ID", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13)),
                                        onSort: (index, asc) => controller.sortData(index, asc),
                                      ),
                                      DataColumn(
                                        label: const Text("NAME", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13)),
                                        onSort: (index, asc) => controller.sortData(index, asc),
                                      ),
                                      const DataColumn(label: Text("IMAGE", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13))),
                                      const DataColumn(label: Text("PRODUCT TYPE", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13))),
                                      DataColumn(
                                        label: const Text("PRICE", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13)),
                                        onSort: (index, asc) => controller.sortData(index, asc),
                                      ),
                                      const DataColumn(label: Text("STATUS", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13))),
                                      const DataColumn(label: Text("ACTIONS", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 13))),
                                    ],
                                    rows: List.generate(paginatedList.length, (index) {
                                      final item = paginatedList[index];
                                      final bool isEven = index % 2 == 0;

                                      return DataRow(
                                        color: WidgetStateProperty.all(isEven ? Colors.white : AppColors.slate50),
                                        cells: [
                                          DataCell(Text("${controller.startIndex + index + 1}", style: const TextStyle(color: AppColors.slate600, fontSize: 13))),
                                          DataCell(Text(item.id, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13))),
                                          DataCell(Text(item.name, style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.slate800, fontSize: 13))),

                                          // Image
                                          DataCell(
                                            Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 4.0),
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.circular(6),
                                                child: Image.network(
                                                  item.imageUrl,
                                                  width: 38,
                                                  height: 38,
                                                  fit: BoxFit.cover,
                                                  loadingBuilder: (context, child, loadingProgress) {
                                                    if (loadingProgress == null) return child;
                                                    return Container(
                                                      width: 38,
                                                      height: 38,
                                                      color: AppColors.slate100,
                                                      child: const Center(child: SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2))),
                                                    );
                                                  },
                                                  errorBuilder: (context, error, stackTrace) {
                                                    return Container(
                                                      width: 38,
                                                      height: 38,
                                                      color: AppColors.slate100,
                                                      child: const Icon(Icons.inventory_2_rounded, size: 20, color: AppColors.slate400),
                                                    );
                                                  },
                                                ),
                                              ),
                                            ),
                                          ),

                                          // Product Type Cell
                                          DataCell(
                                            Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFFF1F5F9),
                                                borderRadius: BorderRadius.circular(4),
                                              ),
                                              child: Text(
                                                item.productType,
                                                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.slate700),
                                              ),
                                            ),
                                          ),

                                          // 🔹 টেবিল থেকে ডলার প্রতীক বাদ দেওয়া হয়েছে
                                          DataCell(Text(item.price.toStringAsFixed(2), style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.slate900, fontSize: 13))),

                                          // Status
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
                                                    item.isActive ? "Active" : "Blocked",
                                                    style: TextStyle(color: item.isActive ? Colors.green : Colors.red, fontWeight: FontWeight.bold, fontSize: 11),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),

                                          // Actions
                                          DataCell(
                                            Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Tooltip(
                                                  message: item.isActive ? "Block Product" : "Unblock Product",
                                                  child: InkWell(
                                                    onTap: () => controller.toggleProductBlock(item),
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
                                                Tooltip(
                                                  message: "Edit Product",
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
                                                Tooltip(
                                                  message: "View Details",
                                                  child: InkWell(
                                                    onTap: () => _showProductDetailsDialog(context, item),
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
                            );
                          },
                        ),
                      ),
                    ),
                  );
                }),

                // Pagination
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
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Showing $startMsg to $endIndex of $totalEntries entries",
                          style: const TextStyle(color: AppColors.slate600, fontSize: 13),
                        ),
                        if (isMobile) const SizedBox(height: 12),

                        if (!isAllSelected && totalPages > 1)
                          isMobile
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