import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/constants/app_colors.dart';
import 'dart:html' as html;

import '../core/responsive/AppResponsive.dart';
import '../core/routes/app_routes.dart';
class AdminShell extends StatefulWidget {
  final Widget child;
  final String pageTitle;

  const AdminShell({
    super.key,
    required this.child,
    this.pageTitle = '',
  });

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  bool _isDrawerOpen = true;
  bool _isFullscreen = false;
  bool _isUserMenuExpanded = false;
  bool _isProductMenuExpanded = false;
  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      html.document.onFullscreenChange.listen((event) {
        if (mounted) {
          setState(() {
            _isFullscreen = html.document.fullscreenElement != null;
          });
        }
      });
    }
    if (Get.currentRoute == RouteNames.users ||
        Get.currentRoute == RouteNames.subAdmin) {
      _isUserMenuExpanded = true;
    }
    if (Get.currentRoute == RouteNames.products ||
        Get.currentRoute == RouteNames.category) {
      _isProductMenuExpanded = true;
    }
  }

  void _toggleFullscreen() {
    if (kIsWeb) {
      if (!_isFullscreen) {
        html.document.documentElement?.requestFullscreen();
        setState(() => _isFullscreen = true);
      } else {
        if (html.document.fullscreenElement != null) {
          html.document.exitFullscreen();
        }
        setState(() => _isFullscreen = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isMobile = AppResponsive.isMobile(context);

    return Scaffold(
      backgroundColor: AppColors.slate100,
      drawer: isMobile
          ? Drawer(
        child: Container(
          color: AppColors.slate900,
          child: _buildSidebarContent(isMobile: true),
        ),
      )
          : null,
      body: Row(
        children: [
          if (!isMobile)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: _isDrawerOpen ? 240 : 70,
              color: AppColors.slate900,
              child: _buildSidebarContent(isMobile: false),
            ),
          Expanded(
            child: Column(
              children: [
                _buildTopNavbar(isMobile),
                // 🔹 এখানে আসল page content বসবে (Dashboard / SubAdmin / User etc.)
                Expanded(child: widget.child),
                _buildFooter(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopNavbar(bool isMobile) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.slate200, width: 1)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool showProfileText = !isMobile && constraints.maxWidth > 260;

          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Builder(
                builder: (context) {
                  return IconButton(
                    icon: Icon(
                      isMobile
                          ? Icons.menu_rounded
                          : (_isDrawerOpen
                          ? Icons.menu_open_rounded
                          : Icons.menu_rounded),
                    ),
                    color: AppColors.slate700,
                    onPressed: () {
                      if (isMobile) {
                        Scaffold.of(context).openDrawer();
                      } else {
                        setState(() => _isDrawerOpen = !_isDrawerOpen);
                      }
                    },
                  );
                },
              ),
              Flexible(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: PopupMenuButton<String>(
                        offset: const Offset(0, 45),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const CircleAvatar(
                              radius: 16,
                              backgroundColor: AppColors.blue600,
                              child: Icon(Icons.person, color: Colors.white, size: 18),
                            ),
                            if (showProfileText) ...[
                              const SizedBox(width: 8),
                              const Flexible(
                                child: Text(
                                  'Super Admin',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: AppColors.slate800,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const Icon(Icons.arrow_drop_down, color: AppColors.slate600),
                            ],
                          ],
                        ),
                        itemBuilder: (context) => [
                          const PopupMenuItem(
                            value: 'profile',
                            child: Row(
                              children: [
                                Icon(Icons.person_outline, size: 18),
                                SizedBox(width: 8),
                                Text('Profile'),
                              ],
                            ),
                          ),
                          PopupMenuItem(
                            value: 'logout',
                            onTap: () => Get.offAllNamed(RouteNames.login),
                            child: const Row(
                              children: [
                                Icon(Icons.logout, size: 18, color: Colors.redAccent),
                                SizedBox(width: 8),
                                Text('Logout', style: TextStyle(color: Colors.redAccent)),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (!isMobile) ...[
                      const SizedBox(width: 8),
                      IconButton(
                        icon: Icon(
                          _isFullscreen
                              ? Icons.fullscreen_exit_rounded
                              : Icons.fullscreen_rounded,
                          size: 24,
                        ),
                        color: AppColors.slate700,
                        onPressed: _toggleFullscreen,
                        tooltip: 'Toggle Fullscreen',
                      ),
                    ],
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      color: Colors.white,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool isCompact = constraints.maxWidth < 300;

          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Copyright © 2026 Admin Portal.',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: AppColors.slate500, fontSize: 11),
                ),
              ),
              if (!isCompact) ...[
                const SizedBox(width: 8),
                const Text(
                  'v3.1.0',
                  style: TextStyle(color: AppColors.slate500, fontSize: 11),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _buildSidebarContent({required bool isMobile}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final bool showText = isMobile || constraints.maxWidth > 150;
        return _buildSidebarBody(showText: showText);
      },
    );
  }

  Widget _buildSidebarBody({required bool showText}) {
    return Column(
      children: [
        Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          color: AppColors.slate950,
          child: Row(
            children: [
              const Icon(Icons.shopping_bag_rounded, color: AppColors.blue500, size: 24),
              if (showText) ...[
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'E-Store Admin',
                    style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            border: Border(bottom: BorderSide(color: AppColors.slate800, width: 1)),
          ),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 16,
                backgroundColor: AppColors.blue600,
                child: Icon(Icons.person, color: Colors.white, size: 18),
              ),
              if (showText) ...[
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Super Admin',
                          style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600)),
                      Text('Online', style: TextStyle(color: Colors.greenAccent, fontSize: 10)),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              children: [
                _buildMenuItem(
                  icon: Icons.dashboard_rounded,
                  title: 'Dashboard',
                  isSelected: Get.currentRoute == RouteNames.dashboard,
                  showText: showText,
                  onTap: () {
                    if (Get.currentRoute != RouteNames.dashboard) {
                      Get.toNamed(RouteNames.dashboard);
                    }
                  },
                ),
                _buildExpandableUserMenu(showText: showText),
                _buildExpandableProductMenu(showText: showText),
                _buildMenuItem(
                  icon: Icons.shopping_cart_rounded,
                  title: 'Orders',
                  isSelected: false,
                  showText: showText,
                  onTap: () {},
                ),
                _buildMenuItem(
                  icon: Icons.analytics_rounded,
                  title: 'Analytics',
                  isSelected: false,
                  showText: showText,
                  onTap: () {},
                ),
                _buildMenuItem(
                  icon: Icons.admin_panel_settings_rounded,
                  title: 'Roles & Permissions',
                  isSelected: false,
                  showText: showText,
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildExpandableUserMenu({required bool showText}) {
    final String currentRoute = Get.currentRoute;
    final bool isSubAdminSelected = currentRoute == RouteNames.subAdmin;
    final bool isUserSelected = currentRoute == RouteNames.users;
    final bool isAnySubSelected = isSubAdminSelected || isUserSelected;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: isAnySubSelected ? AppColors.slate800.withOpacity(0.5) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _isUserMenuExpanded = !_isUserMenuExpanded),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
              child: Row(
                mainAxisAlignment: showText ? MainAxisAlignment.start : MainAxisAlignment.center,
                children: [
                  const Icon(Icons.admin_panel_settings_rounded, color: Colors.white, size: 20),
                  if (showText) ...[
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'User Management',
                        maxLines: 1,
                        overflow: TextOverflow.fade,
                        softWrap: false,
                        style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Icon(
                      _isUserMenuExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                      color: AppColors.slate300,
                      size: 20,
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (_isUserMenuExpanded && showText) ...[
            const SizedBox(height: 4),
            _buildSubMenuItem(
              title: 'Sub Admin',
              isSelected: isSubAdminSelected,
              onTap: () {
                if (Get.currentRoute != RouteNames.subAdmin) {
                  Get.toNamed(RouteNames.subAdmin);
                }
              },
            ),
            _buildSubMenuItem(
              title: 'User',
              isSelected: isUserSelected,
              onTap: () {
                if (Get.currentRoute != RouteNames.users) {
                  Get.toNamed(RouteNames.users);
                }
              },
            ),
            const SizedBox(height: 6),
          ],
        ],
      ),
    );
  }

  Widget _buildExpandableProductMenu({required bool showText}) {
    final String currentRoute = Get.currentRoute;
    final bool isProductsSelected = currentRoute == RouteNames.products;
    final bool isCategorySelected = currentRoute == RouteNames.category; // 🔹 Category Route Check

    // 🔹 Products Management-এর আন্ডারে যেকোনো পেজ সিলেক্ট থাকলে তা ব্যাকগ্রাউন্ড শেড হাইলাইট রাখবে
    final bool isAnyProductSubSelected = isProductsSelected || isCategorySelected;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: isAnyProductSubSelected ? AppColors.slate800.withOpacity(0.5) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _isProductMenuExpanded = !_isProductMenuExpanded),
            borderRadius: BorderRadius.circular(8),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
              child: Row(
                mainAxisAlignment: showText ? MainAxisAlignment.start : MainAxisAlignment.center,
                children: [
                  const Icon(Icons.inventory_2_rounded, color: Colors.white, size: 20),
                  if (showText) ...[
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Products Management',
                        maxLines: 1,
                        overflow: TextOverflow.fade,
                        softWrap: false,
                        style: TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w600),
                      ),
                    ),
                    Icon(
                      _isProductMenuExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                      color: AppColors.slate300,
                      size: 20,
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (_isProductMenuExpanded && showText) ...[
            const SizedBox(height: 4),

            // 🔹 Category Sub-Menu
            _buildSubMenuItem(
              title: 'Category',
              isSelected: isCategorySelected, // 👈 Category Active/Select highlight
              onTap: () {
                if (Get.currentRoute != RouteNames.category) {
                  Get.toNamed(RouteNames.category);
                }
              },
            ),

            _buildSubMenuItem(
              title: 'Product Type',
              isSelected: false,
              onTap: () {
                // Get.toNamed(RouteNames.productType);
              },
            ),

            // 🔹 Products Sub-Menu
            _buildSubMenuItem(
              title: 'Products',
              isSelected: isProductsSelected,
              onTap: () {
                if (Get.currentRoute != RouteNames.products) {
                  Get.toNamed(RouteNames.products);
                }
              },
            ),
            const SizedBox(height: 6),
          ],
        ],
      ),
    );
  }

  Widget _buildSubMenuItem({
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFE2E8F0) : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 16),
          child: Row(
            children: [
              Icon(
                Icons.radio_button_unchecked_rounded,
                size: 15,
                color: isSelected ? AppColors.slate800 : AppColors.slate400,
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  color: isSelected ? AppColors.slate900 : AppColors.slate300,
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required bool isSelected,
    required bool showText,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.blue600 : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Tooltip(
        message: showText ? '' : title,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
            child: Row(
              mainAxisAlignment: showText ? MainAxisAlignment.start : MainAxisAlignment.center,
              children: [
                Icon(icon, color: isSelected ? Colors.white : AppColors.slate400, size: 20),
                if (showText) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.fade,
                      softWrap: false,
                      style: TextStyle(
                        color: isSelected ? Colors.white : AppColors.slate300,
                        fontSize: 13,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}