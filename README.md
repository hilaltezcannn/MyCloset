# MyCloset 👗

I built a closet app. You can add your clothes with photos, create outfits and get a random outfit suggestion. The app's interface is in Turkish.

## Screenshots

| My Closet | New Outfit | My Outfits | Suggestion |
| :---: | :---: | :---: | :---: |
| <img src="Screenshots/closet.png" width="200"> | <img src="Screenshots/add-outfit.png" width="200"> | <img src="Screenshots/outfits.png" width="200"> | <img src="Screenshots/suggestion.png" width="200"> |

## Features

- 📸 **Add clothes**: choose a photo from the gallery and enter the name, color, fabric and category
- 👚 **Closet grid**: see all your clothes with photos in two columns
- 🔵 **Category filter**: tap a category to see only those clothes
- ✨ **Outfits**: choose clothes from your closet and save them as an outfit
- 🎲 **Random suggestion**: the app picks a top, a bottom, a coat and shoes for you, and you can save the outfit if you like it
- 🗑️ **Delete**: long press on a piece of clothing or an outfit to delete it
- 💾 **Saved automatically**: your clothes and outfits stay after you close the app

## Tech Stack

- **SwiftUI** for all screens
- **SwiftData** (`@Model`, `@Query`) to save clothes and outfits
- **@Relationship** for a many-to-many relationship: one piece of clothing can be in many outfits
- **PhotosPicker** to choose photos, stored with `@Attribute(.externalStorage)`
- **LazyVGrid** for the photo grid
- **TabView**, **NavigationStack** and `.sheet` for navigation
- `.contextMenu` for the long press menu

## Getting Started

1. Clone the repository
2. Open `MyCloset.xcodeproj` in Xcode
3. Run the app on a simulator or device (`⌘R`)
