# MyBank – iOS Banking Application

## Overview

MyBank is a simplified retail banking iOS application developed using Swift and SwiftUI as part of an iOS coding assessment.

The application demonstrates mock authentication, customer information retrieval through a REST API, account summaries, tab-based navigation, session management, and unit testing.

## Features

- Native iOS Launch Screen
- Mock login authentication
- Input validation and error handling
- Persistent login session
- Customer information retrieved from JSONPlaceholder API
- Locally mocked banking account information
- Home, Payments, Cards, and Profile tabs
- Logout functionality
- Loading and error states with retry support
- Unit tests using XCTest

## Mock Login Credentials

- **Username:** `testuser`
- **Password:** `Password123`

These credentials are provided for demonstration purposes only.

## API Integration

**Endpoint:**

GET https://jsonplaceholder.typicode.com/users

The application retrieves customer information from the API and uses the first returned user as the mock signed-in customer.

The following customer details are displayed:

- Name
- Username
- Email

Banking account information is locally mocked because the public API does not provide banking account data.

## Architecture

The application follows the MVVM architecture with Repository and Service layers to maintain separation of concerns.

- **Views:** SwiftUI user interface components.
- **ViewModels:** Screen-related state management and business logic.
- **Models:** Customer and Account data models.
- **Services:** API communication using URLSession.
- **Repositories:** Data retrieval abstraction between the ViewModels and Services.
- **App:** Application state management and root navigation.

## Technologies Used

- Swift
- SwiftUI
- MVVM Architecture
- URLSession
- async/await
- Observation Framework
- UserDefaults
- XCTest
- Xcode

**External Dependencies:** No third-party dependencies are required.

## Dependency Injection

Dependencies are injected through initializers using protocol-based abstractions.

This approach improves testability and allows mock services to be used during unit testing without depending on live network requests.

## Unit Testing

The project includes six unit tests covering authentication and customer data retrieval.

**LoginViewModelTests**

- Valid credentials
- Invalid credentials
- Empty username
- Empty password

**CustomerRepositoryTests**

- Successful customer retrieval
- API failure handling

## Build and Run Instructions

1. Clone the GitHub repository.
2. Open `BankingApp.xcodeproj` in Xcode.
3. Select an iPhone simulator.
4. Build and run the application.
5. Log in using the mock credentials provided above.

## Limitations

- Authentication is mocked; no real banking authentication is implemented.
- Account numbers and balances are sample data.
- JSONPlaceholder is used as a demonstration API.
- No real banking transactions or payment processing are supported.

## Disclaimer

This application is developed for demonstration and assessment purposes only. It is not intended for real banking operations.
