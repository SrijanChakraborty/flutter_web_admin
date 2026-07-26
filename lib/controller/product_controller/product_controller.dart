import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../model/product_model.dart';
import '../../utils/app_toast.dart';

class ProductController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  final RxList<ProductModel> allProducts = <ProductModel>[].obs;
  final RxString searchQuery = ''.obs;
  final RxInt rowsPerPage = 10.obs;
  final RxInt currentPage = 1.obs;

  final RxInt sortColumnIndex = 1.obs;
  final RxBool isAscending = true.obs;

  @override
  void onInit() {
    super.onInit();
    _loadDummyProducts();
  }

  void _loadDummyProducts() {
    allProducts.assignAll(
      List.generate(
        25,
            (index) => ProductModel(
          id: "PRD${20100 + index}",
          name: "Product ${index + 1}",
          category: index % 2 == 0 ? "Electronics" : "Fashion",
          productType: index % 2 == 0 ? "Digital / Gadget" : "Physical Goods",
          price: (index + 1) * 120.0,
          imageUrl: "https://picsum.photos/seed/product_$index/100/100",
          isActive: index % 3 != 0,
        ),
      ),
    );
  }

  // Filtered List based ONLY on Product Name
  List<ProductModel> get filteredProducts {
    if (searchQuery.value.trim().isEmpty) {
      return allProducts;
    }
    final q = searchQuery.value.toLowerCase().trim();
    return allProducts.where((product) {
      return product.name.toLowerCase().contains(q);
    }).toList();
  }

  // Sort Logic
  void sortData(int columnIndex, bool ascending) {
    sortColumnIndex.value = columnIndex;
    isAscending.value = ascending;

    allProducts.sort((a, b) {
      int comparison = 0;
      switch (columnIndex) {
        case 1: // Name
          comparison = a.name.compareTo(b.name);
          break;
        case 3: // Price
          comparison = a.price.compareTo(b.price);
          break;
        default:
          comparison = a.id.compareTo(b.id);
      }
      return ascending ? comparison : -comparison;
    });
  }

  // Paginated List
  List<ProductModel> get paginatedList {
    final list = filteredProducts;
    if (rowsPerPage.value == -1) return list;

    final start = (currentPage.value - 1) * rowsPerPage.value;
    if (start >= list.length) return [];

    final end = start + rowsPerPage.value;
    return list.sublist(start, end > list.length ? list.length : end);
  }

  int get totalEntries => filteredProducts.length;

  int get totalPages {
    if (rowsPerPage.value == -1 || totalEntries == 0) return 1;
    return (totalEntries / rowsPerPage.value).ceil();
  }

  int get startIndex => (currentPage.value - 1) * (rowsPerPage.value == -1 ? totalEntries : rowsPerPage.value);

  int get endIndex {
    if (rowsPerPage.value == -1) return totalEntries;
    final end = currentPage.value * rowsPerPage.value;
    return end > totalEntries ? totalEntries : end;
  }

  List<int> get visiblePageNumbers {
    final List<int> pages = [];
    final int total = totalPages;
    final int current = currentPage.value;

    for (int i = 1; i <= total; i++) {
      if (i == 1 || i == total || (i >= current - 1 && i <= current + 1)) {
        pages.add(i);
      }
    }
    return pages;
  }

  // 🔹 Toggle Block/Unblock with AppToast Notification
  void toggleProductBlock(ProductModel product) {
    final index = allProducts.indexWhere((p) => p.id == product.id);
    if (index != -1) {
      final bool newStatus = !allProducts[index].isActive;

      allProducts[index] = allProducts[index].copyWith(
        isActive: newStatus,
      );
      allProducts.refresh();

      // 🔹 Custom AppToast Triggers
      if (newStatus) {
        AppToast.showSuccess(
          title: "Product Unblocked",
          message: "${product.name} has been successfully activated.",
        );
      } else {
        AppToast.showError(
          title: "Product Blocked",
          message: "${product.name} has been blocked successfully.",
        );
      }
    }
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}