import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../model/user_model.dart';
import '../../utils/app_toast.dart';

class SubAdminController extends GetxController {
  // Master List
  final RxList<UserModel> subAdminList = <UserModel>[].obs;

  // Filter & Pagination Reactive States
  final RxInt rowsPerPage = 10.obs;
  final RxInt currentPage = 1.obs;
  final RxString searchQuery = ''.obs;
  var sortColumnIndex = 1.obs;
  var isAscending = true.obs;

  final TextEditingController searchController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    loadSubAdminData();
  }

  void loadSubAdminData() {
    subAdminList.value = List.generate(
      25,
          (index) => UserModel(
        id: "SA10${100 + index}",
        name: "Sub Admin ${index + 1}",
        email: "subadmin${index + 1}@company.com",
        phone: "017${10000000 + index}",
        password: "123",
        role: "SUB ADMIN",
        isActive: index % 3 != 0,
      ),
    );
  }

  // 🔹 User / Sub Admin Lock/Unlock Logic Added
  void toggleSubAdminLock(UserModel item) {
    final int index = subAdminList.indexWhere((u) => u.id == item.id);
    if (index != -1) {
      final bool newStatus = !item.isActive;
      subAdminList[index] = item.copyWith(isActive: newStatus);

      if (!newStatus) {
        AppToast.showSuccess(
          title: "Sub Admin Locked",
          message: "${item.name} has been locked successfully!",
        );
      } else {
        AppToast.showSuccess(
          title: "Sub Admin Unlocked",
          message: "${item.name} has been unlocked successfully!",
        );
      }
    }
  }

  // Get Filtered & Sorted List dynamically
  List<UserModel> get filteredList {
    List<UserModel> list = subAdminList;

    // Search Filter
    if (searchQuery.isNotEmpty) {
      final query = searchQuery.value.toLowerCase();
      list = list.where((item) {
        return item.name.toLowerCase().contains(query) ||
            item.id.toLowerCase().contains(query) ||
            item.email.toLowerCase().contains(query);
      }).toList();
    } else {
      list = List.from(list);
    }

    // Apply Sorting logic
    list.sort((a, b) {
      int comparison = 0;
      switch (sortColumnIndex.value) {
        case 0:
          comparison = a.id.compareTo(b.id);
          break;
        case 1:
          comparison = a.name.toLowerCase().compareTo(b.name.toLowerCase());
          break;
        case 2:
          comparison = a.email.toLowerCase().compareTo(b.email.toLowerCase());
          break;
        case 3:
        case 4:
          comparison = a.role.toLowerCase().compareTo(b.role.toLowerCase());
          break;
        default:
          comparison = 0;
      }
      return isAscending.value ? comparison : -comparison;
    });

    return list;
  }

  // Get Paginated List based on rowsPerPage and currentPage
  List<UserModel> get paginatedList {
    final list = filteredList;

    if (rowsPerPage.value == -1) {
      return list;
    }

    final start = (currentPage.value - 1) * rowsPerPage.value;

    if (start >= list.length) {
      return [];
    }

    final end = (start + rowsPerPage.value).clamp(0, list.length);

    return list.sublist(start, end);
  }

  int get totalEntries => filteredList.length;

  int get totalPages {
    if (rowsPerPage.value == -1 || filteredList.isEmpty) {
      return 1;
    }
    return (filteredList.length / rowsPerPage.value).ceil();
  }

  void setSearchQuery(String query) {
    searchQuery.value = query;
    currentPage.value = 1;
  }

  void setRowsPerPage(int value) {
    rowsPerPage.value = value;
    currentPage.value = 1;
  }

  void nextPage() {
    if (currentPage.value < totalPages) currentPage.value++;
  }

  void previousPage() {
    if (currentPage.value > 1) currentPage.value--;
  }

  List<int> get visiblePageNumbers {
    int total = totalPages;
    int current = currentPage.value;

    if (total <= 3) {
      return List.generate(total, (index) => index + 1);
    }
    int start = current - 2;
    if (start < 1) start = 1;

    int end = start + 4;
    if (end > total) {
      end = total;
      start = end - 4;
    }

    return List.generate(end - start + 1, (index) => start + index);
  }

  void sortData(int columnIndex, bool ascending) {
    if (sortColumnIndex.value == columnIndex) {
      isAscending.value = !isAscending.value;
    } else {
      sortColumnIndex.value = columnIndex;
      isAscending.value = true;
    }
    subAdminList.refresh();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }
}