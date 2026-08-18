import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../config/app_text_styles.dart';
import '../../controllers/ride_controller.dart';
import '../../models/location_model.dart';
import '../../routes/app_routes.dart';
import '../../widgets/animated_card.dart';
import '../../widgets/section_title.dart';
import '../../widgets/shimmer_loader.dart';
import 'widgets/location_tile.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _pickupController = TextEditingController(text: 'Home - Sector 62, Noida');
  final TextEditingController _destinationController = TextEditingController();
  final FocusNode _destinationFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    _destinationFocus.addListener(() {
    });
  }

  @override
  void dispose() {
    _pickupController.dispose();
    _destinationController.dispose();
    _destinationFocus.dispose();
    super.dispose();
  }

  void _selectDestination(LocationModel location) {
    final rideController = context.read<RideController>();
    rideController.setPickup(LocationModel(
      id: 'pickup_current',
      title: 'Home',
      subtitle: _pickupController.text,
      category: 'home',
      lat: 28.6139,
      lng: 77.2090,
    ));
    rideController.setDestination(location);
    _destinationController.text = location.title;
    FocusScope.of(context).unfocus();
    Navigator.pushNamed(context, AppRoutes.rideSelection);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight;
    final secondaryColor = isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight;
    final rideController = context.watch<RideController>();

    final query = _destinationController.text;
    final showResults = query.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Plan your ride', style: AppTextStyles.heading3(textColor)),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _LocationInputField(
                    controller: _pickupController,
                    icon: Icons.radio_button_checked_rounded,
                    iconColor: AppColors.primaryBlue,
                    hint: 'Pickup location',
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        const SizedBox(width: 10),
                        Column(
                          children: List.generate(
                            3,
                                (i) => Container(
                              margin: const EdgeInsets.symmetric(vertical: 2),
                              width: 2,
                              height: 4,
                              color: secondaryColor.withOpacity(0.4),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  _LocationInputField(
                    controller: _destinationController,
                    focusNode: _destinationFocus,
                    icon: Icons.location_on_rounded,
                    iconColor: AppColors.accentPurple,
                    hint: 'Where to?',
                    autofocus: true,
                    onChanged: (val) {
                      setState(() {});
                      rideController.searchLocations(val);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: showResults
                  ? _buildSearchResults(rideController, secondaryColor, textColor)
                  : _buildSuggestions(rideController, secondaryColor, textColor),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchResults(RideController controller, Color secondaryColor, Color textColor) {
    if (controller.isSearching) {
      return ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: 4,
        itemBuilder: (_, __) => const Padding(
          padding: EdgeInsets.only(bottom: 14),
          child: ShimmerBox(height: 60, radius: 16),
        ),
      );
    }

    final results = controller.searchResults;
    if (results.isEmpty) {
      return Center(
        child: Text('No locations found', style: AppTextStyles.body(secondaryColor)),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: results.length,
      itemBuilder: (context, index) {
        return AnimatedEntranceCard(
          index: index,
          child: LocationTile(
            location: results[index],
            onTap: () => _selectDestination(results[index]),
          ),
        );
      },
    );
  }

  Widget _buildSuggestions(RideController controller, Color secondaryColor, Color textColor) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
      children: [
        SectionTitle(title: 'Recent Searches'),
        const SizedBox(height: 12),
        ...controller.recentSearches.asMap().entries.map(
              (e) => AnimatedEntranceCard(
            index: e.key,
            child: LocationTile(location: e.value, onTap: () => _selectDestination(e.value)),
          ),
        ),
        const SizedBox(height: 20),
        SectionTitle(title: 'Popular Places'),
        const SizedBox(height: 12),
        ...controller.popularPlaces.asMap().entries.map(
              (e) => AnimatedEntranceCard(
            index: e.key,
            child: LocationTile(location: e.value, onTap: () => _selectDestination(e.value)),
          ),
        ),
      ],
    );
  }
}

class _LocationInputField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode? focusNode;
  final IconData icon;
  final Color iconColor;
  final String hint;
  final bool autofocus;
  final ValueChanged<String>? onChanged;

  const _LocationInputField({
    required this.controller,
    this.focusNode,
    required this.icon,
    required this.iconColor,
    required this.hint,
    this.autofocus = false,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        autofocus: autofocus,
        onChanged: onChanged,
        style: AppTextStyles.body(isDark ? AppColors.textPrimaryDark : AppColors.textPrimaryLight),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: iconColor, size: 22),
          hintText: hint,
          hintStyle: AppTextStyles.body(isDark ? AppColors.textSecondaryDark : AppColors.textSecondaryLight),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        ),
      ),
    );
  }
}