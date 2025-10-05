# 🍽️ Nestafar Food Delivery Assignment App

This is a **Flutter-based Food Delivery Assignment App** developed for **Nestafar Company**.  
It demonstrates a complete **food ordering workflow** — from browsing restaurants and menus to placing an order and confirming checkout — using the **BLoC architecture**, **clean modular design**, and **integration testing**.

---

## 🚀 Features

- Browse nearby restaurants and their menus  
- Add/remove items from the cart  
- Proceed to checkout and confirm an order  
- Simulated backend with delay and error conditions  
- Robust **BLoC** state management  
- End-to-end **integration test** verifying the entire workflow  

---

## 🧱 Project Structure

```
lib/
 ├── blocs/                   # Business logic components (Cart, Menu, Restaurant)
 ├── models/                  # Data models (MenuItem, Restaurant, Order)
 ├── repositories/            # Simulated backend data source
 ├── ui/
 │    └── screens/            # App screens (Home, Cart, Checkout, etc.)
 └── main.dart                # Entry point of the application
```

---

## ⚙️ Setup & Run

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Run the App
To launch the app on an emulator or connected device:
```bash
flutter run
```

You can also target a specific platform:
```bash
flutter run -d chrome        # Web
flutter run -d emulator-5554 # Android
```

---

## 🧪 Integration Test

A complete end-to-end test simulating the **food delivery workflow** is included.

### Run Integration Test:
```bash
flutter test integration_test/food_delivery_workflow_test.dart
```

This test covers:
- Loading restaurants and menus  
- Adding items to the cart  
- Performing checkout  
- Verifying order confirmation  

---

## 🍔 Food Repository (Simulated Backend)

The app uses a **repository layer** to simulate data fetching as if it were coming from a remote server.  
This allows testing real-world scenarios like latency and failures — without any external API dependency.

### 📄 File: `lib/repositories/food_repository.dart`

#### Structure & Behavior

- **Abstract Interface:**
  ```dart
  Future<List<Restaurant>> fetchNearbyRestaurants();
  Future<List<MenuItem>> fetchMenu(String restaurantId);
  Future<Order> placeOrder(Order order);
  ```
  Defines the essential data interactions.

- **InMemoryFoodRepository Implementation:**
  - Seeds a few sample restaurants and menu items into memory.
  - Provides simulated network calls for all operations.
  - Introduces random latency and possible network errors for realism.

- **Simulated Network Delay & Errors:**
  ```dart
  Future<T> _simulateNetwork<T>(T Function() fn, {int minMs = 300, int maxMs = 900}) async {
      final delay = Duration(milliseconds: minMs + (maxMs - minMs) ~/ 2);
      await Future.delayed(delay);
      // Random simulated network error
      if (DateTime.now().millisecondsSinceEpoch % 7 == 0) {
        throw RepositoryException('Network error: failed to reach server');
      }
      return fn();
  }
  ```
  - Adds a delay between **300–900ms** to simulate real API response time.  
  - Occasionally throws a `RepositoryException` when the current epoch time modulo 7 equals 0, mimicking network instability.

This mechanism makes integration tests and UI responses feel realistic — allowing developers to validate retry logic, error handling, and loading states without needing a real backend.

---
## ScreenShots
<img src="assets/screenshots/home_screen_1.png" width="144" height="288"/> &nbsp;&nbsp; <img src="assets/screenshots/home_screen_2.png" width="144" height="288"/> &nbsp;&nbsp; <img src="assets/screenshots/restaurant_detail_screen_1.png" width="144" height="288"/> &nbsp;&nbsp; <img src="assets/screenshots/restaurant_detail_screen_2.png" width="144" height="288"/> 
<img src="assets/screenshots/cart_screen_1.png" width="144" height="288"/> &nbsp;&nbsp; <img src="assets/screenshots/checkout_screen_1.png" width="144" height="288"/> &nbsp;&nbsp; <img src="assets/screenshots/order_confirmation_screen_1.png" width="144" height="288"/>

## 🧰 Tech Stack

- **Flutter** (Dart)  
- **BLoC Pattern** for state management  
- **Integration Testing** with `integration_test`  
- **Repository Pattern** for data abstraction  
- **In-memory simulated backend** for development and testing  

---

## 🏁 Notes

- This project was built as part of an **assignment for Nestafar Company**.  
- The focus is on **architecture, workflow correctness, testing, and simulated backend behavior**.  
- Make sure you have the **Flutter SDK** installed and your **device/emulator configured** before running tests or launching the app.
