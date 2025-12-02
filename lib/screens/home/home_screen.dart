import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../men/men_styling_screen.dart';
import '../women/women_styling_screen.dart';
import '../kids/kids_styling_screen.dart';
import '../upload_detect/upload_detect_screen.dart';
import '../favourites/favourites_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _navigateToScreen(BuildContext context, Widget screen) {
    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => screen,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(1.0, 0.0),
                end: Offset.zero,
              ).animate(animation),
              child: child,
            ),
          );
        },
        transitionDuration: const Duration(milliseconds: 400),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('StyleMatch'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite_border),
            onPressed: () {
              _navigateToScreen(context, const FavouritesScreen());
            },
            tooltip: 'Favourites',
          ),
        ],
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
                const SizedBox(height: 20),
                // Welcome Text
                Text(
                  'Welcome to StyleMatch',
                  style: GoogleFonts.poppins(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF1A1A1A),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Choose a category to get started',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF666666),
                  ),
                ),
                const SizedBox(height: 40),
                // Category Cards
                _buildCategoryCard(
                  context,
                  title: 'Men Styling',
                  subtitle: 'Find matching pant colors',
                  icon: Icons.man,
                  color: const Color(0xFF0E7C49),
                  onTap: () {
                    _navigateToScreen(context, const MenStylingScreen());
                  },
                ),
                const SizedBox(height: 20),
                _buildCategoryCard(
                  context,
                  title: 'Women Styling',
                  subtitle: 'Get outfit combinations',
                  icon: Icons.woman,
                  color: const Color(0xFF0E7C49),
                  onTap: () {
                    _navigateToScreen(context, const WomenStylingScreen());
                  },
                ),
                const SizedBox(height: 20),
                _buildCategoryCard(
                  context,
                  title: 'Kids Styling',
                  subtitle: 'Styling for boys & girls',
                  icon: Icons.child_care,
                  color: const Color(0xFF0E7C49),
                  onTap: () {
                    _navigateToScreen(context, const KidsStylingScreen());
                  },
                ),
                const SizedBox(height: 40),
                // Upload Button
                ElevatedButton.icon(
                  onPressed: () {
                    _navigateToScreen(context, const UploadDetectScreen());
                  },
                  icon: const Icon(Icons.cloud_upload_outlined, size: 24),
                  label: Text(
                    'Upload & Detect Color',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0E7C49),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                    elevation: 0,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Container(
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: const Color(0xFFE6E6E6),
            width: 1.3,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 20,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                color: color,
                size: 30,
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1A1A1A),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      color: const Color(0xFF666666),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: color,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
