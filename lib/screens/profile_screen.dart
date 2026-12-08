import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants.dart';
import '../widgets/custom_button.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _isFollowing = false;
  final List<int> _postLikes = [124, 86];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          _buildProfileHeader(context),
          const TabBar(
            tabs: [
              Tab(text: 'Posts'),
              Tab(text: 'About'),
              Tab(text: 'Photos'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [_buildPostsTab(), _buildAboutTab(), _buildPhotosTab()],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    final followerCount = _isFollowing ? '1,235' : '1,234';
    return Column(
      children: [
        SizedBox(
          height: 150.h,
          width: double.infinity,
          child: Image.asset(
            'assets/images/post_image3.jpg',
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              return Container(
                color: AppColors.fieldSurface,
                alignment: Alignment.center,
                child: const Icon(Icons.image, color: AppColors.textSecondary),
              );
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              Transform.translate(
                offset: Offset(0, -38.h),
                child: Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(4.r),
                      decoration: const BoxDecoration(
                        color: AppColors.surface,
                        shape: BoxShape.circle,
                      ),
                      child: CircleAvatar(
                        radius: 40.r,
                        backgroundImage: const AssetImage(
                          'assets/images/profile1.jpg',
                        ),
                        backgroundColor: AppColors.fieldSurface,
                      ),
                    ),
                  ],
                ),
              ),
              Transform.translate(
                offset: Offset(0, -32.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Ricci Valdez',
                        style: TextStyle(
                          fontSize: 22.sp,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        '$followerCount followers  ·  567 following',
                        style: TextStyle(
                          fontSize: 14.sp,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            label: _isFollowing ? 'Following' : 'Follow',
                            icon: _isFollowing
                                ? Icons.check
                                : Icons.person_add_alt_1,
                            isPrimary: true,
                            onPressed: () {
                              setState(() {
                                _isFollowing = !_isFollowing;
                              });
                            },
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: CustomButton(
                            label: 'Message',
                            icon: Icons.message_outlined,
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Message feature coming soon.'),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPostsTab() {
    return ListView(
      padding: EdgeInsets.only(top: 4.h, bottom: 12.h),
      children: [
        PostCard(
          authorName: 'Ricci Valdez',
          date: 'December 3, 2026',
          text: 'What song is everyone listening to today?',
          likes: _postLikes[0],
          comments: 12,
          shares: 2,
          avatarAsset: 'assets/images/profile1.jpg',
          imageAsset: 'assets/images/post_image2.jpg',
          onLike: () => setState(() => _postLikes[0]++),
        ),
        PostCard(
          authorName: 'Ricci Valdez',
          date: 'November 12, 2026',
          text: 'Sarap iloggg',
          likes: _postLikes[1],
          comments: 9,
          shares: 1,
          avatarAsset: 'assets/images/profile1.jpg',
          imageAsset: 'assets/images/post_image11.jpg',
          onLike: () => setState(() => _postLikes[1]++),
        ),
      ],
    );
  }

  Widget _buildAboutTab() {
    return ListView(
      padding: EdgeInsets.all(16.w),
      children: [
        Text(
          'About Ricci',
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 12.h),
        _aboutDetail(Icons.school_outlined, 'National University'),
        _aboutDetail(
          Icons.favorite_border,
          'Interested in Sports and Gaming',
        ),
        _aboutDetail(Icons.location_on_outlined, 'Caloocan City, Philippines'),
      ],
    );
  }

  Widget _aboutDetail(IconData icon, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textSecondary),
          SizedBox(width: 12.w),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  Widget _buildPhotosTab() {
    const photos = [
      'assets/images/post_image6.jpg',
      'assets/images/post_image7.jpg',
      'assets/images/post_image8.jpg',
      'assets/images/post_image9.jpg',
      'assets/images/post_image10.jpg',
      'assets/images/post_image11.jpg',
    ];

    return GridView.builder(
      padding: EdgeInsets.all(4.w),
      itemCount: photos.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 4.w,
        mainAxisSpacing: 4.h,
      ),
      itemBuilder: (context, index) {
        return Image.asset(
          photos[index],
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: AppColors.fieldSurface,
              alignment: Alignment.center,
              child: const Icon(
                Icons.image_not_supported_outlined,
                color: AppColors.textSecondary,
              ),
            );
          },
        );
      },
    );
  }
}
