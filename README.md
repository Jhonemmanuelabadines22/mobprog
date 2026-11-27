# abadines_mobprog

A Flutter newsfeed interface built for Lab Activity 1A: File Structuring | Design Pattern.

## Lab Activity 1A: Discussion

The feed is split into reusable widgets and screens. `NewsfeedCard` receives its text, date, like count, and `hasImage` value as data. When `hasImage` is true, the card builds an image area; otherwise that area is omitted, so text-only posts do not leave an empty gap. The current image area is a placeholder widget and can later be replaced with an `Image.asset` or `Image.network` without changing the feed layout.

The author avatar is also a widget, using the author’s initial and a chosen color in place of a profile photo. Like, comment, and share actions are built from a reusable action-button widget. The like action updates its count when tapped. `CustomText` centralizes common text styling, `constants.dart` holds the app colors, and `HomeScreen` manages the page view and bottom navigation.

`flutter_screenutil` scales spacing and text from the reference design size so the layout adapts to different screen dimensions.
