import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// The next 24 hours as a row of cards that scrolls sideways.
///
/// A vertical swipe anywhere on the row scrolls the page, which the old
/// table could not do: its own vertical scroll caught the gesture first.
class HourlySection extends StatelessWidget {
  final List<Map<String, String>> data;

  const HourlySection({required this.data, super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final ink = Colors.deepOrange[50]!;

    // The home screen gives this section more height than the cards need.
    // Centring the heading and cards as one block splits the spare height
    // evenly above and below, instead of leaving it all under the cards.
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Hourly",
          style: GoogleFonts.montserrat(
            fontWeight: FontWeight.w600,
            fontSize: screenWidth * 0.055,
            color: ink.withValues(alpha: 0.85),
          ),
        ),
        const SizedBox(height: 12),
        if (data.isNotEmpty)
          // Loose fit: the row takes up to 150 pt, less on short screens.
          Flexible(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 150),
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                itemCount: data.length,
                separatorBuilder: (_, _) => const SizedBox(width: 10),
                itemBuilder: (context, i) =>
                    _HourCard(hour: data[i], width: screenWidth * 0.175),
              ),
            ),
          ),
      ],
    );
  }
}

class _HourCard extends StatelessWidget {
  final Map<String, String> hour;
  final double width;

  const _HourCard({required this.hour, required this.width});

  // Apple's weather glyphs: one family, with a moon variant for each night hour.
  static IconData _icon(String word, bool night) => switch (word) {
    "Sunny" => CupertinoIcons.sun_max_fill,
    "Clear" => CupertinoIcons.moon_fill,
    "Rainy" =>
      night
          ? CupertinoIcons.cloud_moon_rain_fill
          : CupertinoIcons.cloud_rain_fill,
    "Foggy" => CupertinoIcons.cloud_fog_fill,
    _ => night ? CupertinoIcons.cloud_moon_fill : CupertinoIcons.cloud_fill,
  };

  @override
  Widget build(BuildContext context) {
    final ink = Colors.deepOrange[50]!;
    final word = hour["weather"]!;

    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      // scaleDown keeps the card readable on short screens instead of overflowing.
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              hour["time"]!,
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w700,
                fontSize: 12,
                color: ink,
              ),
            ),
            const SizedBox(height: 10),
            Icon(
              _icon(word, hour["night"] == "1"),
              size: 26,
              color: ink,
              semanticLabel: word,
            ),
            const SizedBox(height: 10),
            Text(
              hour["temp"]!,
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w800,
                fontSize: 18,
                color: ink,
              ),
            ),
            const SizedBox(height: 6),
            // The table had a "RAIN %" header. A card has none, so a drop marks it.
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  CupertinoIcons.drop_fill,
                  size: 11,
                  color: ink.withValues(alpha: 0.7),
                  semanticLabel: "Chance of rain",
                ),
                const SizedBox(width: 2),
                Text(
                  hour["precip"]!,
                  style: GoogleFonts.montserrat(
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                    color: ink.withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
