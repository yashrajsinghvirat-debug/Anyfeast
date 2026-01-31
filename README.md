# AnyFeast Onboarding Prototype

A Flutter prototype demonstrating UX thinking and clean frontend execution for a design-heavy internship assignment.

## Project Overview

This standalone Flutter project implements a 3-screen onboarding flow that addresses the complexity of current food delivery apps by focusing on gradual feature introduction and user comfort.

## Onboarding Flow

### Screen 1 - Welcome
- **Title**: "Cooking made simple, personalised for you"
- **Subtitle**: Discover delicious recipes and meal kits tailored to your taste
- **Action**: Primary "Next" button
- **Visual**: Clean illustration placeholder

### Screen 2 - Feature Benefits
- **Title**: "What makes AnyFeast special"
- **Features**: 3 benefits with icons:
  - 🍽️ Personalised recipes (based on taste preferences)
  - 📅 Smart meal planning (save time with weekly plans)
  - 🌱 Eco-friendly meal kits (sustainable cooking solutions)
- **Action**: Primary "Continue" button

### Screen 3 - Optional Personalisation
- **Title**: "Personalise your experience"
- **Subtitle**: Your preferences help us recommend better recipes and meals
- **Actions**: 
  - Primary: "Set Preferences" → Preferences screen
  - Secondary: "Skip for now" → Home screen

## Design Principles

- **Reduced Cognitive Load**: Simple, clean interface with minimal text
- **Gradual Introduction**: Features introduced progressively
- **Clear Visual Hierarchy**: One primary action per screen
- **User Control**: Optional personalization with clear skip option
- **Minimal Onboarding**: Only 3 screens to completion

## Technical Implementation

- **Framework**: Flutter
- **Navigation**: PageView with smooth transitions and indicators
- **Structure**: Clean widget separation
- **Dependencies**: Only Flutter core libraries
- **Target Platform**: Flutter Web (Chrome)

## Design System

- **Background**: White (clean, focused)
- **Primary Color**: Orange (#FF9800) (warm, appetizing)
- **Typography**: High contrast, readable
- **Spacing**: Consistent padding (24px horizontal, 40px vertical)
- **Components**: Rounded corners, modern feel

## Running the Project

### Prerequisites
1. Install Flutter SDK from https://flutter.dev/docs/get-started/install
2. Run `flutter doctor` to verify installation
3. Ensure Chrome is installed for web development

### Setup and Run
```bash
cd anyfeast_onboarding
flutter pub get
flutter run -d chrome
```

## Project Structure

```
lib/
├── main.dart                    # App entry point & routing
├── screens/
│   ├── onboarding_screen.dart   # Main onboarding flow with PageView
│   ├── home_screen.dart         # Dummy home screen
│   └── preferences_screen.dart  # Dummy preferences screen
└── widgets/
    └── onboarding_page.dart     # Reusable onboarding page widget
```

## UX Design Decisions

### Navigation Flow
- **PageView**: Smooth swipe transitions between screens
- **Page Indicators**: Visual progress tracking
- **Route-based Navigation**: Clean separation to dummy screens
- **User Autonomy**: Clear escape routes (skip options)

### Visual Design
- **Color Psychology**: Orange evokes warmth, energy, and appetite
- **Typography Hierarchy**: Clear distinction between titles, subtitles, and body text
- **Iconography**: Meaningful icons for quick feature understanding
- **White Space**: Adequate breathing room for reduced cognitive load

### User Experience
- **Progressive Disclosure**: Features revealed gradually
- **Single Action Principle**: One primary action per screen
- **Comfort First**: No forced personalization
- **Clear Feedback**: Visual indicators and smooth transitions

## Key Features Demonstrated

1. **Clean Widget Architecture**: Separated concerns with reusable components
2. **Smooth Animations**: Page transitions and indicator animations
3. **Responsive Design**: Works on different screen sizes
4. **Type Safety**: Proper Dart typing throughout
5. **Code Quality**: Following Flutter best practices

## Design Thinking Evidence

This prototype demonstrates strong design thinking by:

- **Problem Identification**: Addresses feature overwhelm in existing apps
- **User-Centered Approach**: Focuses on first-time user experience
- **Iterative Design**: Clear progression from welcome to personalization
- **Accessibility**: High contrast text and clear visual hierarchy
- **Scalability**: Clean code structure for future enhancements

## Future Enhancements

- User testing and feedback integration
- A/B testing different messaging
- Enhanced animations and micro-interactions
- Accessibility improvements (screen reader support)
- Integration with actual backend services

## Success Metrics

This onboarding flow aims to improve:
- User completion rates
- Time-to-first-action
- User understanding of core features
- Overall user satisfaction
- Reduced support queries
