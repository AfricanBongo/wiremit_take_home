import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:camera/camera.dart';
import 'package:common_ui/common_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wiremit_take_home/routing/nav.gr.dart';

import '../../../dependency_injection.dart';
import '../bloc/document_capture_cubit.dart';
import '../model/document_capture_model.dart';
import '../repository/image_security_repository.dart';
import 'verify_identity_dialogs.dart';

const _placeholderAsset = 'assets/placeholder/camera-preview.png';

@RoutePage()
class VerifyDocumentScreen extends StatefulWidget implements AutoRouteWrapper {
  const VerifyDocumentScreen({super.key});

  @override
  State<VerifyDocumentScreen> createState() => _VerifyDocumentScreenState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DocumentCaptureCubit>(),
      child: this,
    );
  }
}

class _VerifyDocumentScreenState extends State<VerifyDocumentScreen>
    with WidgetsBindingObserver {
  List<CameraDescription> _cameras = [];
  CameraController? _controller;
  bool _isInitializing = true;
  bool _permissionDenied = false;
  bool _awaitingSettingsReturn = false;

  /// Tracks whether we've navigated forward so we can re-init camera on return
  bool _navigatedForward = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _initCamera();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller?.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && _awaitingSettingsReturn) {
      _awaitingSettingsReturn = false;
      _initCamera();
    }
  }

  Future<void> _initCamera({
    CameraLensDirection direction = CameraLensDirection.back,
  }) async {
    setState(() => _isInitializing = true);

    try {
      _cameras = await availableCameras();
    } on CameraException catch (_) {
      _cameras = [];
    }

    if (_cameras.isEmpty) {
      setState(() => _isInitializing = false);
      return;
    }

    final camera = _cameras.firstWhere(
      (c) => c.lensDirection == direction,
      orElse: () => _cameras.first,
    );

    await _controller?.dispose();

    final controller = CameraController(
      camera,
      ResolutionPreset.high,
      enableAudio: false,
    );

    try {
      await controller.initialize();
      if (mounted) {
        setState(() {
          _controller = controller;
          _isInitializing = false;
          _permissionDenied = false;
        });
      }
    } on CameraException catch (_) {
      if (mounted) {
        setState(() {
          _isInitializing = false;
          _permissionDenied = true;
        });
        final wentToSettings = await showCameraPermissionDeniedSheet(context);
        if (wentToSettings) _awaitingSettingsReturn = true;
      }
    }
  }

  void _flipCamera() {
    if (_cameras.length < 2) return;
    final newDirection = _controller?.description.lensDirection == CameraLensDirection.back
        ? CameraLensDirection.front
        : CameraLensDirection.back;
    _initCamera(direction: newDirection);
  }

  Future<void> _capturePhoto() async {
    if (_controller == null || !_controller!.value.isInitialized) return;

    try {
      final xFile = await _controller!.takePicture();
      final bytes = await File(xFile.path).readAsBytes();
      if (mounted) {
        await context.read<DocumentCaptureCubit>().captureFromCamera(bytes);
      }
    } on CameraException catch (_) {
      // Capture failed — user can retry
    }
  }

  Future<void> _pickFile() async {
    final picker = ImagePicker();
    final xFile = await picker.pickImage(source: ImageSource.gallery);
    if (xFile == null) return;

    final bytes = await File(xFile.path).readAsBytes();
    if (mounted) {
      await context.read<DocumentCaptureCubit>().pickFile(bytes, xFile.name);
    }
  }

  /// Clean up encrypted files when leaving the flow without submitting
  Future<void> _onAbandon() async {
    await getIt<ImageSecurityRepository>().deleteAll();
    if (mounted) context.router.pop();
  }

  bool get _cameraReady =>
      _controller != null && _controller!.value.isInitialized;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.theme.textStyles;
    final colors = context.theme.colors;

    return BlocConsumer<DocumentCaptureCubit, DocumentCaptureState>(
      listener: (context, state) {
        if (state.hasCapture && !_navigatedForward) {
          _navigatedForward = true;
          _controller?.dispose();
          _controller = null;

          context.router.push(LivenessCheckRoute(
            documentPath: state.captured!.encryptedPath,
            documentType: state.documentType,
          )).then((_) {
            if (!mounted) return;
            _navigatedForward = false;
            context.read<DocumentCaptureCubit>().clearCapture();
            _initCamera();
          });
        }
        if (state.error != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.error!)),
          );
        }
      },
      builder: (context, docState) {
        return Scaffold(
          extendBodyBehindAppBar: true,
          appBar: CommonAppBar(
            title: 'Verify identity',
            onBackPressed: _onAbandon,
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(40),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  CommonDimens.pScreen, CommonDimens.s0,
                  CommonDimens.pScreen, CommonDimens.s3,
                ),
                child: CommonStepper(totalSteps: 3, currentStep: 0),
              ),
            ),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: CommonDimens.pScreen),
              child: Column(
                children: [
                  const SizedBox(height: CommonDimens.s4),

                  CommonSegmentedControl<DocumentType>(
                    segments: {
                      DocumentType.passport: DocumentType.passport.displayName,
                      DocumentType.nationalId: DocumentType.nationalId.displayName,
                      DocumentType.licence: DocumentType.licence.displayName,
                    },
                    selectedValue: docState.documentType,
                    onValueChanged: (type) {
                      context.read<DocumentCaptureCubit>().selectDocumentType(type);
                    },
                  ),

                  const SizedBox(height: CommonDimens.s4),

                  CommonCameraWidget.document(
                    child: _buildCameraPreview(colors, textStyles),
                  ),

                  const SizedBox(height: CommonDimens.s4),

                  Text(
                    'Fit the photo page inside the frame',
                    style: textStyles.body2.copyWith(color: colors.textPrimary),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: CommonDimens.s3),

                  Wrap(
                    spacing: CommonDimens.s2,
                    children: const [
                      CommonCheckChip(label: 'No glare'),
                      CommonCheckChip(label: 'All corners visible'),
                      CommonCheckChip(label: 'In focus'),
                    ],
                  ),

                  const Spacer(),

                  Padding(
                    padding: const EdgeInsets.only(bottom: CommonDimens.s6),
                    child: SizedBox(
                      width: double.infinity,
                      height: 72,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          CommonCameraCaptureButton(
                            onPressed: _cameraReady && !docState.isProcessing
                                ? _capturePhoto
                                : null,
                          ),
                          Positioned(
                            left: 0,
                            child: CommonPlainButton(
                              text: 'Upload a file',
                              onPressed: !docState.isProcessing ? _pickFile : null,
                            ),
                          ),
                          Positioned(
                            right: 0,
                            child: CommonCameraFlipButton(
                              onPressed: _cameraReady && _cameras.length > 1
                                  ? _flipCamera
                                  : null,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCameraPreview(
    CommonColorsExtension colors,
    CommonTextExtension textStyles,
  ) {
    if (_cameraReady) {
      return ClipRect(
        child: FittedBox(
          fit: BoxFit.cover,
          child: SizedBox(
            width: _controller!.value.previewSize!.height,
            height: _controller!.value.previewSize!.width,
            child: CameraPreview(_controller!),
          ),
        ),
      );
    }

    if (!_isInitializing && (_permissionDenied || _cameras.isEmpty)) {
      return Image.asset(
        _placeholderAsset,
        package: 'common_ui',
        fit: BoxFit.cover,
      );
    }

    return Container(
      color: colors.surface0,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: colors.primary, strokeWidth: 2),
            const SizedBox(height: CommonDimens.s2),
            Text(
              'Initialising camera…',
              style: textStyles.body1.copyWith(color: colors.foregroundSubtle),
            ),
          ],
        ),
      ),
    );
  }
}
