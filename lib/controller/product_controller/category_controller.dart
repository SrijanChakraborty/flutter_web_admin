import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../model/category_model.dart';
import '../../utils/app_toast.dart';

class CategoryController extends GetxController {
  final TextEditingController searchController = TextEditingController();

  final RxList<CategoryModel> allCategories = <CategoryModel>[].obs;
  final RxString searchQuery = ''.obs;
  final RxInt rowsPerPage = 10.obs;
  final RxInt currentPage = 1.obs;

  final RxInt sortColumnIndex = 1.obs;
  final RxBool isAscending = true.obs;

  @override
  void onInit() {
    super.onInit();
    _loadDummyCategories();
  }

  void _loadDummyCategories() {
    allCategories.assignAll([
      CategoryModel(id: "CAT101", name: "Electronics", description: "Gadgets, Mobiles, & Laptops"),
      CategoryModel(id: "CAT102", name: "Fashion", description: "Men & Women Apparel"),
      CategoryModel(id: "CAT103", name: "Home Appliances", description: "Kitchen & Living Accessories"),
      CategoryModel(id: "CAT104", name: "Footwear", description: "Shoes, Sneakers & Sandals"),
      CategoryModel(id: "CAT105", name: "Beauty & Care", description: "Skincare, Makeup & Personal Care"),
      CategoryModel(id: "CAT106", name: "Sports & Fitness", description: "Gym equipment & sportswear"),
      CategoryModel(id: "CAT107", name: "Books & Stationery", description: "Educational books and supplies"),
      CategoryModel(id: "CAT108", name: "Toys & Baby Items", description: "Kids toys & baby clothing"),
      CategoryModel(id: "CAT109", name: "Groceries", description: "Daily essentials and food items"),
      CategoryModel(id: "CAT110", name: "Jewelry & Watches", description: "Ornaments and smart watches"),
    ]);
  }

  // Filtered List based ONLY on Category Name
  List<CategoryModel> get filteredCategories {
    if (searchQuery.value.trim().isEmpty) {
      return allCategories;
    }
    final q = searchQuery.value.toLowerCase().trim();
    return allCategories.where((category) {
      return category.name.toLowerCase().contains(q);
    }).toList();
  }

  // Sort Logic
  void sortData(int columnIndex, bool ascending) {
    sortColumnIndex.value = columnIndex;
    isAscending.value = ascending;

    allCategories.sort((a, b) {
      int comparison = 0;
      switch (columnIndex) {
        case 1: // Category Name
          comparison = a.name.compareTo(b.name);
          break;
        default:
          comparison = a.id.compareTo(b.id);
      }
      return ascending ? comparison : -comparison;
    });
  }

  // Paginated List
  List<CategoryModel> get paginatedList {
    final list = filteredCategories;
    if (rowsPerPage.value == -1) return list;

    final start = (currentPage.value - 1) * rowsPerPage.value;
    if (start >= list.length) return [];

    final end = start + rowsPerPage.value;
    return list.sublist(start, end > list.length ? list.length : end);
  }

  int get totalEntries => filteredCategories.length;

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

  // Toggle Block/Unblock with AppToast Notification
  void toggleCategoryBlock(CategoryModel category) {
    final index = allCategories.indexWhere((c) => c.id == category.id);
    if (index != -1) {
      final bool newStatus = !allCategories[index].isActive;

      allCategories[index] = allCategories[index].copyWith(
        isActive: newStatus,
      );
      allCategories.refresh();

      if (newStatus) {
        AppToast.showSuccess(
          title: "Category Activated",
          message: "${category.name} category has been activated.",
        );
      } else {
        AppToast.showError(
          title: "Category Blocked",
          message: "${category.name} category has been blocked.",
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