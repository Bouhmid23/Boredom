import 'package:flutter/material.dart';

import '../widgets/visibility_button.dart';

class CreateGameRoomScreen extends StatefulWidget {
  const CreateGameRoomScreen({super.key});

  @override
  State<CreateGameRoomScreen> createState() => _CreateGameRoomScreenState();
}

class _CreateGameRoomScreenState extends State<CreateGameRoomScreen> {
  final TextEditingController _roomNameController = TextEditingController();
  bool _isPublic = true;
  double _numberOfRounds = 6;

  @override
  void dispose() {
    _roomNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1628),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A1628),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Create Game Room',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Icon
            _buildIcon(),

            const SizedBox(height: 24),

            // Title
            _buildTitle(),

            const SizedBox(height: 8),

            // Subtitle
            _buildSubTitle(),

            const SizedBox(height: 16),

            // Room Name Section
            _buildRoomNameSection(),

            const SizedBox(height: 16),

            // Visibility Section
            _buildVisibilitySection(),

            const SizedBox(height: 32),

            // Number of Rounds Section
            _buildNumberOfRoundsSection(),

            const SizedBox(height: 40),

            // Create Room Button
            _buildCreateRoomButton(),

            const SizedBox(height: 16),

            // Info Text
            const Text(
              'You can invite your friends on the next screen.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIcon(){
    return Center(
        child: Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: const Color(0xFF605070).withValues(alpha: 0.2),
            shape: BoxShape.circle,
          ),
          child: Image.asset(
            "assets/app_icon.png",
            //color: Colors.white,
            height: 55,
          ),
        ),
    );
  }

  Widget _buildTitle(){
    return const Text(
      'Setup Your Trivia',
      style: TextStyle(
        color: Colors.white,
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildSubTitle(){
    return const Text(
      'Pick a name and rules for your crew to join the fun.',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: Colors.white60,
        fontSize: 14,
        height: 1.5,
      ),
    );
  }

  Widget _buildRoomNameSection(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Room Name',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _roomNameController,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'E.g. The Brainiacs',
            hintStyle: const TextStyle(
              color: Colors.white38,
            ),
            filled: true,
            fillColor: const Color(0xFF1A2942),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVisibilitySection(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Visibility',
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: VisibilityButton(
                icon: Icons.public,
                label: 'Public',
                isSelected: _isPublic,
                onTap: () {
                  setState(() {
                    _isPublic = true;
                  });
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: VisibilityButton(
                icon: Icons.lock,
                label: 'Private',
                isSelected: !_isPublic,
                onTap: () {
                  setState(() {
                    _isPublic = false;
                  });
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Private rooms require an invite link to join.',
          style: TextStyle(
            color: Colors.white54,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildNumberOfRoundsSection(){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Number of Rounds',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFF2563EB),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${_numberOfRounds.toInt()} Rounds',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: const Color(0xFF2563EB),
            inactiveTrackColor: const Color(0xFF1A2942),
            thumbColor: const Color(0xFF2563EB),
            overlayColor: const Color(0xFF2563EB).withValues(alpha: 0.2),
            trackHeight: 4,
            thumbShape: const RoundSliderThumbShape(
              enabledThumbRadius: 8,
            ),
          ),
          child: Slider(
            value: _numberOfRounds,
            min: 3,
            max: 15,
            divisions: 4,
            onChanged: (value) {
              setState(() {
                _numberOfRounds = value;
              });
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              '3',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),
            Text(
              '6',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),
            Text(
              '9',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),
            Text(
              '12',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),
            Text(
              '15',
              style: TextStyle(
                color: Colors.white54,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCreateRoomButton(){
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // Handle create room
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF2563EB),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Text(
              'Create Room',
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 8),
            Icon(
              Icons.rocket_launch,
              color: Colors.white,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }


}

