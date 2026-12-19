# Daylist - Daily Planner Todo App

## AI Usage - Justification

AI was used to write this readme file - for efficient time use.

AI was used to write some code in the widgets - for better quality code.

AI was used to debug and fix syntax errors during review - to fix bugs I didn't understand.

AI was used to consult while I was building the app, specifically it was used to search through the documentation and find best practices.

## 🎥 Demo Video

Watch the app in action: [Loom Video Demo](https://www.loom.com/share/65f300514ce447c3a417063f8e1afbb2)


## ✅ Completed Implementation

### Core Features
- ✅ Today screen with daily progress tracking
- ✅ Circular progress indicator showing completion percentage
- ✅ Task list with "To do" and "Completed" sections
- ✅ Add new tasks with name, due date, and notes
- ✅ Toggle task completion (tap circle)
- ✅ Swipe to delete tasks
- ✅ **Undo delete with SnackBar (4-second window)**
- ✅ Local persistence using SharedPreferences
- ✅ Empty state when no tasks exist

### Technical Stack
- **State Management**: Provider
- **Persistence**: SharedPreferences
- **Fonts**: Google Fonts (Inter)
- **Date Formatting**: intl package

### Project Structure
```
lib/
├── main.dart                  # App entry point with Provider setup
├── theme.dart                 # Colors and theme configuration
├── models/
│   └── task.dart             # Task data model with JSON serialization
├── providers/
│   └── task_provider.dart    # State management and data persistence
├── screens/
│   ├── today_screen.dart     # Main home screen
│   └── new_task_screen.dart  # Add task screen
└── widgets/
    ├── app_header.dart       # Daylist logo and title header
    ├── progress_card.dart    # Daily progress card with circular indicator
    ├── section_header.dart   # "To do" / "Completed" headers with count
    ├── task_tile.dart        # Individual task item
    ├── task_card.dart        # White rounded container with tasks
    ├── primary_button.dart   # Purple "New task" / "Save task" button
    └── due_date_selector.dart # Today/Tomorrow/No date selector

```

### Key Features Explained

1. **Date Logic**
   - Tasks with "Today" or no date appear immediately
   - Tasks with "Tomorrow" are saved but hidden until tomorrow
   - Overdue tasks also appear on Today screen

2. **Persistence**
   - All tasks saved to SharedPreferences
   - Automatic save on add/toggle/delete
   - Data loads on app startup

3. **Animations**
   - Progress ring animates on value change
   - Checkmark circle animates on toggle
   - Due date selector slides smoothly

4. **Design Details**
   - Inter font family throughout
   - 60 character limit on task names
   - Strikethrough on completed tasks
   - Red swipe-to-delete background
   - Smooth transitions and micro-interactions

5. **Delete & Undo**
   - Swipe any task left to delete
   - SnackBar appears with "Task deleted" message
   - Yellow "UNDO" button gives 4-second window to restore
   - Task restored to exact original position
   - Previous SnackBars cleared to avoid stack-up

## 🚀 Running the App

```bash
# Get dependencies
flutter pub get

# Run on device/emulator
flutter run

# Run in release mode (optimized)
flutter run --release

# Build APK
flutter build apk --release
```

## 🧪 Testing Checklist

- [x] Add a task → appears in "To do" section
- [x] Tap circle → task moves to "Completed"
- [x] Swipe task left → deletes with red background
- [x] Delete task → SnackBar shows "Task deleted" with Undo button
- [x] Tap Undo → task restored to original position
- [x] Empty name → shows validation error
- [x] Long task title → shows ellipsis, no overflow
- [x] Set to "Tomorrow" → shows snackbar, hidden from today
- [x] Close and reopen app → data persists
- [x] No tasks → shows empty state message
- [x] Progress ring updates correctly

## 📝 Notes

- First run may take longer as Google Fonts downloads
- All validation and error states implemented
- Keyboard scrolling works correctly on New Task screen
- Design matches Figma mockup provided
- **Undo feature**: 4-second window to restore deleted tasks via SnackBar

Built following the 8-hour build guide with all features complete.
