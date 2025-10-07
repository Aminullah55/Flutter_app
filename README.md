# Assets Directory

This directory contains all the static assets used in the application.

## Structure

- `fonts/` - Font files
  - Vazirmatn-Regular.ttf
  - Vazirmatn-Medium.ttf
  - Vazirmatn-Bold.ttf

- `images/` - Image files
  - logo.png
  - welcome_image.png
  - placeholder.png

- `icons/` - Icon files
  - field_icons/
    - medicine.svg
    - engineering.svg
    - law.svg
    - etc.
  - subject_icons/
    - anatomy.svg
    - physics.svg
    - etc.
  - app_icons/
    - home.svg
    - bookmark.svg
    - settings.svg
    - etc.

## Usage

To use these assets in the application, make sure they are properly referenced in the `pubspec.yaml` file under the `flutter:` section.

```yaml
flutter:
  assets:
    - assets/images/
    - assets/icons/
```

And then import and use them in your Dart code:

```dart
Image.asset('assets/images/logo.png')
```

For SVG files, use the flutter_svg package:

```dart
SvgPicture.asset('assets/icons/app_icons/home.svg')
```