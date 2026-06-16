import 'package:flutter/material.dart';
import 'dart:typed_data';
import 'package:image_picker/image_picker.dart';
import '../theme.dart';
import '../widgets/whimsical_button.dart';
import '../widgets/strip_editor_sheet.dart';

enum PaperSize {
  letter('Letter (8.5" × 11")', 21, 11.0),
  a4('A4 (210 × 297mm)', 20, 11.69);

  final String label;
  final int stripCount;
  final double heightInches;

  const PaperSize(this.label, this.stripCount, this.heightInches);

  double get printableInches => 2.5;
  double get printableRatio => printableInches / heightInches;
}

class StripData {
  Uint8List? imageBytes;
  String? imageName;
  double scale;
  double offsetX;
  double offsetY;

  StripData({
    this.imageBytes,
    this.imageName,
    this.scale = 2.0,
    this.offsetX = 0,
    this.offsetY = 0,
  });

  bool get hasImage => imageBytes != null;
}

class ImageData {
  final Uint8List bytes;
  final String name;
  ImageData({required this.bytes, required this.name});
}

class TemplateScreen extends StatefulWidget {
  const TemplateScreen({super.key});

  @override
  State<TemplateScreen> createState() => _TemplateScreenState();
}

class _TemplateScreenState extends State<TemplateScreen> {
  PaperSize _selectedSize = PaperSize.letter;
  Map<int, StripData> _strips = {};
  int? _selectedStripIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.cream,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 60),
            _buildHeader(),
            const SizedBox(height: 12),
            _buildPaperSizeSelector(),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _buildProgressBar(),
            ),
            const SizedBox(height: 8),
            _buildInkSaverNote(),
            const SizedBox(height: 12),
            Expanded(
              child: Center(
                child: _buildPaperPreview(),
              ),
            ),
            _buildBottomActions(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          const Expanded(
            child: Text(
              'Create Template',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.inkBrown,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.info_outline, color: AppColors.warmGray),
            onPressed: _showStripInfo,
          ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert, color: AppColors.inkBrown),
            onSelected: (value) {
              switch (value) {
                case 'clear':
                  _clearAll();
                  break;
                case 'print':
                  _printTemplate();
                  break;
                case 'save':
                  _saveTemplate();
                  break;
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'save',
                child: Row(
                  children: [
                    Icon(Icons.save, color: AppColors.inkBrown),
                    SizedBox(width: 8),
                    Text('Save Template'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'print',
                child: Row(
                  children: [
                    Icon(Icons.print, color: AppColors.inkBrown),
                    SizedBox(width: 8),
                    Text('Print'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'clear',
                child: Row(
                  children: [
                    Icon(Icons.delete_outline, color: AppColors.ladybugRed),
                    SizedBox(width: 8),
                    Text('Clear All'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPaperSizeSelector() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.warmWhite,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.kraft),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<PaperSize>(
                  value: _selectedSize,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.inkBrown),
                  items: PaperSize.values.map((size) {
                    return DropdownMenuItem(
                      value: size,
                      child: Text(
                        size.label,
                        style: const TextStyle(color: AppColors.inkBrown, fontSize: 14),
                      ),
                    );
                  }).toList(),
                  onChanged: (size) {
                    if (size != null && size != _selectedSize) {
                      setState(() {
                        _selectedSize = size;
                        _strips.clear();
                      });
                    }
                  },
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.starGlow,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '${_selectedSize.stripCount} strips',
              style: const TextStyle(
                color: AppColors.inkBrown,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar() {
    final filledCount = _strips.values.where((s) => s.hasImage).length;
    final total = _selectedSize.stripCount;
    final progress = total > 0 ? filledCount / total : 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$filledCount / $total strips filled',
              style: const TextStyle(color: AppColors.warmGray, fontSize: 12),
            ),
            Text(
              '${(progress * 100).toInt()}%',
              style: const TextStyle(
                color: AppColors.cloverGreen,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: AppColors.kraft.withOpacity(0.3),
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.cloverGreen),
            minHeight: 6,
          ),
        ),
      ],
    );
  }

  Widget _buildInkSaverNote() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.cloverGreen.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: const Row(
          children: [
            Icon(Icons.eco, size: 16, color: AppColors.cloverGreen),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Ink saver: Only top 2.5" prints (the visible part of your star)',
                style: TextStyle(color: AppColors.cloverGreen, fontSize: 11),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaperPreview() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth - 48;
        final maxHeight = constraints.maxHeight - 24;

        const paperAspect = 8.5 / 11.0;

        double paperWidth;
        double paperHeight;

        if (maxWidth / maxHeight > paperAspect) {
          paperHeight = maxHeight;
          paperWidth = paperHeight * paperAspect;
        } else {
          paperWidth = maxWidth;
          paperHeight = paperWidth / paperAspect;
        }

        final printableHeight = paperHeight * _selectedSize.printableRatio;

        return Container(
          width: paperWidth,
          height: paperHeight,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: _buildStripGrid(paperWidth, paperHeight, printableHeight),
          ),
        );
      },
    );
  }

  Widget _buildStripGrid(double width, double height, double printableHeight) {
    final stripCount = _selectedSize.stripCount;
    final stripWidth = width / stripCount;

    return Stack(
      children: [
        Row(
          children: List.generate(stripCount, (index) {
            return SizedBox(
              width: stripWidth,
              height: height,
              child: _buildStripCell(index, stripWidth, height, printableHeight),
            );
          }),
        ),
        // Cut lines
        ...List.generate(stripCount - 1, (index) {
          return Positioned(
            left: stripWidth * (index + 1),
            top: 0,
            bottom: 0,
            child: Container(width: 0.5, color: Colors.black54),
          );
        }),
        // Dashed line for blank area
        Positioned(
          left: 0,
          right: 0,
          top: printableHeight,
          child: CustomPaint(
            painter: DashedLinePainter(color: AppColors.warmGray.withOpacity(0.5)),
            size: Size(width, 1),
          ),
        ),
        // Label
        Positioned(
          left: 0,
          right: 0,
          top: printableHeight + 8,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'blank (saves ink)',
                style: TextStyle(
                  fontSize: 8,
                  color: AppColors.warmGray.withOpacity(0.7),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStripCell(int index, double stripWidth, double totalHeight, double printableHeight) {
    final stripData = _strips[index];
    final hasImage = stripData?.hasImage ?? false;
    final isSelected = _selectedStripIndex == index;

    return GestureDetector(
      onTap: () => _editStrip(index, stripWidth, printableHeight),
      child: Column(
        children: [
          // Printable area
          Container(
            width: stripWidth,
            height: printableHeight,
            decoration: BoxDecoration(
              color: hasImage ? null : AppColors.cream.withOpacity(0.5),
              border: Border.all(
                color: isSelected ? AppColors.cloverGreen : Colors.transparent,
                width: isSelected ? 2 : 0,
              ),
            ),
            child: hasImage
                ? ClipRect(
                    child: _buildStripImage(stripData!, stripWidth, printableHeight),
                  )
                : Center(
                    child: Icon(
                      Icons.add,
                      size: 10,
                      color: AppColors.kraft.withOpacity(0.4),
                    ),
                  ),
          ),
          // Blank area
          Expanded(child: Container(color: Colors.white)),
        ],
      ),
    );
  }

  // THIS IS THE KEY - must match editor exactly
  Widget _buildStripImage(StripData data, double containerWidth, double containerHeight) {
    final pixelOffsetX = data.offsetX * containerWidth / 100;
    final pixelOffsetY = data.offsetY * containerHeight / 100;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned(
              left: containerWidth + pixelOffsetX,
              top: containerHeight + pixelOffsetY,
              child: FractionalTranslation(
                translation: const Offset(-0.5, -0.5),
                child: Transform.scale(
                  scale: data.scale,
                  child: Image.memory(
                    data.imageBytes!,
                    fit: BoxFit.contain,
                    gaplessPlayback: true,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBottomActions() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          Expanded(
            child: WhimsicalButton(
              label: 'Fill All',
              icon: Icons.auto_awesome,
              color: AppColors.honeyGold,
              onPressed: _fillAllStrips,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: WhimsicalButton(
              label: 'Print',
              icon: Icons.print,
              color: _strips.isNotEmpty ? AppColors.cloverGreen : AppColors.warmGray,
              onPressed: _strips.isNotEmpty ? _printTemplate : () {},
            ),
          ),
        ],
      ),
    );
  }

  void _showStripInfo() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.star, color: AppColors.starYellow),
            SizedBox(width: 8),
            Text('Paper Star Strips'),
          ],
        ),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Strip dimensions:', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 4),
            Text('• Width: ~1 cm (0.4")'),
            Text('• Length: ~27 cm (11") for Letter'),
            SizedBox(height: 12),
            Text('Ink saver mode:', style: TextStyle(fontWeight: FontWeight.bold)),
            SizedBox(height: 4),
            Text('• Only top 2.5" is printed'),
            Text('• This covers the visible part!'),
            Text('• Rest of strip is hidden inside star'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it!'),
          ),
        ],
      ),
    );
  }

  void _editStrip(int index, double stripWidth, double printableHeight) async {
    setState(() => _selectedStripIndex = index);

    final currentData = _strips[index] ?? StripData();

    if (!currentData.hasImage) {
      final picked = await _pickImage();
      if (picked == null) {
        setState(() => _selectedStripIndex = null);
        return;
      }

      setState(() {
        _strips[index] = StripData(
          imageBytes: picked.bytes,
          imageName: picked.name,
        );
      });
    }

    if (!mounted) return;

    final result = await showModalBottomSheet<StripData?>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => StripEditorSheet(
        stripData: _strips[index]!,
        onPickNewImage: _pickImage,
        stripAspectRatio: stripWidth / printableHeight,
      ),
    );

    setState(() => _selectedStripIndex = null);

    if (result == null) {
      setState(() => _strips.remove(index));
    } else {
      setState(() => _strips[index] = result);
    }
  }

  Future<ImageData?> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1200,
      maxHeight: 1200,
      imageQuality: 85,
    );

    if (picked != null) {
      final bytes = await picked.readAsBytes();
      return ImageData(bytes: bytes, name: picked.name);
    }
    return null;
  }

  void _fillAllStrips() async {
    final picked = await _pickImage();
    if (picked == null) return;

    setState(() {
      for (int i = 0; i < _selectedSize.stripCount; i++) {
        _strips[i] = StripData(
          imageBytes: picked.bytes,
          imageName: picked.name,
        );
      }
    });

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Filled all ${_selectedSize.stripCount} strips! ⭐'),
        backgroundColor: AppColors.cloverGreen,
      ),
    );
  }

  void _clearAll() {
    if (_strips.isEmpty) return;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear All?'),
        content: const Text('This will remove all images from your template.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() => _strips.clear());
              Navigator.pop(ctx);
            },
            child: const Text('Clear', style: TextStyle(color: AppColors.ladybugRed)),
          ),
        ],
      ),
    );
  }

  void _saveTemplate() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Save feature coming soon!'), backgroundColor: AppColors.butterflyBlue),
    );
  }

  void _printTemplate() {
    if (_strips.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Add some images first!'), backgroundColor: AppColors.honeyGold),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Print feature coming soon!'), backgroundColor: AppColors.butterflyBlue),
    );
  }
}

class DashedLinePainter extends CustomPainter {
  final Color color;

  DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;

    const dashWidth = 4.0;
    const dashSpace = 3.0;
    double startX = 0;

    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0), Offset(startX + dashWidth, 0), paint);
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}