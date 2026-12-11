# alejandro_mobprog

Lab Activity 1A: File Structuring | Design Pattern

A Flutter app that looks like a Facebook feed. The app bar says "facebook"
in blue, the bottom navigation bar has Home and Notifications, and the feed
has two posts: mine and a classmate's.

## Project structure

```
lib/
|-- screens/   home_screen.dart, newsfeed_screen.dart
|-- widgets/   custom_text.dart, newsfeed_card.dart
|-- constants.dart
|-- main.dart
```

## Run it

```
flutter pub get
flutter run
```

## Lab Activity 1: discussion

**Discussion question:** Discuss how you integrate the Image to the
newsfeed_card.dart and make it dynamic whether it has image or not.

**Answer:**
I added an optional image path to the post data. In `newsfeed_screen.dart`
the `Post` model has a nullable field, `String? imageAsset`. A post with an
image (the classmate's post) gives it a path such as
`assets/images/post_image.png`. A post without an image (my post) leaves it
as `null`. The screen passes this value to `NewsFeedCard`, which also
declares it as nullable (`final String? imageAsset;`).

Inside `newsfeed_card.dart`, I moved the image area into its own widget,
`PostImage`, which uses the `Image.asset` widget with `width: double.infinity`,
a fixed height, and `BoxFit.cover` so the picture fills the card. It is
wrapped in `ClipRRect` for rounded corners.

To make it dynamic, the card uses a collection `if` in the Column's children:

```dart
if (imageAsset != null) PostImage(imageAsset: imageAsset!),
```

When `imageAsset` is not `null`, the `PostImage` widget is built and the image
is displayed. When it is `null`, nothing is added to the Column, so the card
simply has no image area and the layout closes up with no empty space. The
`PostImage` widget also has an `errorBuilder`, so if the file path is wrong or
the file is missing, a grey "Post image" placeholder is shown instead of the
app crashing. The image folder is declared under `assets:` in `pubspec.yaml`
so Flutter can load it.

The other enhancements:
- **Avatar:** a `CircleAvatar` with `backgroundImage: AssetImage(...)`, falling
  back to a person icon when no avatar is given.
- **Like / Comment / Share:** a reusable, widget-based `ActionButton`
  (an `InkWell` with an icon and label). Like turns blue when tapped.

## Git

```
git checkout -b lab_act1
git add .
git commit -m "lab_act1"
git push
```

## Lab Activity 2: discussion

**How I managed the posts and notifications efficiently:**
I stored the data in lists and built the screens from them instead of writing each widget by hand. The newsfeed uses a `List<Post>` with 10 posts, and each `Post` has its own author, date, text, likes, comments, shares and an optional image (`String? imageAsset`). The notifications use a `List<NotificationData>` with 20 items and a `ListView.separated` that builds one `Notification` widget per item, with a `Divider` between rows. This keeps the code short, and adding another post or notification is only one more entry in a list. A `ListView` also builds rows only as they scroll into view, so it stays fast and scrolls without overflowing, unlike a `Column`.

**Enhancements and challenges:**
- **Enhancement 1 (dynamic posts):** I added comments and shares to the `Post` model and passed them to `NewsFeedCard`, so every post has its own values and date. The image shows only when `imageAsset` is not null.
- **Enhancement 2 (dynamic AppBar title):** I made a `_titles` list and used `_titles[_selectedIndex]`, so the title changes with the selected tab.
- **Enhancement 3 (more bottom items):** I added Friends and Menu. Challenge: with more than three items the labels disappeared, so I set `type: BottomNavigationBarType.fixed`.
- **Enhancement 4 (app name):** I stored the name in one constant, `appName`, in `constants.dart`, and used it in `main.dart` and the AppBar.
- **Enhancement 5 (colors):** I changed the values in `AppColors` and kept the same names, so no screen needed to change.
- **Challenge with the Notification widget:** Flutter already has a class named `Notification`, so I imported my widget with an alias (`as notif`) to avoid the name clash.
- **Challenge with overflow:** A `Column` with 20 notifications overflows the screen, so I replaced it with a `ListView`.

## Lab Activity 3: discussion

**How did you integrate the widgets to another screen?**
I created `ProfileScreen` as a separate screen and added it to the `_pages`
list and the BottomNavigationBar of `home_screen.dart`, so it opens like the
Home and Notifications tabs. Inside the Profile screen I reused my own widgets:
`CustomButton` (Follow/Message), `CustomText` (all texts), `PostCard` (renamed
from newsfeed_card) for the wall posts using the same `Post` model, and
`CustomInformation` (renamed from notification) for the About tab. The Photos
tab uses `GridView.count` with 2 columns.

**What challenges did you encounter and how did you address them?**
1. Class name clash: my `Notification` class conflicted with Flutter's built-in
   `Notification`, so it needed an import prefix. Renaming it to
   `CustomInformation` fixed this.
2. Images came from assets, network links, or were empty. I made one helper,
   `smartImage()`, in `constants.dart` that checks the value and shows a
   fallback when it is empty or fails to load, and used it in the post card,
   the info widget, and the photo grid.
3. A TabBarView inside a scroll view caused height problems. I used a
   TabController and showed the selected tab's content below the TabBar, with
   the GridView set to `shrinkWrap: true` and `NeverScrollableScrollPhysics`.
4. Renaming files broke imports. I renamed in VS Code so imports updated, then
   fixed the remaining ones by hand.