import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:camera/camera.dart';
import 'package:common_ui/common_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wiremit_take_home/routing/nav.gr.dart';

import '../../../dependency_injection.dart';
import '../bloc/liveness_check_cubit.dart';
import '../model/document_capture_model.dart';
import '../model/liveness_check_model.dart';

const _selfiePlaceholder = 'assets/placeholder/selfie-preview.png';

@RoutePage()
class LivenessCheckScreen extends StatefulWidget implements AutoRouteWrapper {
  final String documentPath;
  final DocumentType documentType;

  const LivenessCheckScreen({
    super.key,
    required this.documentPath,
    required this.documentType,
  });

  @override
  State<LivenessCheckScreen> createState() => _LivenessCheckScreenState();

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LivenessCheckCubit>()..startChecks(),
      child: this,
    );
  }
}

class _LivenessCheckScreenState extends State<LivenessCheckScreen> {
  CameraController? _controller;
  bool _navigatedForward = false;

  @override
  void initState() {
    super.initState();
    _initFrontCamera();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _initFrontCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return;

      final front = cameras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.front,
        orElse: () => cameras.first,
      );

      final controller = CameraController(
        front,
        ResolutionPreset.medium,
        enableAudio: false,
      );

      await controller.initialize();
      if (mounted) setState(() => _controller = controller);
    } catch (_) {
      // Camera unavailable — placeholder will show
    }
  }

  /// Capture a selfie frame and encrypt it after all checks pass
  Future<void> _captureSelfie() async {
    final cubit = context.read<LivenessCheckCubit>();

    if (_controller != null && _controller!.value.isInitialized) {
      try {
        final xFile = await _controller!.takePicture();
        final bytes = await File(xFile.path).readAsBytes();
        await cubit.captureSelfie(bytes);
      } catch (_) {
        // Fall back to placeholder bytes if capture fails
        final data = await rootBundle.load(
          'packages/common_ui/$_selfiePlaceholder',
        );
        await cubit.captureSelfie(data.buffer.asUint8List());
      }
    } else {
      // No camera — use placeholder image as the selfie
      final data = await rootBundle.load(
        'packages/common_ui/$_selfiePlaceholder',
      );
      await cubit.captureSelfie(data.buffer.asUint8List());
    }
  }

  bool get _cameraReady =>
      _controller != null && _controller!.value.isInitialized;

  @override
  Widget build(BuildContext context) {
    return BlocListener<LivenessCheckCubit, LivenessCheckState>(
      listenWhen: (prev, curr) =>
          prev.status != curr.status ||
          prev.selfieEncryptedPath != curr.selfieEncryptedPath ||
          prev.checks.where((c) => c.completed).length !=
              curr.checks.where((c) => c.completed).length,
      listener: (context, state) {
        _handleHaptics(state);

        if (state.status == LivenessStatus.passed && !state.hasSelfie) {
          _captureSelfie();
        }

        // Navigate once selfie is captured
        if (state.hasSelfie && !_navigatedForward) {
          _navigatedForward = true;
          _controller?.dispose();
          _controller = null;

          context.router.push(ReviewSubmitRoute(
            documentPath: widget.documentPath,
            documentType: widget.documentType,
            selfiePath: state.selfieEncryptedPath!,
          )).then((_) {
            if (!mounted) return;
            _navigatedForward = false;
            context.read<LivenessCheckCubit>().retry();
            _initFrontCamera();
          });
        }
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: CommonAppBar(
          title: 'Selfie check',
          onBackPressed: () => context.router.pop(),
          onDebugPressed: () {
            context.read<LivenessCheckCubit>().toggleDebugFailure();
          },
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(40),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                CommonDimens.pScreen, CommonDimens.s0,
                CommonDimens.pScreen, CommonDimens.s3,
              ),
              child: CommonStepper(totalSteps: 3, currentStep: 1),
            ),
          ),
        ),
        body: SafeArea(
          child: BlocBuilder<LivenessCheckCubit, LivenessCheckState>(
            builder: (context, state) {
              final isFailed = state.status == LivenessStatus.failed ||
                  state.status == LivenessStatus.timedOut;

              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: CommonDimens.pScreen,
                ),
                child: Column(
                  children: [
                    const SizedBox(height: CommonDimens.s4),
                    _buildCameraPreview(state.overallProgress),
                    const SizedBox(height: CommonDimens.s4),
                    if (isFailed)
                      _FailedContent(
                        onRetry: () {
                          context.read<LivenessCheckCubit>().retry();
                        },
                      )
                    else
                      _CheckProgressContent(state: state),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildCameraPreview(double progress) {
    Widget preview;

    if (_cameraReady) {
      preview = ClipRect(
        child: FittedBox(
          fit: BoxFit.cover,
          child: SizedBox(
            width: _controller!.value.previewSize!.height,
            height: _controller!.value.previewSize!.width,
            child: CameraPreview(_controller!),
          ),
        ),
      );
    } else {
      preview = Image.asset(
        _selfiePlaceholder,
        package: 'common_ui',
        fit: BoxFit.cover,
      );
    }

    return CommonFaceOvalWidget(progress: progress, child: preview);
  }

  void _handleHaptics(LivenessCheckState state) {
    if (state.status == LivenessStatus.passed) {
      HapticFeedback.mediumImpact();
      Future.delayed(const Duration(milliseconds: 150), () {
        HapticFeedback.mediumImpact();
      });
    } else if (state.status == LivenessStatus.failed ||
        state.status == LivenessStatus.timedOut) {
      HapticFeedback.heavyImpact();
    } else if (state.status == LivenessStatus.inProgress) {
      final completedCount = state.checks.where((c) => c.completed).length;
      if (completedCount > 0 && completedCount < state.checks.length) {
        HapticFeedback.lightImpact();
      }
    }
  }
}

class _CheckProgressContent extends StatelessWidget {
  final LivenessCheckState state;

  const _CheckProgressContent({required this.state});

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    final textStyles = context.theme.textStyles;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          state.currentCheck?.step.instruction ?? '',
          style: textStyles.title.copyWith(color: colors.textPrimary),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: CommonDimens.s2),
        Text(
          'Good light, no glasses or hat',
          style: textStyles.caption1.copyWith(color: colors.textSecondary),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: CommonDimens.s4),
        Wrap(
          spacing: CommonDimens.s2,
          runSpacing: CommonDimens.s2,
          alignment: WrapAlignment.center,
          children: state.checks.map((check) {
            return CommonCheckChip(
              label: check.step.chipLabel,
              isChecked: check.completed,
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _FailedContent extends StatelessWidget {
  final VoidCallback onRetry;

  const _FailedContent({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final colors = context.theme.colors;
    final textStyles = context.theme.textStyles;

    return Expanded(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: CommonDimens.s2),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CommonIcon(CommonIcons.warningCircle, color: colors.error, size: 20),
                const SizedBox(width: CommonDimens.s2),
                Text(
                  "We couldn't verify your selfie",
                  style: textStyles.heading.copyWith(color: colors.textPrimary),
                ),
              ],
            ),
            const SizedBox(height: CommonDimens.s4),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(CommonDimens.pScreen),
              decoration: BoxDecoration(
                color: colors.primarySoft,
                borderRadius: CommonDimens.r3,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Before you retry:', style: textStyles.body2.copyWith(color: colors.textPrimary)),
                  const SizedBox(height: CommonDimens.s3),
                  _adviceBullet('Face a light source so your face is evenly lit.', textStyles, colors),
                  const SizedBox(height: CommonDimens.s2),
                  _adviceBullet('Remove glasses or hats.', textStyles, colors),
                  const SizedBox(height: CommonDimens.s2),
                  _adviceBullet('Keep your face inside the oval and move slowly when prompted.', textStyles, colors),
                ],
              ),
            ),
            const SizedBox(height: CommonDimens.s6),
            SizedBox(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.only(bottom: CommonDimens.s6),
                child: CommonPrimaryButton(text: 'Retry selfie check', onPressed: onRetry),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _adviceBullet(String text, CommonTextExtension textStyles, CommonColorsExtension colors) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('•  ', style: textStyles.body1.copyWith(color: colors.textPrimary)),
        Expanded(child: Text(text, style: textStyles.body1.copyWith(color: colors.textPrimary))),
      ],
    );
  }
}
