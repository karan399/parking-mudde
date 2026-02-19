import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parkingmudde/screen/vehicle/addvehicle.dart';
import 'package:parkingmudde/screen/vehicle/vehicledetail.dart';

class MyVehiclesScreen extends StatefulWidget {
  const MyVehiclesScreen({super.key});

  @override
  State<MyVehiclesScreen> createState() => _MyVehiclesScreenState();
}

class _MyVehiclesScreenState extends State<MyVehiclesScreen> {
  final List<VehicleModel> vehicles = [
    VehicleModel(
      regNo: "MH12AB1234",
      ownerName: "Vinit Kumar",
      mobile: "9876543210",
      type: "4W",
      verified: true,
    ),
    VehicleModel(
      regNo: "UP32CD5678",
      ownerName: "Vinit Kumar",
      mobile: "9123456789",
      type: "2W",
      verified: false,
    ),
  ];

  Widget _reasonTile(
    String title,
    String? selected,
    StateSetter setState,
    Function(String value) onSelect,
  ) {
    return RadioListTile<String>(
      value: title,
      groupValue: selected,
      onChanged: (value) {
        setState(() {
          onSelect(value!);
        });
      },
      title: Text(title),
      contentPadding: EdgeInsets.zero,
    );
  }

  void showDeleteReasonSheet({
    required BuildContext context,
    required Function(String reason) onConfirm,
  }) {
    final TextEditingController otherController = TextEditingController();
    String? selectedReason;

    showModalBottomSheet(
      backgroundColor: Colors.white,
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 16,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// Drag Handle
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      margin: EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  /// Title
                  Text(
                    "Reason for Deletion",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  SizedBox(height: 12),

                  _reasonTile("Vehicle sold", selectedReason, setState, (v) {
                    selectedReason = v;
                  }),
                  _reasonTile("Wrong vehicle added", selectedReason, setState, (
                    v,
                  ) {
                    selectedReason = v;
                  }),
                  _reasonTile("Duplicate entry", selectedReason, setState, (v) {
                    selectedReason = v;
                  }),
                  _reasonTile("Other", selectedReason, setState, (v) {
                    selectedReason = v;
                  }),

                  /// Other Input
                  if (selectedReason == "Other") ...[
                    SizedBox(height: 8),
                    TextFormField(
                      controller: otherController,
                      textCapitalization: TextCapitalization.sentences,
                      maxLines: 2,
                      decoration: InputDecoration(
                        isDense: true,
                        filled: true,
                        fillColor: Colors.white,

                        labelText: "Enter reason",
                        labelStyle: TextStyle(color: Colors.grey, fontSize: 14),
                        floatingLabelStyle: TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Color(0XFFff6f61).withOpacity(0.5),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Color(0XFFff6f61).withOpacity(0.5),
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Color(0XFFff6f61).withOpacity(0.5),
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.red),
                        ),
                      ),
                    ),
                  ],

                  SizedBox(height: 16),

                  /// Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                            "Cancel",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text(
                            "Delete",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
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
          "My Vehicles",
          style: TextStyle(fontSize: 18, color: Color(0XFFfdd708)),
        ),
      ),

      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: vehicles.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Get.to(VehicleDetailPage());
            },
            child: _vehicleCard(context, vehicles[index]),
          );
        },
      ),
    );
  }

  Widget _vehicleCard(BuildContext context, VehicleModel vehicle) {
    return Container(
      margin: EdgeInsets.only(bottom: 16),
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.06),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            height: 70,
            width: 70,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              color: Colors.grey.shade200,
              image: DecorationImage(
                image: vehicle.image != null
                    ? FileImage(vehicle.image!)
                    : const AssetImage("assets/car.jpeg") as ImageProvider,
                fit: BoxFit.cover,
              ),
            ),
          ),

          SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(vehicle.regNo, style: TextStyle(fontSize: 16)),
                SizedBox(height: 4),
                Text(
                  vehicle.ownerName,
                  style: TextStyle(color: Colors.black, fontSize: 13),
                ),
                SizedBox(height: 4),
                Text(
                  vehicle.mobile,
                  style: TextStyle(color: Colors.grey, fontSize: 13),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    _chip(vehicle.type),
                    SizedBox(width: 8),
                    _statusChip(vehicle.verified),
                  ],
                ),
              ],
            ),
          ),

          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {
              _vehicleActions(context, vehicle);
            },
          ),
        ],
      ),
    );
  }

  Widget _chip(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Color(0XFF184b8c).withOpacity(.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Color(0XFF184b8c),
        ),
      ),
    );
  }

  Widget _statusChip(bool verified) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: verified ? Colors.green.shade100 : Colors.orange.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        verified ? "Verified" : "Pending",
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: verified ? Colors.green : Colors.orange,
        ),
      ),
    );
  }

  void _vehicleActions(BuildContext context, VehicleModel vehicle) {
    showCupertinoModalPopup(
      context: context,
      builder: (_) => CupertinoActionSheet(
        actions: [
          // CupertinoActionSheetAction(
          //   child: const Text("View Details"),
          //   onPressed: () => Navigator.pop(context),
          // ),
          CupertinoActionSheetAction(
            child: const Text("Edit"),
            onPressed: () {
              Navigator.pop(context);
              Get.to(AddVehicleScreen(edit: "1"));
            },
          ),
          CupertinoActionSheetAction(
            isDestructiveAction: true,
            child: const Text("Delete"),
            onPressed: () {
              Navigator.pop(context);
              showDeleteReasonSheet(
                context: context,
                onConfirm: (reason) {
                  debugPrint("DELETE REASON: $reason");
                  // 👉 Call delete API here
                },
              );
            },
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          child: const Text("Cancel"),
          onPressed: () => Navigator.pop(context),
        ),
      ),
    );
  }
}

class VehicleModel {
  final String regNo;
  final String ownerName;
  final String mobile;
  final String type;
  final File? image;
  final bool verified;

  VehicleModel({
    required this.regNo,
    required this.ownerName,
    required this.mobile,
    required this.type,
    this.image,
    this.verified = false,
  });
}
