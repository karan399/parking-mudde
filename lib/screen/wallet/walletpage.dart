import 'package:flutter/material.dart';


class WalletScreen extends StatefulWidget {
  final int totalCoins;

  const WalletScreen({super.key, required this.totalCoins});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  List data = [
    {
      "transaction_id": "TXN10001",
      "type": "credit",
      "action": "ADD_VEHICLE",
      "coins": 10,
      "description": "Coins earned for adding vehicle",
      "created_at": "12 Jan 2026, 10:30 AM",
    },
    {
      "transaction_id": "TXN10002",
      "type": "debit",
      "action": "REPORT_VEHICLE",
      "coins": 10,
      "description": "Coins used for reporting vehicle",
      "created_at": "12 Jan 2026, 11:15 AM",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.chevron_left, color: Color(0XFFfdd708), size: 40),
          onPressed: () {},
        ),
        automaticallyImplyLeading: true,
        toolbarHeight: 60,
        elevation: 0.2,
        centerTitle: true,
        backgroundColor: Colors.white,
        title: Text(
          "My Wallet",
          style: TextStyle(fontSize: 18, color: Color(0XFFfdd708)),
        ),
      ),

      body: Column(
        children: [
          /// 🪙 WALLET CARD
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0XFF184b8c), Color(0XFF184b8c).withOpacity(.8)],
              ),
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(24),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Available Coins",
                  style: TextStyle(color: Colors.white70,fontSize: 20,fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5),
                Text(
                  "${widget.totalCoins} 🪙",
                 style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
             
                ),
                SizedBox(height: 20),

                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _summaryTile(
                      context,
                      title: "Earned",
                      value: "+20",
                      color: Colors.green,
                    ),
                    _summaryTile(
                      context,
                      title: "Spent",
                      value: "-10",
                      color: Colors.red,
                    ),
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 10),

          /// 📜 TRANSACTION LIST
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(12),
              itemCount: data.length,
              itemBuilder: (context, index) {
                final txn = data[index];
                final isCredit = txn['type'] == "credit";

                return Container(
                  margin: EdgeInsets.only(bottom: 12),
                  padding: EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// ICON
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isCredit
                              ? Colors.green.withOpacity(.1)
                              : Colors.red.withOpacity(.1),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isCredit ? Icons.arrow_downward : Icons.arrow_upward,
                          color: isCredit ? Colors.green : Colors.red,
                        ),
                      ),

                      SizedBox(width: 12),

                      /// DETAILS
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              txn['description'],
                              style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 4),
                            Text(
                              txn['created_at'],
                              style: TextStyle(color: Colors.grey,fontSize: 14),
                            ),
                          ],
                        ),
                      ),

                      /// COINS
                      Text(
                        "${isCredit ? '+' : '-'}${txn['coins']} 🪙",
                        style: TextStyle(color: isCredit ? Colors.green : Colors.red),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// SUMMARY TILE
  Widget _summaryTile(
    BuildContext context, {
    required String title,
    required String value,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(color: Colors.white70),
        ),
        SizedBox(height: 4),
        Text(
          "$value 🪙",
          style: TextStyle(color: color,fontSize: 20),
        ),
      ],
    );
  }
}
