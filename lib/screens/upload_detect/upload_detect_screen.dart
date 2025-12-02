import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../../utils/color_detector.dart';
import '../../utils/color_mapper.dart';
import '../../models/outfit_combination.dart';
import '../../utils/preferences_helper.dart';

class UploadDetectScreen extends StatefulWidget {
  final String? category;

  const UploadDetectScreen({super.key, this.category});

  @override
  State<UploadDetectScreen> createState() => _UploadDetectScreenState();
}

class _UploadDetectScreenState extends State<UploadDetectScreen> {
  File? _selectedImage;
  Uint8List? _imageBytes; // For web support
  Color? _detectedColor;
  String? _detectedColorName;
  String? _mappedColorName;
  Map<String, dynamic>? _matchingData;
  bool _isLoading = false;
  bool _isFavourite = false;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? image = await _picker.pickImage(source: source);
      if (image != null) {
        if (kIsWeb) {
          // On web, read bytes and store them
          final bytes = await image.readAsBytes();
          setState(() {
            _imageBytes = bytes;
            _selectedImage = null;
            _detectedColor = null;
            _detectedColorName = null;
            _mappedColorName = null;
            _matchingData = null;
          });
          // For web, we need to create a temporary file or use bytes directly
          // For color detection, we'll need to handle this differently
        } else {
          setState(() {
            _selectedImage = File(image.path);
            _imageBytes = null;
            _detectedColor = null;
            _detectedColorName = null;
            _mappedColorName = null;
            _matchingData = null;
          });
        }
        await _detectColor();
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

  Future<void> _detectColor() async {
    if (_selectedImage == null && _imageBytes == null) return;

    setState(() {
      _isLoading = true;
    });

    try {
      Color? dominantColor;
      if (kIsWeb && _imageBytes != null) {
        dominantColor =
            await ColorDetector.extractDominantColorFromBytes(_imageBytes!);
      } else if (_selectedImage != null) {
        dominantColor =
            await ColorDetector.extractDominantColor(_selectedImage!);
      }
      if (dominantColor != null) {
        // Use improved color detection
        final detectedColorName = ColorDetector.getColorName(dominantColor);
        final category = widget.category ?? 'men';
        final matchingData = ColorMapper.getMatchingColorsForDetectedColor(
            dominantColor, category);

        setState(() {
          _detectedColor = dominantColor;
          _detectedColorName = detectedColorName;
          _mappedColorName = detectedColorName; // Use detected color directly
          _matchingData = matchingData;
          _isLoading = false;
        });

        if (_matchingData != null) {
          _checkFavourite();
        }
      } else {
        setState(() {
          _isLoading = false;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not detect color from image'),
            backgroundColor: const Color(0xFF0E7C49),
          ),
        );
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

  Future<void> _checkFavourite() async {
    if (_mappedColorName != null && _matchingData != null) {
      final outfit = OutfitCombination(
        category: widget.category ?? 'men',
        topColor: _mappedColorName!,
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
    if (_mappedColorName != null && _matchingData != null) {
      final outfit = OutfitCombination(
        category: widget.category ?? 'men',
        topColor: _mappedColorName!,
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
              _isFavourite ? 'Removed from favourites' : 'Saved to favourites'),
          duration: const Duration(seconds: 1),
          backgroundColor: const Color(0xFF0E7C49),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Color Detection'),
      ),
      body: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'Upload Dress Photo',
                  style: GoogleFonts.poppins(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Upload a photo to detect the color and get matching combinations',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF666666),
                  ),
                ),
                const SizedBox(height: 24),
                // Image Upload Buttons
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _pickImage(ImageSource.camera),
                        icon: const Icon(Icons.camera_alt),
                        label: const Text('Camera'),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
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
                          padding: const EdgeInsets.symmetric(vertical: 16),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                // Selected Image
                if (_selectedImage != null || _imageBytes != null) ...[
                  Container(
                    height: 300,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.06),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: kIsWeb && _imageBytes != null
                          ? Image.memory(
                              _imageBytes!,
                              fit: BoxFit.cover,
                            )
                          : _selectedImage != null
                              ? Image.file(
                                  _selectedImage!,
                                  fit: BoxFit.cover,
                                )
                              : const SizedBox(),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
                // Loading Indicator
                if (_isLoading) ...[
                  const Center(
                    child: CircularProgressIndicator(
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Color(0xFF0E7C49)),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
                // Detected Color Display
                if (_detectedColor != null && !_isLoading) ...[
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Detected Color',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF333333),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: _detectedColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.grey.shade300,
                                    width: 2,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Detected: $_detectedColorName',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF1A1A1A),
                                      ),
                                    ),
                                    if (_matchingData != null &&
                                        _matchingData!['matchingColors'] !=
                                            null) ...[
                                      const SizedBox(height: 8),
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
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                // Matching Colors
                if (_matchingData != null && !_isLoading) ...[
                  const SizedBox(height: 24),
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
                                'Matching Colors',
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
                                  color:
                                      _isFavourite ? Colors.red : Colors.grey,
                                ),
                                onPressed: _toggleFavourite,
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: (_matchingData!['matchingColors'] as List)
                                .map((color) => _buildMatchingColorChip(color))
                                .toList(),
                          ),
                          if (_matchingData!['dupattaColors'] != null) ...[
                            const SizedBox(height: 20),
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
                              children: (_matchingData!['dupattaColors']
                                      as List)
                                  .map((color) => _buildMatchingColorChip(color,
                                      isDupatta: true))
                                  .toList(),
                            ),
                          ],
                          if (_matchingData!['alternativeShades'] != null) ...[
                            const SizedBox(height: 20),
                            const Text(
                              'Alternative Shades:',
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
                              children: (_matchingData!['alternativeShades']
                                      as List)
                                  .map((color) => _buildMatchingColorChip(color,
                                      isAlternative: true))
                                  .toList(),
                            ),
                          ],
                          const SizedBox(height: 20),
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0E7C49).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.lightbulb_outline,
                                  color: Color(0xFF0E7C49),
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

  Widget _buildMatchingColorChip(String color,
      {bool isDupatta = false, bool isAlternative = false}) {
    Color borderColor = const Color(0xFF0E7C49);
    if (isDupatta) {
      borderColor = Colors.purple.shade300;
    } else if (isAlternative) {
      borderColor = const Color(0xFF1AA568);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: borderColor,
          width: 2,
        ),
      ),
      child: Text(
        color,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: Color(0xFF333333),
        ),
      ),
    );
  }
}
