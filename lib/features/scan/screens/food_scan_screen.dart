import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/scan_provider.dart';
import '../widgets/scan_result_sheet.dart';
import '../widgets/scanner_overlay.dart';

class FoodScanScreen extends ConsumerStatefulWidget {
  const FoodScanScreen({super.key});

  @override
  ConsumerState<FoodScanScreen> createState() => _FoodScanScreenState();
}

class _FoodScanScreenState extends ConsumerState<FoodScanScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(scanProvider.notifier).initCamera();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(scanProvider);

    ref.listen<ScanState>(scanProvider, (prev, next) {
      if (next.status == ScanStatus.result && next.result != null) {
        _showResultSheet(context, next);
      }
    });

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          if (state.cameraController != null && state.isCameraReady)
            Center(child: CameraPreview(state.cameraController!))
          else
            const Center(child: CircularProgressIndicator(color: Colors.white)),

          Center(
            child: ScannerOverlay(
              size: MediaQuery.of(context).size.width * 0.7,
              borderColor: Colors.white,
            ),
          ),

          _buildTopActions(context, state),
          _buildBottomActions(state),

          if (state.status == ScanStatus.analyzing) _buildAnalyzingOverlay(),
        ],
      ),
    );
  }

  Widget _buildTopActions(BuildContext context, ScanState state) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _CircleButton(icon: Icons.close, onTap: () => Navigator.pop(context)),
            Row(
              children: [
                _CircleButton(
                  icon: Icons.flip_camera_ios_rounded,
                  onTap: () => ref.read(scanProvider.notifier).switchCamera(),
                ),
                const SizedBox(width: 10),
                _CircleButton(
                  icon: state.isFlashOn ? Icons.flash_on : Icons.flash_off,
                  onTap: () => ref.read(scanProvider.notifier).toggleFlash(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomActions(ScanState state) {
    return Positioned(
      bottom: 50, left: 0, right: 0,
      child: Center(
        child: GestureDetector(
          onTap: state.status == ScanStatus.ready
              ? () => ref.read(scanProvider.notifier).captureAndAnalyze()
              : null,
          child: Container(
            height: 80, width: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 4),
            ),
            child: Container(
              margin: const EdgeInsets.all(5),
              decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnalyzingOverlay() {
    return Container(
      color: Colors.black54,
      child: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: Colors.green),
            SizedBox(height: 16),
            Text("Menganalisis Makanan...", style: TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }

  void _showResultSheet(BuildContext context, ScanState state) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ScanResultSheet(
        result: state.result!,
        onSave: () {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Makanan berhasil disimpan!'), backgroundColor: Colors.green),
          );
          Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false);
        },
        onRescan: () {
          Navigator.pop(context);
          ref.read(scanProvider.notifier).reset();
        },
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CircleButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(icon, color: Colors.white),
      style: IconButton.styleFrom(backgroundColor: Colors.black38),
    );
  }
}