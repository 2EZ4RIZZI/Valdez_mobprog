# CampusLoop

CampusLoop is a Flutter social feed app for the Valdez Mobprog laboratory
activities. The Lab 2A update adds a dynamic newsfeed, a scrollable
notifications screen, tab-based navigation, app branding, and a custom color
palette.

## Lab Activity 2A: Discussion

I managed the posts and notifications by keeping their content in typed lists
and using `ListView.builder` and `ListView.separated` to create each row from
the corresponding data. This keeps the data separate from the presentation,
makes it straightforward to add or edit entries, and allows both screens to
scroll without building every row at once. Each post has its own author, text,
date, like/comment/share counts, and optional image path; the image widget is
only included when that path is present.

The main challenges were making long lists scroll instead of overflowing,
handling posts with and without images, and keeping the navigation title in
sync with the selected tab. I addressed these by using Flutter's lazy list
widgets, a nullable image field with a conditional image widget, and a single
selected-tab index to choose both the page and its AppBar title. I also used
the existing reusable `CustomText` widget for notification content, added
three navigation destinations beyond the feed, and changed the app branding
and shared colors in the existing constants file.

## Project structure

- `lib/screens/newsfeed_screen.dart` stores the ten post records and builds
  their feed.
- `lib/screens/notification_screen.dart` stores twenty notification records
  and builds the scrollable notification list.
- `lib/widgets/` contains the reusable post, notification, and text widgets.
- `lib/constants.dart` contains the shared CampusLoop color palette.

## Run

```shell
flutter pub get
flutter run
```
