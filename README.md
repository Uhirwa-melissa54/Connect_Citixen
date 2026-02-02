# Citizen Connect - Flutter Mobile App

A government/community-oriented mobile application that enables citizens to report problems to local leaders, track their status, and access community services.

## Features

### ✅ Authentication
- Login and signup screens with form validation
- Password visibility toggles
- Mock authentication (frontend-only)

### ✅ Home Dashboard
- Welcome card with app branding
- Service grid with 6 options:
  - **Problems** (fully implemented)
  - Laws (placeholder)
  - Announcements (placeholder)
  - Leaders (placeholder)
  - Community Updates (placeholder)
  - Profile (placeholder)

### ✅ Problems Feature (Main Focus)

#### Problems Dashboard
- Statistics cards showing:
  - Total problems submitted
  - Problems viewed by leaders
  - Pending problems
  - Answered problems
  - Escalated problems
- Quick actions to view all problems
- Floating action button to submit new problem

#### Submit Problem (Multi-Step Flow)
1. **Recipient Selection**: Choose who receives the report (Cell Officer, Village Leader, etc.)
2. **Category Selection**: Select problem type (Conflicts, Infrastructure, Security, Health, Education, Other)
3. **Description**: Enter title and detailed description with optional AI help (UI only)
4. **Review & Submit**: Review all information before submission

#### Problems List
- View all submitted problems
- Color-coded status badges
- Category icons
- Submission dates and recipient information

## Design

- **Material 3** design system
- **Google Fonts** (Inter) for modern typography
- **Color Palette**: Deep blues for trust, greens for success, status-specific colors
- **Responsive** layouts for all screen sizes
- **Clean UI** with rounded corners, subtle shadows, and gradient accents

## Tech Stack

- **Flutter** (Dart)
- **google_fonts**: Typography
- **flutter_svg**: Icon support
- **badges**: Notification badges
- **intl**: Date formatting

## Getting Started

### Prerequisites
- Flutter SDK (3.10.8 or higher)
- Dart SDK

### Installation

```bash
# Navigate to project directory
cd citizen_connect

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Supported Platforms
- Android
- iOS
- Windows
- macOS
- Linux
- Web

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── core/                        # Core utilities and constants
│   ├── constants/              # Colors, strings
│   ├── theme/                  # Material 3 theme
│   └── utils/                  # Data services
├── models/                      # Data models
├── features/                    # Feature modules
│   ├── auth/                   # Authentication
│   ├── home/                   # Dashboard
│   ├── problems/               # Problems feature
│   └── shared/                 # Shared widgets
```

## Important Notes

> **Frontend Only**: This is a frontend-only implementation. All data is mocked and will not persist between app restarts. No backend or API integration has been implemented.

> **Mock Data**: The app includes 4 sample problems to demonstrate the UI and functionality.

> **AI Feature**: The "Ask AI to help decide category" button is UI-only and shows an explanatory dialog.

## Screenshots

The app features:
- Clean login/signup screens
- Modern dashboard with service tiles
- Comprehensive problems tracking system
- Multi-step problem submission flow
- Color-coded status indicators

## Future Enhancements

- Backend API integration
- Real authentication system
- Push notifications
- Image attachments for problems
- Real-time status updates
- Leader response system
- Problem detail view with comments
- Search and filter functionality
- Complete implementation of Laws, Announcements, Leaders, and Profile sections

## License

This project is a demonstration/prototype application.

## Author

Built with Flutter following Material 3 design guidelines.
