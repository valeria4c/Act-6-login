# Blueprint

## Overview

This document outlines the structure and features of the Studio Mochi mobile application. The app is designed to help users manage their photography sessions.

## Project Structure

*   `lib/main.dart`: The main entry point of the application.
*   `test/widget_test.dart`: Contains widget tests for the application.

## Features

### Version 1.2

*   **Image Style**: The circular image on the `WelcomeScreen` was replaced with a smaller, squared image with rounded corners for a more modern look.

### Version 1.1

*   **Layout Fix**: Replaced the `Column` widget with a `ListView` in the `WelcomeScreen` to prevent layout overflows on smaller screen sizes.
*   **Test Fix**: Added the `network_image_mock` dependency to the project and used it in the widget test to prevent network errors when testing widgets that display network images.

### Version 1.0

*   **Welcome Screen**: A screen that welcomes users to the app and provides options to log in or register.
*   **Login Screen**: A screen where users can enter their credentials to log in.
*   **Registration Screen**: A screen where new users can create an account.
*   **Styling**: The app uses a custom theme with a specific color scheme and button styles.
*   **Error Resolution**: Fixed a `RenderFlex overflowed` error on the `WelcomeScreen` by wrapping the content in a `SingleChildScrollView`.
*   **Image Integration**: Replaced a placeholder icon on the `WelcomeScreen` with a network image.