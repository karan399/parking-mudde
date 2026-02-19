

import 'package:flutter/material.dart';
import 'package:get/get.dart';


class CouponStoreScreen extends StatefulWidget {
  final int userCoins;

  const CouponStoreScreen({super.key, required this.userCoins});

  @override
  State<CouponStoreScreen> createState() => _CouponStoreScreenState();
}

class _CouponStoreScreenState extends State<CouponStoreScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  List<CouponModel> coupons = [
    CouponModel(
      id: "1",
      brand: "Domino's",
      title: "Flat ₹100 OFF",
      offerType: "FLAT",
      coinCost: 30,
      description: "Valid on orders above ₹499",
    ),
    CouponModel(
      id: "2",
      brand: "Uber",
      title: "20% OFF Ride",
      offerType: "PERCENT",
      coinCost: 25,
      description: "Max discount ₹60",
    ),
    CouponModel(
      id: "3",
      brand: "Burger King",
      title: "Buy 1 Get 1",
      offerType: "BOGO",
      coinCost: 40,
      description: "Applicable on selected items",
    ),
  ];

  List<CouponModel> myCoupons = [
    CouponModel(
      id: "101",
      brand: "Domino's",
      title: "Flat ₹100 OFF",
      offerType: "FLAT",
      coinCost: 30,
      description: "Valid on orders above ₹499",
      purchased: true,
    ),

    CouponModel(
      id: "102",
      brand: "Uber",
      title: "20% OFF Ride",
      offerType: "PERCENT",
      coinCost: 25,
      description: "Max discount ₹60",
      purchased: true,
    ),

    CouponModel(
      id: "103",
      brand: "Burger King",
      title: "Buy 1 Get 1",
      offerType: "BOGO",
      coinCost: 40,
      description: "Applicable on selected items",
      purchased: true,
    ),
  ];

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  void buyCoupon(CouponModel coupon) {
    if (widget.userCoins < coupon.coinCost) return;

    setState(() {
      myCoupons.add(coupon);
      // coupons = coupons
      //     .map((c) => c.id == coupon.id ? coupon.copyWith(purchased: true) : c)
      //     .toList();
    });

    /// 👉 Log Wallet Transaction (Backend)
    /// type: debit | action: BUY_COUPON
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.chevron_left, color: Color(0XFFfdd708), size: 40),
          onPressed: () {
            Get.back();
          },
        ),
        automaticallyImplyLeading: true,
        toolbarHeight: 60,
        elevation: 0.2,
        centerTitle: true,
        backgroundColor: Colors.white,
        title: Text(
          "Coupon Store",
          style: TextStyle(color: Color(0XFFfdd708),fontSize: 18,fontWeight: FontWeight.bold),
        ),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: "Store"),
            Tab(text: "My Coupons"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_storeTab(), _myCouponsTab()],
      ),
    );
  }

  Widget _storeTab() {
    return ListView.builder(
      padding: EdgeInsets.all(12),
      itemCount: coupons.length,
      itemBuilder: (_, index) {
        final coupon = coupons[index];
        final canBuy = widget.userCoins >= coupon.coinCost;

        return Card(
          elevation: 3,
          color: Colors.white30,
          margin: EdgeInsets.only(bottom: 12),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Color(0XFF184b8c),
              child: Text(
                coupon.brand[0],
                style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),
              ),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  coupon.brand,
                  style: TextStyle(color: Colors.green),
                ),
                Text(coupon.title, style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(coupon.description),
                const SizedBox(height: 4),
                _offerBadge(coupon.offerType),
              ],
            ),
            trailing: ElevatedButton(
              onPressed: (!coupon.purchased && canBuy)
                  ? () => buyCoupon(coupon)
                  : null,
              child: Text(
                coupon.purchased ? "Purchased" : "${coupon.coinCost} 🪙",
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _myCouponsTab() {
    if (myCoupons.isEmpty) {
      return const Center(child: Text("No coupons purchased yet"));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: myCoupons.length,
      itemBuilder: (_, index) {
        final coupon = myCoupons[index];
        return Card(
          child: ListTile(
            title: Text(coupon.title, style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold)),
            subtitle: Text(coupon.brand),
            trailing: const Icon(Icons.qr_code),
          ),
        );
      },
    );
  }

  Widget _offerBadge(String type) {
    Color color;
    String text;

    switch (type) {
      case "FLAT":
        color = Colors.green;
        text = "FLAT OFF";
        break;
      case "PERCENT":
        color = Colors.blue;
        text = "% OFF";
        break;
      default:
        color = Colors.orange;
        text = "BOGO";
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withOpacity(.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(text, style: TextStyle(color: color)),
    );
  }
}

// Coupon Model
class CouponModel {
  final String id;
  final String brand;
  final String title;
  final String offerType; // FLAT, PERCENT, BOGO
  final int coinCost;
  final String description;
  final bool purchased;

  CouponModel({
    required this.id,
    required this.brand,
    required this.title,
    required this.offerType,
    required this.coinCost,
    required this.description,
    this.purchased = false,
  });
}
