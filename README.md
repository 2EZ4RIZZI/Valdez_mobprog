# Valdez Connect

Valdez Connect is a Flutter social feed app for the Valdez Mobprog laboratory
activities. The Lab 2A update adds a dynamic newsfeed, a scrollable
notifications screen, tab-based navigation, app branding, and a custom color
palette.

## Lab Activity 2A: Discussion

I managed the posts and notifications by keeping their content in lists and
using `ListView.builder` and `ListView.separated` to create the rows from that
data. This keeps content separate from presentation, makes it straightforward
to add or edit entries, and lets long lists scroll without building every row
at once. Each post has its own author, text, date, engagement counts, and
optional image path; the post image is rendered only when a path is present.

The main challenges were making long lists scroll instead of overflowing,
handling posts with and without images, and keeping the navigation title in
sync with the selected tab. I addressed these by using Flutter's lazy list
widgets, a nullable image field with conditional rendering, and one selected
tab index to choose both the page and its AppBar title. I also reused the
existing `CustomText` widget for notification content, added navigation
destinations, reused newsfeed profile assets for notification avatars, and
updated the app branding and shared colors.

## Project structure

- `lib/screens/newsfeed_screen.dart` contains the ten post records.
- `lib/screens/notification_screen.dart` contains twenty notifications and
  builds the scrollable list.
- `lib/widgets/` contains reusable post, notification, and text widgets.
- `lib/constants.dart` contains the Valdez Connect black-and-gray palette.

## Run

```shell
flutter pub get
flutter run
```
