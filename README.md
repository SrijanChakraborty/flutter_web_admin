# 🛍️ E-Store Admin Portal

A modern, responsive, and feature-rich **Admin Management Dashboard** built with **Flutter Web & Mobile** using **GetX Architecture**. This portal allows super admins to manage sub-admins, users, products, orders, and system roles with smooth navigation and a modern UI.

---

## ✨ Features

* **📱 Fully Responsive Design:** Smoothly adapts to Desktop, Tablet, and Mobile screens.
* **⚡ GetX State Management:** Fast, reactive, and efficient state handling across all screens.
* **🌐 Navigation & Web Routing:** Hashless clean URLs (e.g., `/dashboard`, `/sub-admin`, `/add-user`) with seamless **Browser Back ($\leftarrow$) & Forward ($\rightarrow$)** button support.
* **📊 Dynamic Data Table:**
  * Real-time search filter by Name, ID, or Email.
  * Customizable entries dropdown (`10`, `25`, `50`, `All`).
  * **Dynamic Sliding Pagination** (e.g., `Previous 1 2 3 4 5 ... Next`).
  * Alternating row colors, custom status badges, and action tooltips.
* **📝 Form Validation:** Real-time field validation with custom red borders, error icons, and error text messages.
* **🔔 Tailwind-Style AppToast:** Custom, responsive top-right toast notifications for success, warning, and validation error messages.

---

## 🛠️ Tech Stack & Architecture

* **Framework:** [Flutter](https://flutter.dev/) (Web & Cross-Platform)
* **State Management:** [GetX](https://pub.dev/packages/get)
* **Routing:** GetX Named Routes & Flutter Web Navigation
* **Styling & UI:** Custom Tailwind-inspired color palette (`AppColors`), Responsive Layout Builders
* **Language:** Dart

---

## 📁 Project Structure

```text
lib/
├── controllers/          # GetX Controllers (SubAdminController, etc.)
├── core/
│   ├── constants/        # App Colors, Constants, Assets
│   ├── responsive/       # AppResponsive Breakpoints
│   └── utils/            # AppToast Notification Class
├── models/               # Data Models (UserModel, etc.)
├── routes/               # AppRouter & Route Names
├── screens/                # Screens / Pages
│   ├── dashboard_screen.dart
│   ├── sub_admin_screen.dart
│   └── add_sub_admin_screen.dart
└── main.dart             # App Entry Point
