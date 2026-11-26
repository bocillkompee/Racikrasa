import 'package:flutter/material.dart';

import '../screens/customer/customer_home_screen.dart';
import '../screens/cashier/cashier_home_screen.dart';
import '../screens/admin/admin_home_screen.dart';

class RoleRedirect {
  static void navigate (BuildContext context, String role){
    Widget page;

    switch(role){
      case 'customer':
      page = const CustomerHomeScreen();
      break;

      case 'cashier':
      page = const CashierHomeScreen();
      break;

      case 'admin':
      page = const AdminHomeScreen();
      break;

      default:
      print('role tidak dikenali: $role');
      return;
    }
    Navigator.pushReplacement(
      context, 
      MaterialPageRoute(builder: (context) => page),
      );
  }
}