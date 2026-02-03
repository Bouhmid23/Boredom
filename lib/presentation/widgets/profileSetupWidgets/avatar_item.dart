import 'package:flutter/material.dart';

import '../../../data/models/avatar_data.dart';

class AvatarItem extends StatelessWidget {
  final AvatarData data;
  final bool selected;
  final VoidCallback onTap;

  const AvatarItem({
    super.key,
    required this.data,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF1C2537),
              border: selected
                  ? Border.all(color: const Color(0xFF2F80ED), width: 3)
                  : null,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(data.icon, size: 36, color: Colors.white),
                if (selected)
                  const Positioned(
                    bottom: 4,
                    right: 4,
                    child: CircleAvatar(
                      radius: 10,
                      backgroundColor: Color(0xFF2F80ED),
                      child: Icon(Icons.check, size: 14, color: Colors.white),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            data.label,
            style: TextStyle(
              color: selected ? Colors.white : Colors.white54,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

