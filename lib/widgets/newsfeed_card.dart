import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import 'custom_text.dart';

class NewsfeedCard extends StatefulWidget {
  const NewsfeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.avatarPath,
    this.imagePath,
    this.avatarColor = const Color(0xFF4267B2),
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? avatarPath;
  final String? imagePath;
  final Color avatarColor;

  @override
  State<NewsfeedCard> createState() => _NewsfeedCardState();
}

class _NewsfeedCardState extends State<NewsfeedCard> {
  late int _likes = widget.numOfLikes;
  bool _liked = false;

  void _toggleLike() {
    setState(() {
      _liked = !_liked;
      _likes += _liked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.fromLTRB(12.w, 8.h, 12.w, 8.h),
      elevation: 1.5,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.r)),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: EdgeInsets.all(14.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _ProfileAvatar(name: widget.userName, 
                color: widget.avatarColor,
                imagePath: widget.avatarPath,
                 ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(widget.userName, fontSize: 16.sp, fontWeight: FontWeight.w700),
                      SizedBox(height: 2.h),
                      Row(
                        children: [
                          CustomText(widget.date, fontSize: 12.sp, color: AppColors.muted),
                          SizedBox(width: 5.w),
                          Icon(Icons.public, size: 14.sp, color: AppColors.muted),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'More options',
                  visualDensity: VisualDensity.compact,
                  onPressed: () {},
                  icon: const Icon(Icons.more_horiz),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            CustomText(widget.postContent, fontSize: 14.sp),
            if (widget.hasImage) ...[
              SizedBox(height: 10.h),
              widget.imagePath != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(10.r),
                      child: Image.asset(
                        widget.imagePath!,
                        width: double.infinity,
                        height: 500.h,
                        fit: BoxFit.cover,
                      ),
                    )
                  : const _ImagePlaceholder(),
            ],
            SizedBox(height: 10.h),
            Row(
              children: [
                Icon(Icons.thumb_up, size: 16.sp, color: _liked ? AppColors.facebookBlue : AppColors.actionBlue),
                SizedBox(width: 6.w),
                CustomText('$_likes', fontSize: 12.sp, color: AppColors.actionBlue),
                const Spacer(),
                CustomText('12 comments', fontSize: 12.sp, color: AppColors.muted),
              ],
            ),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: const Divider(height: 1, color: AppColors.divider),
            ),
            Row(
              children: [
                Expanded(
                  child: _PostActionButton(
                    icon: _liked ? Icons.thumb_up : Icons.thumb_up_outlined,
                    label: _liked ? 'Liked' : 'Like',
                    isActive: _liked,
                    onPressed: _toggleLike,
                  ),
                ),
                Expanded(
                  child: _PostActionButton(
                    icon: Icons.mode_comment_outlined,
                    label: 'Comment',
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Comments are not available in this demo.')),
                    ),
                  ),
                ),
                Expanded(
                  child: _PostActionButton(
                    icon: Icons.reply,
                    label: 'Share',
                    onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Post ready to share.')),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8.h),
            Row(
              children: [
                _ProfileAvatar(name: 'You', color: AppColors.facebookBlue, radius: 15.r),
                SizedBox(width: 8.w),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: CustomText('Write a comment...', fontSize: 12.sp, color: AppColors.muted),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10.h),
            const CustomText('View comments', fontSize: 13, fontWeight: FontWeight.w700),
          ],
        ),
      ),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({
    required this.name,
    required this.color,
    this.radius = 22,
    this.imagePath,
  });

  final String name;
  final Color color;
  final double radius;
  final String? imagePath;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: radius,
      backgroundColor: color.withValues(alpha: 0.12),
      backgroundImage: imagePath != null ? AssetImage(imagePath!) : null,
      child: imagePath != null
          ? null
          : Text(
              name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase(),
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
                fontSize: radius * 0.8,
              ),
            ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.55,
      child: CustomPaint(
        painter: _PlaceholderPainter(),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.image_outlined, size: 38.sp, color: AppColors.muted),
              SizedBox(height: 5.h),
              CustomText('Photo placeholder', fontSize: 12.sp, color: AppColors.muted),
            ],
          ),
        ),
      ),
    );
  }
}

class _PlaceholderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFD7DCE3)
      ..strokeWidth = 1;
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFFF0F2F5));
    canvas.drawLine(Offset.zero, Offset(size.width, size.height), paint);
    canvas.drawLine(Offset(size.width, 0), Offset(0, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PostActionButton extends StatelessWidget {
  const _PostActionButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    this.isActive = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final color = isActive ? AppColors.facebookBlue : AppColors.muted;
    return TextButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 17.sp, color: color),
      label: FittedBox(
        fit: BoxFit.scaleDown,
        child: CustomText(label, fontSize: 12.sp, color: color, fontWeight: FontWeight.w600),
      ),
      style: TextButton.styleFrom(
        foregroundColor: color,
        minimumSize: Size(0, 38.h),
        padding: EdgeInsets.symmetric(horizontal: 3.w),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}
