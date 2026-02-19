import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:share_plus/share_plus.dart';
import 'package:get/get.dart';


class ReferralScreen extends StatefulWidget {
  const ReferralScreen({super.key});

  @override
  State<ReferralScreen> createState() => _ReferralScreenState();
}

class _ReferralScreenState extends State<ReferralScreen> {
  final String referralCode = "PMDDE123";

  final int totalEarnedCoins = 40;

  final List referralHistory = [
    {
      "name": "Rahul Sharma",
      "status": "Joined",
      "coins": 10,
      "date": "12 Jan 2026",
    },
    {
      "name": "Amit Verma",
      "status": "Pending",
      "coins": 0,
      "date": "10 Jan 2026",
    },
  ];

  void shareReferral() {
    Share.share(
      "Join ParkingMudde & earn coins 🪙\n\n"
      "Use my referral code: $referralCode\n"
      "Download now 👉 https://parkingmudde.app",
    );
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
           "Refer & Earn",
          style: TextStyle(fontSize: 18, color: Color(0XFFfdd708)),
        ),
      ),
     
     
       body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// 🎁 Referral Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0XFF184b8c),
                    Color(0XFF184b8c).withOpacity(.8),
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Your Referral Code",
                    style: TextStyle(color: Colors.white70,fontSize: 14,fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        referralCode,
                        style: TextStyle(color: Colors.white,fontSize: 24),
                      ),
                      IconButton(
                        icon: const Icon(Icons.copy, color: Colors.white),
                        onPressed: () {
                          Clipboard.setData(ClipboardData(text: referralCode));
                          Get.snackbar(
                            "Copied",
                            "Referral code copied!",
                            snackPosition: SnackPosition.BOTTOM,
                          );
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: shareReferral,
                          icon: const Icon(Icons.share),
                          label: const Text("Share"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Color(0XFF184b8c),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// 💰 Total Earned
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Total Earned", style: TextStyle(fontSize: 14,fontWeight: FontWeight.bold)),
                Text(
                  "$totalEarnedCoins 🪙",
                  style: TextStyle(color: Colors.green,fontSize: 16),
                ),
              ],
            ),

            const SizedBox(height: 12),

            /// 📜 Referral History
            Expanded(
              child: ListView.builder(
                itemCount: referralHistory.length,
                itemBuilder: (context, index) {
                  final item = referralHistory[index];
                  final isJoined = item['status'] == "Joined";

                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: isJoined
                            ? Colors.green
                            : Colors.orange,
                        child: Icon(
                          isJoined ? Icons.check : Icons.hourglass_empty,
                          color: Colors.white,
                        ),
                      ),
                      title: Text(
                        item['name'],
                        
                      ),
                      subtitle: Text(item['date']),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            item['status'],
                            style: TextStyle(
                              color: isJoined ? Colors.green : Colors.orange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (isJoined)
                            Text(
                              "+${item['coins']} 🪙",
                              style: const TextStyle(color: Colors.green),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
