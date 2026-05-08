import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';

import '../../core/app_colors.dart';
import '../../core/app_routes.dart';
import '../../providers/table_provider.dart';

class QrScannerScreen extends StatefulWidget {
  const QrScannerScreen({super.key});

  @override
  State<QrScannerScreen> createState() => _QrScannerScreenState();
}

class _QrScannerScreenState extends State<QrScannerScreen> {
  final MobileScannerController controller = MobileScannerController();

  bool scanned = false;

  void handleCode(String code) async {
    if (scanned) return;

    setState(() => scanned = true);

    await controller.stop();

    try {
      final parts = code.split('_');

      final restaurantId =
      int.parse(parts[1]); // restaurant_1_table_5
      final tableNumber =
      int.parse(parts[3]);

      if (!mounted) return;

      Provider.of<TableProvider>(context, listen: false).setTable(
        restaurantId: restaurantId,
        tableNumber: tableNumber,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              'Table $tableNumber in Restaurant $restaurantId'),
          backgroundColor: AppColors.primary,
        ),
      );

      await Future.delayed(const Duration(milliseconds: 800));

      Navigator.pushNamedAndRemoveUntil(
        context,
        AppRoutes.main,
            (route) => false,
      );
    } catch (e) {
      setState(() => scanned = false);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid QR Code'),
          backgroundColor: Colors.red,
        ),
      );

      controller.start();
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        title: const Text('Scan Table QR'),
        backgroundColor: AppColors.black,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: controller,
            onDetect: (capture) {
              if (capture.barcodes.isEmpty) return;

              final value = capture.barcodes.first.rawValue;

              if (value != null) {
                handleCode(value.trim());
              }
            },
          ),

          Container(
            color: Colors.black.withOpacity(0.15),
          ),

          Center(
            child: Container(
              height: 260,
              width: 260,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: AppColors.primary,
                  width: 4,
                ),
              ),
            ),
          ),

          if (scanned)
            Container(
              color: Colors.black.withOpacity(0.5),
              child: const Center(
                child: CircularProgressIndicator(),
              ),
            ),
        ],
      ),
    );
  }
}