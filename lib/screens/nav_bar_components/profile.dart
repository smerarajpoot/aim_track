import 'package:aim_track/colors.dart';
import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Profile',
                style: TextStyle(fontSize: 32, color: AppColors.purple),
              ),
              CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.lavender,
                child: Icon(Icons.person_outline, color: AppColors.purple),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
