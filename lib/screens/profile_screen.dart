import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_profile_manager/providers/profile_provider.dart';
import 'package:smart_profile_manager/screens/edit_profile_screen.dart';
import 'package:smart_profile_manager/widgets/particle_background.dart';
import 'package:smart_profile_manager/widgets/profile_image.dart';
import 'package:smart_profile_manager/widgets/pulse_button.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profileProvider = Provider.of<ProfileProvider>(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Profile Details',
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
      ),
      body: Stack(
        children: [
          const ParticleBackground(),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Theme.of(context).colorScheme.primary.withOpacity(0.3),
                  Theme.of(context).colorScheme.secondary.withOpacity(0.3),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          LayoutBuilder(
            builder: (context, constraints) {
              final padding = EdgeInsets.all(constraints.maxWidth * 0.04);
              return SingleChildScrollView(
                padding: padding,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(height: constraints.maxHeight * 0.1),
                    FadeInUp(
                      duration: const Duration(milliseconds: 1000),
                      child: Center(
                        child: Hero(
                          tag: 'profile_image',
                          child: ProfileImage(
                            imagePath:
                                profileProvider.profile?.profileImagePath,
                            radius: constraints.maxWidth * 0.15,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: constraints.maxHeight * 0.04),
                    FadeInUp(
                      duration: const Duration(milliseconds: 1200),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: Theme.of(
                              context,
                            ).colorScheme.primary.withOpacity(0.3),
                            width: 1,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Theme.of(
                                context,
                              ).colorScheme.primary.withOpacity(0.2),
                              blurRadius: 12,
                              spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: Card(
                          child: Padding(
                            padding: padding,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Full Name',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.headlineMedium,
                                ),
                                SizedBox(height: constraints.maxHeight * 0.01),
                                Text(
                                  profileProvider.profile?.fullName ??
                                      'Not Set',
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                                Divider(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primary.withOpacity(0.3),
                                ),
                                Text(
                                  'Email',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.headlineMedium,
                                ),
                                SizedBox(height: constraints.maxHeight * 0.01),
                                Text(
                                  profileProvider.profile?.email ?? 'Not Set',
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                                Divider(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primary.withOpacity(0.3),
                                ),
                                Text(
                                  'Phone Number',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.headlineMedium,
                                ),
                                SizedBox(height: constraints.maxHeight * 0.01),
                                Text(
                                  profileProvider.profile?.phoneNumber ??
                                      'Not Set',
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: constraints.maxHeight * 0.04),
                    FadeInUp(
                      duration: const Duration(milliseconds: 1400),
                      child: PulseButton(
                        text: 'Edit Profile',
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EditProfileScreen(
                                onProfileUpdated: () =>
                                    profileProvider.loadProfile(),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    SizedBox(height: constraints.maxHeight * 0.02),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
