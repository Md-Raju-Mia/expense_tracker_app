# Expense Tracker App 💰

A practical and impressive Expense Tracker application built with Flutter. This app helps users manage their financial health by tracking income and expenses with real-time data visualization and local persistence.

## 1. What the app is
The **Expense Tracker App** is a personal finance management tool that allows users to:
* **Add Income & Expenses**: Quickly record transactions with titles, amounts, and dates.
* **Category-wise Tracking**: Organize spending into categories like Food, Transport, Shopping, etc.
* **Real-time Balance**: Instantly see your total balance, total income, and total expenses on a beautiful dashboard.
* **Spending Analysis**: Visualize spending habits using a dynamic Donut Chart with percentage breakdowns.
* **Local Persistence**: All data is stored locally on the device, ensuring privacy and offline availability.

## 2. How it looks
Here are some previews of the application:

| Dashboard View | Add Transaction |
| :---: | :---: |
| ![Home Screen](lib/screenshots/home_screen_preview.png) | ![Add Transaction](lib/screenshots/add_transaction_preview.png) |

| Recent Transactions | Income Preview |
| :---: | :---: |
| ![Transactions](lib/screenshots/recent_transactions.png) | ![Add Income](lib/screenshots/add_income_preview.png) |

## 3. Architecture Followed
The project follows a **Provider-based Architecture** with a clear separation of concerns:

*   **Models**: Defines the data structure (`Expense` and `ExpenseCategory`).
*   **Database**: Handles low-level data persistence using SQLite (`DBHelper`).
*   **Providers**: Manages the application state and business logic, acting as a bridge between the database and the UI.
*   **Screens/UI**: Contains the visual elements and user interaction logic.

## 4. What we learned from this project
*   **Local Data Persistence**: Implementing CRUD operations using `sqflite` for reliable local storage.
*   **State Management**: Efficiently managing app-wide state using the `Provider` package to avoid "prop drilling."
*   **Data Visualization**: Creating complex charts using `fl_chart` and customizing them for better readability.
*   **Modern UI/UX**: Utilizing `Material 3`, `Slivers`, and `CustomScrollView` to create a premium, smooth-scrolling experience.
*   **Clean Code Practices**: Solving "Async Gaps" and following Dart Analysis lints for production-grade code.

## 5. Keyword Definitions & Descriptions
*   **`sqflite`**: A Flutter plugin for SQLite, a self-contained, high-reliability, embedded, SQL database engine. Used here for saving transactions.
*   **`provider`**: A wrapper around `InheritedWidget` to make state management easier and more reusable.
*   **`fl_chart`**: A powerful Flutter chart library used for creating the Spending Analysis donut chart.
*   **`intl`**: A package that provides internationalization and localization facilities, used for formatting currency and dates.
*   **`Slivers`**: Specialized portions of a scrollable area that can change their behavior (like the summary card shrinking on scroll).
*   **`MultiProvider`**: A widget that improves readability and reduces boilerplate when providing multiple objects to the widget tree.
*   **`ChangeNotifier`**: A class included in the Flutter SDK that provides change notifications to its listeners.
*   **`Consumer`**: A widget from the Provider package that rebuilds only the parts of the UI that depend on the data being provided.

## 6. Flow of Architecture Pattern
1.  **User Action**: User interacts with the UI (e.g., adds an expense).
2.  **Provider Call**: The UI calls a method in the `ExpenseProvider`.
3.  **Database Operation**: The Provider interacts with the `DBHelper` to perform a database operation (Create, Read, Update, or Delete).
4.  **State Update**: Once the database confirms the change, the Provider updates its local list of expenses.
5.  **Notification**: The Provider calls `notifyListeners()`.
6.  **UI Rebuild**: All `Consumer` widgets listening to that Provider rebuild automatically with the fresh data.
