# Lab 1A Boilerplate: File Structuring | Design Pattern

Starter code for Laboratory Activity 1A. Copy these files into your
Flutter project (folder `surname_mobprog`), replacing `surname` with
your own surname.

## Files

- `pubspec.yaml` - project name, flutter_screenutil 5.9.3, provider 6.1.5.
- `lib/main.dart` - app entry: ScreenUtilInit (360x690), MaterialApp,
  routes `/home` and `/newsfeed`.
- `lib/constants.dart` - shared colors from the black, red, orange, yellow,
  and cream palette.
- `lib/screens/home_screen.dart` - app bar and bottom navigation
  (Home, Notifications, Profile).
- `lib/screens/newsfeed_screen.dart` - the list of two posts, and the
  `Post` model.
- `lib/screens/profile_screen.dart` - profile header and Posts, About,
  and Photos tabs.
- `lib/widgets/custom_button.dart` - reusable Follow and Message buttons.
- `lib/widgets/custom_text.dart` - reusable text widget (DRY).
- `lib/widgets/post_card.dart` - reusable post card: avatar, name, date,
  post text, optional image, like/comment/share, "Write a comment...".
- `lib/widgets/custom_info.dart` - notification row with an image fallback.

## Your TODOs

1. In `pubspec.yaml`, replace `surname` with your own surname.
2. In `newsfeed_screen.dart`, Post 1 is YOUR post: replace 'Your Name'
   with your own name and write your own post text. Post 2 is by a
   CLASSMATE you pick: replace "Classmate's Name" with their name.
3. An image file named `post_image.png` is already in `assets/images/`
   (a placeholder). Replace it with your own image, or change the
   `imageAsset` path to your own image. If the file is missing, the card
   shows a grey placeholder instead of crashing.
   Fonts are optional: the font lines in `pubspec.yaml` are commented out.
   Add your font files to `assets/fonts/` and uncomment them to use them.
4. Do the three enhancements (image widget, avatar, widget-based
   like/comment buttons). Each one is marked with a TODO in the code.

## Run it

```
flutter pub get
flutter run
```

## Submit

Follow the Requirements for Submission in the activity file: the
discussion answer in README.md, screenshots before and after the
enhancement, and the link to your GitHub project repository.

## Lab 2A Discussion

I managed the posts and notifications by storing each one as an item in a list, with its own details such as the author, date, post text, and optional image. The newsfeed and notification screens then build a widget for each item from those lists. This keeps the content organized and makes it easier to add or update items without writing a separate widget for every post or notification.

One challenge was displaying many items without the screen overflowing. I addressed this by using scrollable lists so users can move through all the posts and notifications. Another challenge was handling posts with and without images. I made the image optional so posts without one display normally, while posts with an image show it in the feed. Keeping the data separate from the display widgets also helped make the screens easier to maintain.

## Lab 3A Discussion

I added the Profile screen to the app’s existing bottom navigation bar so it can be opened alongside the Home and Notifications screens. I used reusable widgets to build the screen: the custom button for Follow and Message, and the post card to show posts on both the newsfeed and profile. The tab bar organizes the profile into Posts, About, and Photos. I used a GridView to display the photos and added a short description to the About tab.

One challenge was handling images that might come from either local assets or network URLs. I addressed this by checking whether an image value is provided and showing a placeholder if it is empty or fails to load. This lets the newsfeed and notification screens display images safely without disrupting the layout.
