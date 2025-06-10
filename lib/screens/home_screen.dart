import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:provider/provider.dart';
import 'package:smart_profile_manager/providers/profile_provider.dart';
import 'package:smart_profile_manager/providers/theme_provider.dart';
import 'package:smart_profile_manager/screens/profile_screen.dart';
import 'package:smart_profile_manager/widgets/particle_background.dart';
import 'package:smart_profile_manager/widgets/profile_image.dart';
import 'package:smart_profile_manager/widgets/pulse_button.dart';

class HomeScreen extends HookWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final profileProvider = Provider.of<ProfileProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final animationController = useAnimationController(
      duration: const Duration(milliseconds: 1000),
    );

    useEffect(() {
      animationController.forward();
      profileProvider.loadProfile();
      return null;
    }, []);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Smart Profile',
          style: Theme.of(context).appBarTheme.titleTextStyle,
        ),
        actions: [
          IconButton(
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Icon(
                themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                key: ValueKey(themeProvider.isDarkMode),
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            onPressed: themeProvider.toggleTheme,
          ),
        ],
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
                child: Padding(
                  padding: padding,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: constraints.maxHeight * 0.1),
                      if (profileProvider.profile != null &&
                          !profileProvider.profile!.isEmpty)
                        FadeInUp(
                          duration: const Duration(milliseconds: 800),
                          child: Text(
                            'Welcome Back, ${profileProvider.profile!.fullName}',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                        ),
                      SizedBox(height: constraints.maxHeight * 0.02),
                      if (profileProvider.profile != null &&
                          !profileProvider.profile!.isEmpty)
                        FadeInUp(
                          duration: const Duration(milliseconds: 1000),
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
                                child: Row(
                                  children: [
                                    Hero(
                                      tag: 'profile_image',
                                      child: ProfileImage(
                                        imagePath: profileProvider
                                            .profile
                                            ?.profileImagePath,
                                        radius: constraints.maxWidth * 0.1,
                                      ),
                                    ),
                                    SizedBox(
                                      width: constraints.maxWidth * 0.04,
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            profileProvider.profile?.fullName ??
                                                'No Name',
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyLarge,
                                          ),
                                          SizedBox(
                                            height:
                                                constraints.maxHeight * 0.01,
                                          ),
                                          Text(
                                            profileProvider.profile?.email ??
                                                'No Email',
                                            style: Theme.of(
                                              context,
                                            ).textTheme.bodyMedium,
                                          ),
                                        ],
                                      ),
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        Icons.edit,
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.secondary,
                                      ),
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                const ProfileScreen(),
                                          ),
                                        ).then(
                                          (_) => profileProvider.loadProfile(),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      SizedBox(height: constraints.maxHeight * 0.04),
                      Center(
                        child: Column(
                          children: [
                            FadeInUp(
                              duration: const Duration(milliseconds: 1200),
                              child: PulseButton(
                                text: 'View Profile',
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const ProfileScreen(),
                                    ),
                                  ).then((_) => profileProvider.loadProfile());
                                },
                              ),
                            ),
                            SizedBox(height: constraints.maxHeight * 0.02),
                            FadeInUp(
                              duration: const Duration(milliseconds: 1400),
                              child: PulseButton(
                                text: 'Reset Profile',
                                isOutlined: true,
                                onTap: () =>
                                    profileProvider.resetProfile(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: constraints.maxHeight * 0.02),
                    ],
                  ),
                ),
              );
            },
          ),
          if (profileProvider.isLoading)
            Container(
              color: Theme.of(context).colorScheme.background.withOpacity(0.6),
              child: Center(
                child: CircularProgressIndicator(
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ),
          if (profileProvider.errorMessage != null)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Align(
                alignment: Alignment.bottomCenter,
                child: FadeInUp(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardTheme.color,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(
                            context,
                          ).colorScheme.error.withOpacity(0.2),
                          blurRadius: 12,
                        ),
                      ],
                    ),
                    child: ListTile(
                      title: Text(
                        profileProvider.errorMessage!,
                        style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                          color: Theme.of(context).colorScheme.error,
                        ),
                      ),
                      trailing: IconButton(
                        icon: Icon(
                          Icons.close,
                          color: Theme.of(context).colorScheme.error,
                        ),
                        onPressed: profileProvider.clearError,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
