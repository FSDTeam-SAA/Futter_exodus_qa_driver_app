import 'dart:convert';

import 'package:exodus_diver/core/constants/app/app_colors.dart';
import 'package:exodus_diver/core/constants/app/app_gap.dart';
import 'package:exodus_diver/core/di/service_locator.dart';
import 'package:exodus_diver/core/services/navigation_service.dart';
import 'package:exodus_diver/core/theme/text_style.dart';
import 'package:exodus_diver/core/utils/debug_logger.dart';
import 'package:exodus_diver/presentation/screens/driver/scan/controllers/ticket_scan_controller.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class QRScannerScreen extends StatefulWidget {
  const QRScannerScreen({super.key});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  final MobileScannerController controller = MobileScannerController();
  bool isScanning = false;
  String? scannedData;

  final _qRScannerScreenController = sl<TicketScanController>();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;

    // Calculate responsive dimensions
    final scannerHeight =
        isPortrait
            ? size.height *
                0.4 // 40% of screen height in portrait
            : size.height * 0.7; // 70% of screen height in landscape

    final scannerWidth =
        isPortrait
            ? size.width *
                0.9 // 90% of screen width in portrait
            : size.width * 0.6; // 60% of screen width in landscape

    return Scaffold(
      appBar: AppBar(title: const Text('Scan QR'), centerTitle: true),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        behavior: HitTestBehavior.translucent,
        child: SingleChildScrollView(
          child: Align(
            alignment: Alignment.center,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isPortrait ? 16.0 : size.width * 0.1,
                vertical: 16.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Scan Passenger QR Code',
                    style: AppText.bodySemiBold,
                    textAlign: TextAlign.center,
                  ),
                  Gap.h8,
                  Text(
                    'Point the camera at the passenger\'s QR code to check them in or out',
                    style: AppText.tinyRegular.copyWith(
                      color: AppColors.secondary,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Gap.h24,
        
                  // Responsive camera preview container
                  Container(
                    height: scannerHeight,
                    width: scannerWidth,
                    constraints: BoxConstraints(
                      maxHeight: 500, // Maximum height for very large screens
                      maxWidth: 500, // Maximum width for very large screens
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.secondary.withAlpha((0.5 * 255).toInt()),
                        width: 2,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Stack(
                        children: [
                          MobileScanner(
                            controller: controller,
                            onDetect: (capture) {
                              if (!isScanning) {
                                isScanning = true;
                                final List<Barcode> barcodes = capture.barcodes;
                                for (final barcode in barcodes) {
                                  final rawValue = barcode.rawValue;
        
                                  if (rawValue != null) {
                                    try {
                                      final decoded = json.decode(rawValue);
        
                                      final id = decoded['id'].toString();
        
                                      final extractedCode =
                                          decoded['code']?.toString();
        
                                      setState(() {
                                        scannedData = extractedCode;
                                        dPrint('Scanned code: $scannedData');
                                        _qRScannerScreenController.scanTicket(
                                          id,
                                          scannedData!,
                                        );
                                      });
        
                                      // Show result dialog
                                      showDialog(
                                        context: context,
                                        builder:
                                            (context) => AlertDialog(
                                              title: const Text('Scan Result'),
                                              content: Text(
                                                scannedData ?? 'No data',
                                              ),
                                              actions: [
                                                TextButton(
                                                  onPressed: () {
                                                    Navigator.pop(context);
                                                    isScanning = false;
                                                  },
                                                  child: const Text('OK'),
                                                ),
                                              ],
                                            ),
                                      );
        
                                      NavigationService().backtrack();
                                      NavigationService().backtrack();
                                    } catch (e) {
                                      dPrint('Error parsing QR code: $e');
                                      isScanning = false;
                                    }
                                  }
                                }
                              }
                            },
                          ),
                          // Scanner overlay with responsive dimensions
                          // Positioned.fill(
                          //   child: Container(
                          //     decoration: ShapeDecoration(
                          //       shape: Border.all(
                          //         color: Colors.white.withAlpha(
                          //           (0.3 * 255).toInt(),
                          //         ),
                          //         width: 2,
                          //       ),
                          //     ),
                          //     child: Center(
                          //       child: Container(
                          //         width: scannerWidth * 0.7,
                          //         height: scannerHeight * 0.3,
                          //         decoration: BoxDecoration(
                          //           border: Border.all(
                          //             color: AppColors.primary,
                          //             width: 2,
                          //           ),
                          //           borderRadius: BorderRadius.circular(8),
                          //         ),
                          //       ),
                          //     ),
                          //   ),
                          // ),
                        ],
                      ),
                    ),
                  ),
        
                  Gap.h24,
        
                  if (scannedData != null) ...[
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.secondary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Scanned: ${scannedData!.substring(0, 20)}...',
                        style: AppText.smallRegular,
                      ),
                    ),
                    Gap.h16,
                  ],
        
                  SizedBox(
                    width: scannerWidth * 0.8,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () {
                        // Handle manual entry
                      },
                      child: Text(
                        'Enter Code Manually',
                        style: AppText.bodyRegular.copyWith(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
