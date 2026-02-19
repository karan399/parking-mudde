import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:parkingmudde/screen/vehicle/imageview.dart';

import 'package:sms_autofill/sms_autofill.dart';

class AddVehicleScreen extends StatefulWidget {
  // ignore: prefer_typing_uninitialized_variables
  final edit;
  const AddVehicleScreen({super.key, this.edit});

  @override
  State<AddVehicleScreen> createState() => _AddVehicleScreenState();
}

class _AddVehicleScreenState extends State<AddVehicleScreen> {
  int selectedVehicleType = 0;
  bool isOtpSent = false;
  final ImagePicker _picker = ImagePicker();

  List<File> galleryItems = [];
  List<String> base64Images = []; // ✅ scalable
  final regController = TextEditingController();
  final mobileController = TextEditingController();
  final otpController = TextEditingController();

  final vehicleTypes = ["2W", "4W", "Heavy"];
  var mobile = "";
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
          widget.edit == "1" ? "Edit Vehicle" : "Add Vehicle",
          style: TextStyle(fontSize: 18, color: Color(0XFFfdd708)),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(left: 16, right: 16, top: 5, bottom: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              textCapitalization: TextCapitalization.sentences,

              decoration: InputDecoration(
                isDense: true,
                filled: true,
                fillColor: Colors.white,

                labelText: "Enter First Name*",
                labelStyle: TextStyle(color: Colors.grey, fontSize: 14),
                floatingLabelStyle: TextStyle(color: Colors.grey, fontSize: 14),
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

            SizedBox(height: 20),

            TextFormField(
              textCapitalization: TextCapitalization.sentences,

              decoration: InputDecoration(
                isDense: true,
                filled: true,
                fillColor: Colors.white,

                labelText: "Enter Last Name*",
                labelStyle: TextStyle(color: Colors.grey, fontSize: 14),
                floatingLabelStyle: TextStyle(color: Colors.grey, fontSize: 14),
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

            SizedBox(height: 10),
            Text("Vehicle Type"),
            SizedBox(height: 10),

            Row(
              children: List.generate(vehicleTypes.length, (index) {
                final isSelected = selectedVehicleType == index;

                return Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() => selectedVehicleType = index);
                    },
                    child: Container(
                      margin: EdgeInsets.only(right: index == 2 ? 0 : 8),
                      padding: EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? Color(0XFF184b8c)
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        vehicleTypes[index],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),

            SizedBox(height: 20),

            /// 📸 Scan RC
            Text("Scan RC"),
            SizedBox(height: 10),

            InkWell(
              onTap: () {},
              child: Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade400),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.document_scanner, size: 36),
                    SizedBox(height: 8),
                    Text("Scan RC or Enter Manually"),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            /// 🔢 Registration Number
            Text("Registration Number"),
            SizedBox(height: 8),

            TextFormField(
              textCapitalization: TextCapitalization.sentences,

              decoration: InputDecoration(
                isDense: true,
                filled: true,
                fillColor: Colors.white,

                labelText: "MH12AB1234",
                labelStyle: TextStyle(color: Colors.grey, fontSize: 14),
                floatingLabelStyle: TextStyle(color: Colors.grey, fontSize: 14),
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

            SizedBox(height: 20),

            Text("Registered Mobile Number"),
            SizedBox(height: 8),
            TextFormField(
              textCapitalization: TextCapitalization.sentences,

              decoration: InputDecoration(
                isDense: true,
                filled: true,
                fillColor: Colors.white,
                suffixIcon: mobile.length == 10
                    ? TextButton(
                        onPressed: () {
                          setState(() => isOtpSent = true);
                        },
                        child: Text("Send OTP"),
                      )
                    : SizedBox(),
                labelText: "Registered Mobile Number",
                labelStyle: TextStyle(color: Colors.grey, fontSize: 14),
                floatingLabelStyle: TextStyle(color: Colors.grey, fontSize: 14),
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
            SizedBox(height: 10),

            if (isOtpSent) ...[
              Text("Enter OTP"),
              SizedBox(height: 10),

              SizedBox(
                width: MediaQuery.of(context).size.width * .90,
                child: PinFieldAutoFill(
                  codeLength: 6, // Match the OTP length
                  autoFocus: true,

                  // controller: otp,
                  textInputAction: TextInputAction.done,
                  keyboardType: TextInputType.number,
                  inputFormatters: <TextInputFormatter>[
                    LengthLimitingTextInputFormatter(6),
                    FilteringTextInputFormatter.allow(RegExp('[0-9]')),
                  ],
                  decoration: BoxLooseDecoration(
                    textStyle: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Theme.of(context).primaryColor,
                    ),
                    gapSpace: 20, // Space between fields
                    strokeWidth: 2.0, // ✅ Increase border width here
                    radius: Radius.circular(
                      8,
                    ), // Optional: Adjust corner radius
                    strokeColorBuilder: FixedColorBuilder(
                      Color(0XFF184b8c),
                    ), // Border color
                    bgColorBuilder: FixedColorBuilder(
                      Colors.white,
                    ), // Background color
                  ),
                  onCodeChanged: (value) {
                    if (value != null && value.length == 4) {}
                  },
                  onCodeSubmitted: (code) {},
                ),
              ),
            ],
            isOtpSent == false
                ? SizedBox()
                : Align(
                    alignment: AlignmentGeometry.bottomRight,
                    child: TextButton(
                      onPressed: () {
                        setState(() => isOtpSent = false);
                      },
                      child: Text(
                        "Verify",
                        style: TextStyle(color: Color(0XFF184b8c)),
                      ),
                    ),
                  ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Upload Vehicle Image",
                  style: TextStyle(color: Color(0XFF184b8c)),
                ),
                InkWell(
                  onTap: () {
                    showImagePickerSheet();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Color(0XFF184b8c)),
                    ),
                    child: Icon(Icons.add, size: 25),
                  ),
                ),
              ],
            ),
            SizedBox(height: galleryItems.isEmpty ? 30 : 10),
            Row(
              children: List.generate(galleryItems.length, (index) {
                File? imageFile = galleryItems.length > index
                    ? galleryItems[index]
                    : null;

                return Flexible(
                  flex: 1,
                  child: imageTile(
                    file: imageFile,
                    onTap: () {
                      if (imageFile != null) {
                        showActions(imageFile);
                      }
                    },
                  ),
                );
              }),
            ),
            SizedBox(height: galleryItems.isEmpty ? 0 : 50),

            InkWell(
              onTap: () {},
              child: Center(
                child: Container(
                  width: 250,
                  height: 45,
                  decoration: BoxDecoration(
                    color: Color(0XFF184b8c),
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                  ),
                  child: Center(
                    child: Text(
                      widget.edit == "1" ? "Edit Vehicle" : 'Add Vehicle'.tr,
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
              ),
            ),

            SizedBox(height: 50),
          ],
        ),
      ),
    );
  }

  void showActions(File item) {
    showCupertinoModalPopup(
      context: context,
      builder: (context) {
        return CupertinoActionSheet(
          actions: [
            CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ImagePreviewerLoader(imagePath: item),
                  ),
                );
              },
              child: const Text("View"),
            ),

            CupertinoActionSheetAction(
              onPressed: () {
                final index = galleryItems.indexOf(item);

                setState(() {
                  if (index != -1) {
                    galleryItems.removeAt(index);
                    base64Images.removeAt(index);
                  }
                });

                Navigator.pop(context);
              },
              isDestructiveAction: true,
              child: const Text("Delete"),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
        );
      },
    );
  }

  Future<void> pickImage(ImageSource source) async {
    final XFile? image = await _picker.pickImage(
      source: source,
      imageQuality: 30,
      maxWidth: 1920,
    );

    if (image == null) return;

    final file = File(image.path);
    final bytes = await file.readAsBytes();
    final base64 = base64Encode(bytes);

    setState(() {
      galleryItems.add(file);
      base64Images.add(base64);
    });

    debugPrint("TOTAL IMAGES: ${galleryItems.length}");
  }

  void showImagePickerSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: false,
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// 🔹 Drag Handle
              Container(
                width: 48,
                height: 5,
                margin: EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),

              /// 🔹 Title
              Text("Select Image Source"),

              SizedBox(height: 20),

              /// 🔹 Options
              Row(
                children: [
                  Expanded(
                    child: _pickerOption(
                      icon: Icons.camera_alt_rounded,
                      title: "Camera",
                      onTap: () {
                        Navigator.pop(context);
                        pickImage(ImageSource.camera);
                      },
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: _pickerOption(
                      icon: Icons.photo_library_rounded,
                      title: "Gallery",
                      onTap: () {
                        Navigator.pop(context);
                        pickImage(ImageSource.gallery);
                      },
                    ),
                  ),
                ],
              ),

              SizedBox(height: 15),
            ],
          ),
        );
      },
    );
  }

  Widget _pickerOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          children: [Icon(icon, size: 36), SizedBox(height: 10), Text(title)],
        ),
      ),
    );
  }

  void showImagePickerCupertino() {
    showCupertinoModalPopup(
      context: context,
      builder: (_) => CupertinoActionSheet(
        actions: [
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              pickImage(ImageSource.camera);
            },
            child: const Text("Camera"),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              Navigator.pop(context);
              pickImage(ImageSource.gallery);
            },
            child: const Text("Gallery"),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
      ),
    );
  }

  Widget imageTile({File? file, required VoidCallback onTap}) {
    return InkWell(
      onTap: file == null ? null : onTap,
      child: Container(
        height: 100,
        width: 100,
        margin: EdgeInsets.only(left: 10, top: 5, bottom: 5),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey),
          image: DecorationImage(
            image: file == null
                ? const AssetImage("assets/noimage.png")
                : FileImage(file) as ImageProvider,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
