import 'package:flutter/material.dart';
import 'dart:typed_data';
import '../theme.dart';
import '../screens/template_screen.dart';

class StripEditorSheet extends StatefulWidget {
  final StripData stripData;
  final Future<ImageData?> Function() onPickNewImage;
  final double stripAspectRatio;

  const StripEditorSheet({
    super.key,
    required this.stripData,
    required this.onPickNewImage,
    required this.stripAspectRatio,
  });

  @override
  State<StripEditorSheet> createState() => _StripEditorSheetState();
}

class _StripEditorSheetState extends State<StripEditorSheet> {
  late Uint8List _imageBytes;
  late String _imageName;
  late double _scale;
  late double _offsetX;
  late double _offsetY;

  Offset? _lastFocalPoint;
  double _baseScale = 1.0;

  @override
  void initState() {
    super.initState();
    _imageBytes = widget.stripData.imageBytes!;
    _imageName = widget.stripData.imageName ?? 'image';
    _scale = widget.stripData.scale;
    _offsetX = widget.stripData.offsetX;
    _offsetY = widget.stripData.offsetY;
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      height: screenHeight * 0.9,
      decoration: const BoxDecoration(
        color: Color(0xFF1a1a1a),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          _buildHeader(),
          const SizedBox(height: 8),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'Drag the image to position • Pinch or slider to zoom',
              style: TextStyle(color: Colors.white54, fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 16),
          Expanded(child: _buildPreview()),
          _buildControls(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed: () => Navigator.pop(context, widget.stripData),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
          ),
          const Text(
            'Position Image',
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextButton(
            onPressed: _saveAndClose,
            child: const Text(
              'Done',
              style: TextStyle(
                color: AppColors.starYellow,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPreview() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final availableHeight = constraints.maxHeight;

        // Strip frame size (the yellow crop window)
        double stripWidth = availableWidth * 0.2;
        double stripHeight = stripWidth / widget.stripAspectRatio;

        if (stripHeight > availableHeight * 0.6) {
          stripHeight = availableHeight * 0.6;
          stripWidth = stripHeight * widget.stripAspectRatio;
        }

        if (stripWidth < 50) {
          stripWidth = 50;
          stripHeight = stripWidth / widget.stripAspectRatio;
        }

        // Convert percentage offsets to pixels for display
        final pixelOffsetX = _offsetX * stripWidth / 100;
        final pixelOffsetY = _offsetY * stripHeight / 100;

        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onScaleStart: (details) {
            _lastFocalPoint = details.focalPoint;
            _baseScale = _scale;
          },
          onScaleUpdate: (details) {
            setState(() {
              // Handle zoom (pinch)
              if (details.pointerCount == 2) {
                _scale = (_baseScale * details.scale).clamp(0.5, 10.0);
              }

              // Handle pan (drag)
              if (_lastFocalPoint != null) {
                final delta = details.focalPoint - _lastFocalPoint!;
                // Convert pixel movement to percentage of strip size
                _offsetX += delta.dx / stripWidth * 100;
                _offsetY += delta.dy / stripHeight * 100;
                _lastFocalPoint = details.focalPoint;
              }
            });
          },
          onScaleEnd: (_) {
            _lastFocalPoint = null;
          },
          child: Container(
            width: availableWidth,
            height: availableHeight,
            color: const Color(0xFF0a0a0a),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // === FULL IMAGE (moveable, centered at origin) ===
                Transform.translate(
                  offset: Offset(pixelOffsetX, pixelOffsetY),
                  child: Transform.scale(
                    scale: _scale,
                    child: Image.memory(
                      _imageBytes,
                      fit: BoxFit.contain,
                      gaplessPlayback: true,
                    ),
                  ),
                ),

                // === DARK OVERLAY with strip cutout ===
                Positioned.fill(
                  child: IgnorePointer(
                    child: CustomPaint(
                      painter: OverlayWithHolePainter(
                        holeWidth: stripWidth,
                        holeHeight: stripHeight,
                      ),
                    ),
                  ),
                ),

                // === STRIP FRAME (yellow border) ===
                IgnorePointer(
                  child: Container(
                    width: stripWidth,
                    height: stripHeight,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.starYellow, width: 2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),

                // === INSTRUCTIONS ===
                Positioned(
                  bottom: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Position image so desired area is in yellow frame',
                      style: TextStyle(color: Colors.white70, fontSize: 11),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildControls() {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
      decoration: BoxDecoration(color: Colors.black.withOpacity(0.5)),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                const Icon(Icons.zoom_out, color: Colors.white54, size: 20),
                Expanded(
                  child: Slider(
                    value: _scale.clamp(0.5, 10.0),
                    min: 0.5,
                    max: 10.0,
                    activeColor: AppColors.starYellow,
                    inactiveColor: Colors.white24,
                    onChanged: (value) => setState(() => _scale = value),
                  ),
                ),
                const Icon(Icons.zoom_in, color: Colors.white54, size: 20),
              ],
            ),
            Text(
              'Zoom: ${(_scale * 100).toInt()}%',
              style: const TextStyle(color: Colors.white38, fontSize: 11),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(
                  icon: Icons.center_focus_strong,
                  label: 'Center',
                  onPressed: () => setState(() {
                    _offsetX = 0;
                    _offsetY = 0;
                  }),
                ),
                _buildActionButton(
                  icon: Icons.restart_alt,
                  label: 'Reset',
                  onPressed: () => setState(() {
                    _scale = 2.0;
                    _offsetX = 0;
                    _offsetY = 0;
                  }),
                ),
                _buildActionButton(
                  icon: Icons.photo_library,
                  label: 'Change',
                  onPressed: _changeImage,
                ),
                _buildActionButton(
                  icon: Icons.delete_outline,
                  label: 'Remove',
                  onPressed: _remove,
                  color: AppColors.ladybugRed.withOpacity(0.8),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
    Color? color,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Column(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: color ?? Colors.white.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white70, size: 22),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white70, fontSize: 11),
          ),
        ],
      ),
    );
  }

  void _changeImage() async {
    final newImage = await widget.onPickNewImage();
    if (newImage != null) {
      setState(() {
        _imageBytes = newImage.bytes;
        _imageName = newImage.name;
        _scale = 2.0;
        _offsetX = 0;
        _offsetY = 0;
      });
    }
  }

  void _remove() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remove image?'),
        content: const Text('This will clear this strip.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context, null);
            },
            child: const Text(
              'Remove',
              style: TextStyle(color: AppColors.ladybugRed),
            ),
          ),
        ],
      ),
    );
  }

  void _saveAndClose() {
    Navigator.pop(
      context,
      StripData(
        imageBytes: _imageBytes,
        imageName: _imageName,
        scale: _scale,
        offsetX: _offsetX,
        offsetY: _offsetY,
      ),
    );
  }
}

class OverlayWithHolePainter extends CustomPainter {
  final double holeWidth;
  final double holeHeight;

  OverlayWithHolePainter({
    required this.holeWidth,
    required this.holeHeight,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black.withOpacity(0.75);

    final fullRect = Rect.fromLTWH(0, 0, size.width, size.height);
    final holeRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height / 2),
        width: holeWidth,
        height: holeHeight,
      ),
      const Radius.circular(4),
    );

    final path = Path()
      ..addRect(fullRect)
      ..addRRect(holeRect);
    path.fillType = PathFillType.evenOdd;

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant OverlayWithHolePainter oldDelegate) =>
      holeWidth != oldDelegate.holeWidth || holeHeight != oldDelegate.holeHeight;
}