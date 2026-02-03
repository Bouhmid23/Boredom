import 'package:flutter/material.dart';

import '../../../data/models/avatar_data.dart';
import 'avatar_item.dart';

class AvatarSection extends StatelessWidget {
  final List<AvatarData> avatars;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  const AvatarSection({
    super.key,
    required this.avatars,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Choose your avatar",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        const Text(
          "Select an icon that fits your style",
          style: TextStyle(color: Colors.white54, fontSize: 13),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            avatars.length,
                (index) => AvatarItem(
              data: avatars[index],
              selected: selectedIndex == index,
              onTap: () => onSelected(index),
            ),
          ),
        ),
      ],
    );
  }
}

