import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class AccountPageShimmer extends StatelessWidget {
  const AccountPageShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          children: [
            // 1. Profile Banner & Avatar Stack Shimmer
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.topCenter,
              children: [
                Container(
                  width: double.infinity,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                Positioned(
                  bottom: -60,
                  child: Container(
                    width: 160, // radius 80 * 2
                    height: 160,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 80),

            // 2. Menu Items Shimmer
            Column(
              children: List.generate(5, (index) => _buildTileShimmer()),
            ),

            const SizedBox(height: 30),

            // 3. Logout Button Shimmer
            Container(
              height: 60,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
              ),
            ),

            const SizedBox(height: 20),

            // 4. Copyright text Shimmer
            Container(
              height: 15,
              width: 150,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTileShimmer() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Container(
        height: 70, // Matches your CustomListTile height roughly
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    );
  }
}