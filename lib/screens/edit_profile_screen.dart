import 'dart:io';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import 'package:provider/provider.dart';
import 'package:smart_profile_manager/models/profile.dart';
import 'package:smart_profile_manager/providers/profile_provider.dart';
import 'package:smart_profile_manager/widgets/particle_background.dart';
import 'package:smart_profile_manager/widgets/profile_image.dart';
import 'package:smart_profile_manager/widgets/pulse_button.dart';

class EditProfileScreen extends HookWidget {
  final VoidCallback onProfileUpdated;

  const EditProfileScreen({super.key, required this.onProfileUpdated});

  @override
  Widget build(BuildContext context) {
    final profileProvider = Provider.of<ProfileProvider>(context);
    final nameController = useTextEditingController(
      text: profileProvider.profile?.fullName,
    );
    final emailController = useTextEditingController(
      text: profileProvider.profile?.email,
    );
    final phoneController = useTextEditingController(
      text: profileProvider.profile?.phoneNumber,
    );
    final imagePath = useState(profileProvider.profile?.profileImagePath);
    final isSaving = useState(false);
    final formKey = useMemoized(() => GlobalKey<FormState>());

    Future<void> pickImage() async {
      try {
        final picker = ImagePicker();
        final pickedFile = await picker.pickImage(source: ImageSource.gallery);
        if (pickedFile != null) {
          final directory = await getApplicationDocumentsDirectory();
          final fileName = path.basename(pickedFile.path);
          final savedImage = await File(
            pickedFile.path,
          ).copy('${directory.path}/$fileName');
          imagePath.value = savedImage.path;
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to pick image: $e'),
              backgroundColor: Theme.of(context).colorScheme.error,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 8,
            ),
          );
        }
      }
    }

    Future<void> saveProfile() async {
      if (formKey.currentState!.validate()) {
        isSaving.value = true;
        try {
          final newProfile = Profile(
            fullName: nameController.text.trim(),
            email: emailController.text.trim(),
            phoneNumber: phoneController.text.trim(),
            profileImagePath: imagePath.value,
          );
          if (!newProfile.isValid()) {
            throw Exception('Invalid profile data');
          }
          await profileProvider.saveProfile(newProfile);
          if (profileProvider.errorMessage == null && context.mounted) {
            onProfileUpdated();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text('Profile updated successfully'),
                backgroundColor: Theme.of(context).colorScheme.primary,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 8,
              ),
            );
            Navigator.pop(context);
          }
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Failed to save profile: $e'),
              backgroundColor: Theme.of(context).colorScheme.error,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 8,
            ),
          );
        } finally {
          isSaving.value = false;
        }
      }
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Edit Profile',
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
                            imagePath: imagePath.value,
                            radius: constraints.maxWidth * 0.1,
                            isEditable: true,
                            onTap: pickImage,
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
                            child: Form(
                              key: formKey,
                              child: Column(
                                children: [
                                  TextFormField(
                                    controller: nameController,
                                    decoration: InputDecoration(
                                      labelText: 'Full Name',
                                      prefixIcon: Icon(
                                        Icons.person,
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                      ),
                                    ),
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'Required';
                                      }
                                      if (value.trim().length < 2) {
                                        return 'Must be at least 2 characters';
                                      }
                                      return null;
                                    },
                                  ),
                                  SizedBox(
                                    height: constraints.maxHeight * 0.02,
                                  ),
                                  TextFormField(
                                    controller: emailController,
                                    decoration: InputDecoration(
                                      labelText: 'Email',
                                      prefixIcon: Icon(
                                        Icons.email,
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                      ),
                                    ),
                                    keyboardType: TextInputType.emailAddress,
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'Required';
                                      }
                                      if (!RegExp(
                                        r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                                      ).hasMatch(value.trim())) {
                                        return 'Invalid email';
                                      }
                                      return null;
                                    },
                                  ),
                                  SizedBox(
                                    height: constraints.maxHeight * 0.02,
                                  ),
                                  TextFormField(
                                    controller: phoneController,
                                    decoration: InputDecoration(
                                      labelText: 'Phone Number',
                                      prefixIcon: Icon(
                                        Icons.phone,
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                      ),
                                    ),
                                    keyboardType: TextInputType.phone,
                                    validator: (value) {
                                      if (value == null ||
                                          value.trim().isEmpty) {
                                        return 'Required';
                                      }
                                      if (value.trim().length < 10) {
                                        return 'Must be at least 10 digits';
                                      }
                                      if (!RegExp(
                                        r'^\d+$',
                                      ).hasMatch(value.trim())) {
                                        return 'Digits only';
                                      }
                                      return null;
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: constraints.maxHeight * 0.04),
                    FadeIn(
                      duration: const Duration(milliseconds: 1400),
                      child: Center(
                        child: PulseButton(
                          text: 'Save Profile',
                          isLoading: isSaving.value,
                          onTap: saveProfile,
                        ),
                      ),
                    ),
                    SizedBox(height: constraints.maxHeight * 0.02),
                  ],
                ),
              );
            },
          ),
          if (isSaving.value || profileProvider.isLoading)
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
