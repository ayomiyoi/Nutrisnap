import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/camera_permission_service.dart';
import '../services/vision_service.dart';

enum ScanStatus { idle, initializing, ready, capturing, analyzing, result, error, permissionDenied }

class ScanState {
  final ScanStatus status;
  final CameraController? cameraController;
  final bool isFlashOn;
  final FoodScanResult? result;

  const ScanState({
    this.status = ScanStatus.idle,
    this.cameraController,
    this.isFlashOn = false,
    this.result,
  });

  bool get isCameraReady => status == ScanStatus.ready && cameraController?.value.isInitialized == true;

  ScanState copyWith({ScanStatus? status, CameraController? cameraController, bool? isFlashOn, FoodScanResult? result}) {
    return ScanState(
      status: status ?? this.status,
      cameraController: cameraController ?? this.cameraController,
      isFlashOn: isFlashOn ?? this.isFlashOn,
      result: result ?? this.result,
    );
  }
}

class ScanNotifier extends StateNotifier<ScanState> {
  final VisionService _visionService;

  ScanNotifier(this._visionService) : super(const ScanState());

  Future<void> initCamera() async {
    state = state.copyWith(status: ScanStatus.initializing);
    final granted = await CameraPermissionService.requestCamera();
    if (!granted) {
      state = state.copyWith(status: ScanStatus.permissionDenied);
      return;
    }
    final cameras = await availableCameras();
    if (cameras.isEmpty) return;

    final controller = CameraController(cameras.first, ResolutionPreset.high, enableAudio: false);
    await controller.initialize();
    state = state.copyWith(status: ScanStatus.ready, cameraController: controller);
  }

  // FITUR BARU: Ganti Kamera Depan/Belakang
  Future<void> switchCamera() async {
    if (state.cameraController == null) return;
    final cameras = await availableCameras();
    if (cameras.length < 2) return;

    final currentLens = state.cameraController!.description.lensDirection;
    final nextCamera = cameras.firstWhere(
      (camera) => camera.lensDirection != currentLens,
      orElse: () => cameras.first,
    );

    await state.cameraController!.dispose();
    final controller = CameraController(nextCamera, ResolutionPreset.high, enableAudio: false);
    await controller.initialize();
    state = state.copyWith(cameraController: controller);
  }

  Future<void> captureAndAnalyze() async {
    if (state.cameraController == null) return;
    try {
      state = state.copyWith(status: ScanStatus.capturing);
      final XFile photo = await state.cameraController!.takePicture();
      state = state.copyWith(status: ScanStatus.analyzing);
      final result = await _visionService.analyzeFood(File(photo.path));
      state = state.copyWith(status: ScanStatus.result, result: result);
    } catch (e) {
      state = state.copyWith(status: ScanStatus.error);
    }
  }

  void toggleFlash() {
    if (state.cameraController == null) return;
    final nextFlash = !state.isFlashOn;
    state.cameraController!.setFlashMode(nextFlash ? FlashMode.torch : FlashMode.off);
    state = state.copyWith(isFlashOn: nextFlash);
  }

  void reset() {
    state = state.copyWith(status: ScanStatus.ready, result: null);
  }
}

final visionServiceProvider = Provider<VisionService>((ref) => MockVisionService());
final scanProvider = StateNotifierProvider<ScanNotifier, ScanState>((ref) {
  return ScanNotifier(ref.watch(visionServiceProvider));
});