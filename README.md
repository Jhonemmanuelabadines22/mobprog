# abadines_mobprog

A Flutter newsfeed interface built for Lab Activity 1A: File Structuring | Design Pattern.

## Lab Activity 1A: Discussion

The feed is split into reusable widgets and screens. `NewsfeedCard` receives its text, date, like count, and `hasImage` value as data. When `hasImage` is true, the card builds an image area; otherwise that area is omitted, so text-only posts do not leave an empty gap. The current image area is a placeholder widget and can later be replaced with an `Image.asset` or `Image.network` without changing the feed layout.

The author avatar is also a widget, using the author’s initial and a chosen color in place of a profile photo. Like, comment, and share actions are built from a reusable action-button widget. The like action updates its count when tapped. `CustomText` centralizes common text styling, `constants.dart` holds the app colors, and `HomeScreen` manages the page view and bottom navigation.

`flutter_screenutil` scales spacing and text from the reference design size so the layout adapts to different screen dimensions.

### Image Integration

`NewsfeedCard` supports two optional images: a profile photo for the author and a photo for the post. Both are passed in as asset paths, such as `assets/images/post1.jpg`, from `newsfeed_screen.dart`. The card itself doesn't store any data, so the same widget can display any post.

**Profile photo:** The `_ProfileAvatar` widget takes an optional `imagePath`. When a path is given, the `CircleAvatar` uses it as its `backgroundImage` through an `AssetImage`. When no path is given, it falls back to the author's initial on a colored background, so every post still has an avatar.

**Post photo:** The card checks `hasImage` to decide whether to build an image area at all. When `hasImage` is `true` and an `imagePath` is provided, the card displays the photo with `Image.asset`. The image is clipped to rounded corners with `ClipRRect` and cropped to fill the area with `BoxFit.cover`. Its height is set with `flutter_screenutil`, so it scales across screen sizes. If `hasImage` is `true` but no path is given, the placeholder widget appears. If `hasImage` is `false`, the image area is left out entirely, so text-only posts don't leave an empty gap.

**Setup:** Images are stored in `assets/images/` and listed under `flutter: assets:` in `pubspec.yaml`. Flutter only bundles files listed there. After adding a new image, fully restart the app, since hot reload doesn't load new assets.