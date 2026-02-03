import 'package:boredom/presentation/pages/create_room_screen.dart';
import 'package:flutter/material.dart';

import '../widgets/homeWidgets/action_button.dart';
import '../widgets/homeWidgets/friend_avatar.dart';
import '../widgets/homeWidgets/invite_button.dart';
import '../widgets/homeWidgets/nav_item.dart';
import '../widgets/homeWidgets/theme_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A1628),
      body: SafeArea(
        child: Column(
          children: [
            // Header
            _buildHeader(),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDailyChallengeCard(),

                    const SizedBox(height: 20),

                    // Action Buttons
                    _buildActionButtons(context),

                    const SizedBox(height: 24),

                    // Select Theme Section
                    _buildSelectThemeSection(),

                    const SizedBox(height: 12),

                    // Theme Grid
                    _buildThemeGrid(),

                    const SizedBox(height: 16),

                    // Trickster Mode
                    _buildTricksterMode(),

                    const SizedBox(height: 24),

                    // Active Friends Section
                    _buildActiveFriendsSection(),

                    const SizedBox(height: 16),

                    // Friends List
                    _buildFriendsList(),
                  ],
                ),
              ),
            ),

            // Bottom Navigation
            _buildBottomNavigation(),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavigation(){
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0F1F35),
        border: Border(
          top: BorderSide(
            color: Colors.white.withValues(alpha: 0.1),
            width: 1,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          NavItem(icon: Icons.home, label: 'HOME', isActive: true),
          NavItem(icon: Icons.bar_chart, label: 'STATS', isActive: false),
          NavItem(icon: Icons.store, label: 'STORE', isActive: false),
          NavItem(icon: Icons.people, label: 'FRIENDS', isActive: false),
        ],
      ),
    );
  }

  Widget _buildDailyChallengeCard(){
    // Daily Challenge Card
    return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2563EB), Color(0xFF1E40AF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /*Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.pink,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'DAILY CHALLENGE',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),*/
            const Text(
              'Ready to lie to your\nfriends? 🤫',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Trick them with your own fake answers.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
              ),
            ),
            /*const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF2563EB),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Quick Play',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),*/
          ],
        ),
      );
  }

  Widget _buildActionButtons(BuildContext context){
    return Row(
      children: [
        Expanded(
          child: ActionButton(
            icon: Icons.add,
            label: 'CREATE ROOM',
            color: const Color(0xFF2563EB),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const CreateGameRoomScreen(),
                ),
              );
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ActionButton(
            icon: Icons.login,
            label: 'JOIN ROOM',
            color: const Color(0xFF1A2942),
            onTap: () {},
          ),
        ),
      ],
    );
  }

  Widget _buildSelectThemeSection(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Select Theme',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        TextButton(
          onPressed: () {},
          child: const Text(
            'SEE ALL',
            style: TextStyle(
              color: Color(0xFF2563EB),
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildThemeGrid(){
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: [
        ThemeCard(
          icon: Icons.music_note,
          title: 'Pop Culture',
          players: '12k Live',
          color: Colors.purple,
        ),
        ThemeCard(
          icon: Icons.psychology,
          title: 'Big Brain',
          players: '8.6k Live',
          color: Colors.green,
        ),
        ThemeCard(
          icon: Icons.military_tech,
          title: 'History Buff',
          players: 'Off-peak',
          color: Colors.orange,
        ),
        ThemeCard(
          icon: Icons.sports_esports,
          title: 'Gaming',
          players: '7.2k Live',
          color: Colors.blue,
        ),
      ],
    );
  }

  Widget _buildTricksterMode(){
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A0A0F),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.red.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.filter_vintage,
              color: Colors.red,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'The Trickster Mode',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Text(
            '5.9K online • 2.1K POINTS',
            style: TextStyle(
              color: Colors.white54,
              fontSize: 11,
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.arrow_forward_ios,
            color: Colors.white54,
            size: 16,
          ),
        ],
      ),
    );
  }

  Widget _buildActiveFriendsSection(){
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text(
          'Active Friends',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          '32 Online',
          style: TextStyle(
            color: Colors.white54,
            fontSize: 14,
          ),
        ),
      ],
    );
  }

  Widget _buildFriendsList(){
    return SizedBox(
      height: 100,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          FriendAvatar(
            name: 'Celestine',
            imageUrl: 'https://www.citypng.com/public/uploads/preview/hd-man-user-illustration-icon-transparent-png-701751694974843ybexneueic.png',
            isOnline: true,
          ),
          FriendAvatar(
            name: 'Bat-Gi',
            imageUrl: 'https://www.citypng.com/public/uploads/preview/hd-man-user-illustration-icon-transparent-png-701751694974843ybexneueic.png',
            isOnline: true,
          ),
          FriendAvatar(
            name: 'Efreyn',
            imageUrl: 'https://www.citypng.com/public/uploads/preview/hd-man-user-illustration-icon-transparent-png-701751694974843ybexneueic.png',
            isOnline: false,
          ),
          FriendAvatar(
            name: 'MissLui',
            imageUrl: 'https://www.citypng.com/public/uploads/preview/hd-man-user-illustration-icon-transparent-png-701751694974843ybexneueic.png',
            isOnline: true,
          ),
          InviteButton(),
        ],
      ),
    );
  }

  Widget _buildHeader(){
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundImage: NetworkImage('https://www.citypng.com/public/uploads/preview/hd-man-user-illustration-icon-transparent-png-701751694974843ybexneueic.png'),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'username',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF1A2942),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: const [
                Icon(Icons.bolt, color: Colors.amber, size: 16),
                SizedBox(width: 4),
                Text(
                  '2,650',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}