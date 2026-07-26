import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../model/user_model.dart';
import '../../utils/app_toast.dart';
class UserController extends GetxController {
  // Observables
  var rowsPerPage = 10.obs;
  var currentPage = 1.obs;
  var searchQuery = ''.obs;

  final searchController = TextEditingController();
  var userList = <UserModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
  }

  @override
  void onClose() {
    searchController.dispose();
    super.onClose();
  }

  // Dummy Data Load
  void fetchUsers() {
    userList.assignAll(
      List.generate(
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
      ),
    );
  }

  // Filtered List based on Search
  List<UserModel> get filteredList {
    if (searchQuery.value.trim().isEmpty) return userList;
    final query = searchQuery.value.toLowerCase();
    return userList.where((item) {
      return item.name.toLowerCase().contains(query) ||
          item.id.toLowerCase().contains(query) ||
          item.phone.toLowerCase().contains(query);
    }).toList();
  }

  // Paginated List Calculation
  List<UserModel> get paginatedList {
    final list = filteredList;
    final int total = list.length;
    final bool isAll = rowsPerPage.value == -1;

    final int start = isAll ? 0 : (currentPage.value - 1) * rowsPerPage.value;
    int end = isAll ? total : start + rowsPerPage.value;
    if (end > total) end = total;

    if (start >= total) return [];
    return list.sublist(start, end);
  }

  int get totalEntries => filteredList.length;

  int get totalPages {
    if (rowsPerPage.value == -1 || totalEntries == 0) return 1;
    return (totalEntries / rowsPerPage.value).ceil();
  }

  int get startIndex => rowsPerPage.value == -1 ? 0 : (currentPage.value - 1) * rowsPerPage.value;

  int get endIndex {
    if (rowsPerPage.value == -1) return totalEntries;
    int end = startIndex + rowsPerPage.value;
    return end > totalEntries ? totalEntries : end;
  }

  // Dynamic Sliding Page Numbers
  List<int> get visiblePageNumbers {
    int total = totalPages;
    int current = currentPage.value;

    if (total <= 5) {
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

  // Lock / Unlock Action
  void toggleUserLock(UserModel user) {
    int index = userList.indexWhere((u) => u.id == user.id);
    if (index != -1) {
      final bool newStatus = !user.isActive;
      userList[index] = user.copyWith(isActive: newStatus);

      if (!newStatus) {
        AppToast.showSuccess(
          title: "User Locked",
          message: "${user.name} has been locked successfully!",
        );
      } else {
        AppToast.showSuccess(
          title: "User Unlocked",
          message: "${user.name} has been unlocked successfully!",
        );
      }
    }
  }
  void approveKyc(UserModel user) {
    int index = userList.indexWhere((u) => u.id == user.id);
    if (index != -1) {
      userList[index] = user.copyWith(kycStatus: 'APPROVED');

      AppToast.showSuccess(
        title: "KYC Approved",
        message: "${user.name}'s KYC has been successfully approved!",
      );
    }
  }
  void rejectKyc(UserModel user) {
    int index = userList.indexWhere((u) => u.id == user.id);
    if (index != -1) {
      userList[index] = user.copyWith(kycStatus: 'NOT_SUBMITTED');

      AppToast.showError(
        title: "KYC Rejected",
        message: "${user.name}'s KYC documents were rejected.",
      );
    }
  }
}