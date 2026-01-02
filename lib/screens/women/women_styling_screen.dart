import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../../data/color_matches.dart';
import '../../data/colors.dart';
import '../../models/outfit_combination.dart';
import '../../utils/preferences_helper.dart';
import '../../utils/color_detector.dart';
import '../../utils/color_mapper.dart';

class WomenStylingScreen extends StatefulWidget {
  const WomenStylingScreen({super.key});

  @override
  State<WomenStylingScreen> createState() => _WomenStylingScreenState();
}

class _WomenStylingScreenState extends State<WomenStylingScreen> {
  String? _selectedKurtiColor;
  Map<String, dynamic>? _matchingData;
  bool _isFavourite = false;
  File? _selectedImage;
  Uint8List? _imageBytes;
  Color? _detectedColor;
  String? _detectedColorName;
  bool _isLoading = false;
  final ImagePicker _picker = ImagePicker();

  final List<String> _availableColors = AppColors.getAvailableColors('women');

  // Color map for button backgrounds
  final Map<String, Color> colorMap = {
    "Red": Colors.red,
    "Maroon": const Color(0xFF800000),
    "Pink": Colors.pink,
    "Peach": const Color(0xFFFFDAB9),
    "Orange": Colors.orange,
    "Rust": const Color(0xFFB7410E),
    "Yellow": Colors.yellow,
    "Mustard": const Color(0xFFD4AF37),
    "Olive": const Color(0xFF808000),
    "Light Green": Colors.lightGreen,
    "Dark Green": Colors.green,
    "Teal": Colors.teal,
    "Sky Blue": const Color(0xFF87CEEB),
    "Blue": Colors.blue,
    "Navy": const Color(0xFF000080),
    "Brown": Colors.brown,
    "Beige": const Color(0xFFF5F5DC),
    "Grey": Colors.grey,
    "Charcoal": const Color(0xFF36454F),
    "Black": Colors.black,
    "White": Colors.white,
  };

  // Determine if a color is dark for text contrast
  bool isDark(Color color) {
    return color.computeLuminance() < 0.5;
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(source: source);
      if (image != null) {
        if (kIsWeb) {
          final bytes = await image.readAsBytes();
          setState(() {
            _imageBytes = bytes;
            _selectedImage = null;
            _isLoading = true;
          });
        } else {
          setState(() {
            _selectedImage = File(image.path);
            _imageBytes = null;
            _isLoading = true;
          });
        }
        await _detectColorFromImage();
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error picking image: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _detectColorFromImage() async {
    if (_selectedImage == null && _imageBytes == null) return;

    try {
      Color? dominantColor;
      if (kIsWeb && _imageBytes != null) {
        dominantColor = await ColorDetector.extractDominantColorFromBytes(
          _imageBytes!,
        );
      } else if (_selectedImage != null) {
        dominantColor = await ColorDetector.extractDominantColor(
          _selectedImage!,
        );
      }

      if (dominantColor == null) {
        setState(() {
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not detect color from image'),
            backgroundColor: Color(0xFF0E8A41),
          ),
        );
        return;
      }

      // Use improved color detection
      final detectedColorName = ColorDetector.getColorName(dominantColor);
      final matchingData = ColorMapper.getMatchingColorsForDetectedColor(
        dominantColor,
        'women',
      );

      setState(() {
        _detectedColor = dominantColor;
        _detectedColorName = detectedColorName;
        _selectedKurtiColor = detectedColorName; // Use detected color directly
        _matchingData = matchingData;
        _isLoading = false;
      });

      if (_matchingData != null) {
        _checkFavourite();
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error detecting color: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _selectColor(String color) {
    setState(() {
      _selectedKurtiColor = color;
      _selectedImage = null;
      _imageBytes = null;
      _detectedColor = null;
      _detectedColorName = null;
      _matchingData = ColorMatches.getMatchingColors('women', color);
      _checkFavourite();
    });
  }

  Future<void> _checkFavourite() async {
    if (_selectedKurtiColor != null && _matchingData != null) {
      final outfit = OutfitCombination(
        category: 'women',
        topColor: _selectedKurtiColor!,
        matchingColors: List<String>.from(_matchingData!['matchingColors']),
        dupattaColor: _matchingData!['dupattaColors'] != null
            ? (_matchingData!['dupattaColors'] as List).first
            : null,
        alternativeShades: _matchingData!['alternativeShades'] != null
            ? List<String>.from(_matchingData!['alternativeShades'])
            : null,
        explanation: _matchingData!['explanation'],
        imagePath: _selectedImage?.path,
      );
      final isFav = await PreferencesHelper.isFavourite(outfit);
      setState(() {
        _isFavourite = isFav;
      });
    }
  }

  Future<void> _toggleFavourite() async {
    if (_selectedKurtiColor != null && _matchingData != null) {
      final outfit = OutfitCombination(
        category: 'women',
        topColor: _selectedKurtiColor!,
        matchingColors: List<String>.from(_matchingData!['matchingColors']),
        dupattaColor: _matchingData!['dupattaColors'] != null
            ? (_matchingData!['dupattaColors'] as List).first
            : null,
        alternativeShades: _matchingData!['alternativeShades'] != null
            ? List<String>.from(_matchingData!['alternativeShades'])
            : null,
        explanation: _matchingData!['explanation'],
        imagePath: _selectedImage?.path,
      );

      if (_isFavourite) {
        await PreferencesHelper.removeFavourite(outfit);
      } else {
        await PreferencesHelper.saveFavourite(outfit);
      }

      setState(() {
        _isFavourite = !_isFavourite;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isFavourite ? 'Removed from favourites' : 'Saved to favourites',
          ),
          duration: const Duration(seconds: 1),
          backgroundColor: const Color(0xFF0E8A41),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Women Styling')),
      body: Container(
        decoration: const BoxDecoration(color: Colors.white),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Select Kurti Color',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Upload image or select color manually',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: const Color(0xFF666666),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 24),
                // Upload Image Buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _pickImage(ImageSource.camera),
                        icon: const Icon(Icons.camera_alt),
                        label: const Text('Camera'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _pickImage(ImageSource.gallery),
                        icon: const Icon(Icons.photo_library),
                        label: const Text('Gallery'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                // Selected Image
                if (_selectedImage != null || _imageBytes != null) ...[
                  Container(
                    height: 200,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 8,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(28),
                      child: kIsWeb && _imageBytes != null
                          ? Image.memory(_imageBytes!, fit: BoxFit.cover)
                          : _selectedImage != null
                          ? Image.file(_selectedImage!, fit: BoxFit.cover)
                          : const SizedBox(),
                    ),
                  ),
                  if (_detectedColor != null) ...[
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFF0E8A41)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: _detectedColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  'Detected: $_detectedColorName',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    color: Color(0xFF1A1A1A),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (_matchingData != null &&
                              _matchingData!['matchingColors'] != null) ...[
                            const SizedBox(height: 12),
                            Text(
                              'Recommended Matches: ${(_matchingData!['matchingColors'] as List<String>).join(' • ')}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF666666),
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                ],
                if (_isLoading) ...[
                  const Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFF0E8A41),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
                Text(
                  'Or Select Color:',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 16),
                // Responsive Color Palette - LayoutBuilder + Wrap for dynamic sizing
                LayoutBuilder(
                  builder: (context, constraints) {
                    // Determine chips per row based on screen width
                    final isMobile = constraints.maxWidth < 600;
                    final chipsPerRow = isMobile ? 4 : 7;
                    final spacing = 12.0;

                    // Calculate chip width dynamically
                    final availableWidth = constraints.maxWidth;
                    final totalSpacing = spacing * (chipsPerRow - 1);
                    final chipWidth =
                        (availableWidth - totalSpacing) / chipsPerRow;

                    return Wrap(
                      spacing: spacing,
                      runSpacing: spacing,
                      alignment: WrapAlignment.start,
                      crossAxisAlignment: WrapCrossAlignment.start,
                      children: _availableColors.map((color) {
                        return SizedBox(
                          width: chipWidth,
                          child: _buildColorButton(color, chipWidth: chipWidth),
                        );
                      }).toList(),
                    );
                  },
                ),
                if (_matchingData != null) ...[
                  const SizedBox(height: 32),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Matching Combinations',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF333333),
                                ),
                              ),
                              IconButton(
                                icon: Icon(
                                  _isFavourite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: _isFavourite
                                      ? Colors.red
                                      : Colors.grey,
                                ),
                                onPressed: _toggleFavourite,
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          // Pant Colors
                          const Text(
                            'Pant Colors:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF555555),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            alignment: WrapAlignment.center,
                            children: (_matchingData!['matchingColors'] as List)
                                .map((color) => _buildMatchingColorChip(color))
                                .toList(),
                          ),
                          const SizedBox(height: 20),
                          // Dupatta Colors
                          if (_matchingData!['dupattaColors'] != null) ...[
                            const Text(
                              'Dupatta Colors:',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF555555),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              alignment: WrapAlignment.center,
                              children:
                                  (_matchingData!['dupattaColors'] as List)
                                      .map(
                                        (color) => _buildMatchingColorChip(
                                          color,
                                          isDupatta: true,
                                        ),
                                      )
                                      .toList(),
                            ),
                            const SizedBox(height: 20),
                          ],
                          // Alternative Shades
                          if (_matchingData!['alternativeShades'] != null) ...[
                            const Text(
                              'Alternative Outfit Shades:',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF555555),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 12,
                              runSpacing: 12,
                              alignment: WrapAlignment.center,
                              children:
                                  (_matchingData!['alternativeShades'] as List)
                                      .map(
                                        (color) => _buildMatchingColorChip(
                                          color,
                                          isAlternative: true,
                                        ),
                                      )
                                      .toList(),
                            ),
                            const SizedBox(height: 20),
                          ],
                          // Explanation
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0E8A41).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.lightbulb_outline,
                                  color: Color(0xFF0E8A41),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    _matchingData!['explanation'],
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Color(0xFF555555),
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildColorButton(String color, {double? chipWidth}) {
    final isSelected = _selectedKurtiColor == color;
    final colorValue = colorMap[color] ?? Colors.grey;
    final backgroundColor = isSelected ? colorValue : Colors.white;
    final textColor = isSelected
        ? (isDark(colorValue) ? Colors.white : Colors.black)
        : const Color(0xFF1A1A1A);
    final borderColor = isSelected ? colorValue : Colors.grey.shade300;

    return InkWell(
      onTap: () => _selectColor(color),
      borderRadius: BorderRadius.circular(28),
      child: Container(
        width: chipWidth,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: borderColor, width: 2),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: colorValue.withOpacity(0.3),
                    blurRadius: 8,
                    spreadRadius: 0,
                  ),
                ]
              : null,
        ),
        child: Text(
          color,
          style: GoogleFonts.poppins(
            fontSize: chipWidth != null && chipWidth < 70 ? 11 : 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            color: textColor,
          ),
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ),
    );
  }

  Widget _buildMatchingColorChip(
    String color, {
    bool isDupatta = false,
    bool isAlternative = false,
  }) {
    final colorValue = colorMap[color] ?? Colors.grey;
    final textColor = isDark(colorValue) ? Colors.white : Colors.grey.shade800;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {}, // Optional: Add tap functionality if needed
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: colorValue,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: colorValue.withOpacity(0.3),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Text(
            color,
            style: GoogleFonts.poppins(
              color: textColor,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}
