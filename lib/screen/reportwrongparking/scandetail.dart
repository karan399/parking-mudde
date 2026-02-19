import 'dart:io';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:parkingmudde/screen/reportwrongparking/thankspagecall.dart';

class ReportProofScreen extends StatefulWidget {
  final typev;
  const ReportProofScreen({super.key, this.typev});

  @override
  State<ReportProofScreen> createState() => _ReportProofScreenState();
}

class _ReportProofScreenState extends State<ReportProofScreen> {
  final ImagePicker _picker = ImagePicker();

  List<File> images = [];
  File? videoFile;

  /// 🔐 Fake masked data (API response)
  final offenderData = {
    "vehicle": "MH12**1234",
    "owner": "R**** S****",
    "mobile": "+91 ******4321",
    "area": "Andheri East, Mumbai",
  };

  /// 📸 Pick image
  Future<void> pickImage() async {
    if (videoFile != null) {
      showSnack("Remove video to upload images");
      return;
    }
    if (images.length >= 4) {
      showSnack("Maximum 4 images allowed");
      return;
    }

    final XFile? file = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 40,
    );

    if (file == null) return;

    setState(() => images.add(File(file.path)));
  }

  /// 🎥 Pick video
  Future<void> pickVideo() async {
    if (images.isNotEmpty) {
      showSnack("Remove images to upload video");
      return;
    }

    final XFile? file = await _picker.pickVideo(source: ImageSource.camera);

    if (file == null) return;

    final sizeMB = File(file.path).lengthSync() / (1024 * 1024);
    if (sizeMB > 30) {
      showSnack("Video must be under 30 MB");
      return;
    }

    setState(() => videoFile = File(file.path));
  }

  void showSnack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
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
          widget.typev == "1" ? "Vehicle detail" : "Report Vehicle",
          style: TextStyle(fontSize: 18, color: Color(0XFFfdd708)),
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔐 Masked Offender Details
            _offenderCard(),

            SizedBox(height: 24),

            /// 📤 Upload Proof
            Text(
              "Upload Proof",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 6),
            Text(
              "Upload up to 4 photos OR 1 video (max 30 MB)",
              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: 16),

            _uploadActions(),

            SizedBox(height: 20),

            if (images.isNotEmpty) _imagePreview(),

            if (videoFile != null) _videoPreview(),

            SizedBox(height: 40),
            Center(
              child: InkWell(
                onTap: () {
                  Get.to(ThankYouReportScreen(typecv: widget.typev));
                },
                child: Container(
                  height: 45,
                  width: 250,
                  decoration: BoxDecoration(
                    color: Color(0XFF184b8c),
                    borderRadius: const BorderRadius.all(Radius.circular(20)),
                  ),
                  child: Center(
                    child: Text(
                      'Submit Report',
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔐 Offender Info Card
  Widget _offenderCard() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.grey.shade100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Offender Details",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),
          _infoRow("Vehicle", offenderData["vehicle"]!),
          _infoRow("Owner", offenderData["owner"]!),
          _infoRow("Mobile", offenderData["mobile"]!),
          _infoRow("Area", offenderData["area"]!),
        ],
      ),
    );
  }

  Widget _infoRow(String title, String value) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(child: Text(title, style: TextStyle(fontSize: 14))),
          Text(value, style: TextStyle(fontSize: 14)),
        ],
      ),
    );
  }

  /// 📤 Upload Buttons
  Widget _uploadActions() {
    return Row(
      children: [
        Expanded(
          child: _uploadButton(
            icon: Icons.camera_alt,
            title: "Photo",
            onTap: pickImage,
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: _uploadButton(
            icon: Icons.videocam,
            title: "Video",
            onTap: pickVideo,
          ),
        ),
      ],
    );
  }

  Widget _uploadButton({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Color(0XFF184b8c)),
        ),
        child: Column(
          children: [
            Icon(icon, size: 32, color: Color(0XFF184b8c)),
            SizedBox(height: 8),
            Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  /// 🖼 Image Preview
  Widget _imagePreview() {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: List.generate(images.length, (index) {
        return Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.file(
                images[index],
                height: 80,
                width: 80,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              right: 0,
              child: GestureDetector(
                onTap: () => setState(() => images.removeAt(index)),
                child: const Icon(Icons.cancel, color: Colors.red),
              ),
            ),
          ],
        );
      }),
    );
  }

  /// 🎥 Video Preview
  Widget _videoPreview() {
    return ListTile(
      leading: const Icon(Icons.videocam, color: Colors.green),
      title: const Text("Video Selected"),
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: () => setState(() => videoFile = null),
      ),
    );
  }
}
