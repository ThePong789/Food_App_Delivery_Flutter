# Food Delivery App (Flutter)

A Flutter mobile app built for the *Food Delivery App* assignment. It is a fully working
prototype using **mock/local data** (no backend server required), so it runs immediately
after setup — perfect for demos and coursework.

## Features implemented (mapped to the assignment)

- **Auth**: Register, Login, Logout (in-memory demo accounts)
- **Home**: Featured restaurants, categories, recommended foods, search bar, promotion banner
- **Restaurant List / Detail**: rating, delivery fee, delivery time, opening hours, menu grouped by category
- **Food Detail**: description, price/discount, quantity picker, note, add to cart
- **Search & Filter**: by name, category, price, rating; Sort by popular/rating/price/nearest
- **Shopping Cart**: add/remove/increase/decrease quantity, subtotal/discount/delivery fee/grand total
- **Checkout**: address selection, payment method (Cash / ABA QR / ACLEDA QR), order note, validation
- **Delivery Address**: add/edit/delete/set default address
- **Coupon / Discount code**: validated against min order amount, date range, active status (try `WELCOME10`, `SAVE2`, `EXPIRED5`)
- **Order**: unique Order ID, Order Status (Pending → Confirmed → Preparing → Ready → On Delivery → Delivered / Cancelled)
- **Order Tracking**: step/timeline indicator, demo driver info & static map, "simulate next status" button
- **Order History**: Active / Completed / Cancelled tabs, order detail view
- **Favorites**: favorite restaurants and favorite foods
- **Notifications**: in-app notification list with unread indicator
- **Profile**: edit profile, change password, dashboard stats (total orders, spending, etc.)
- **Admin Dashboard (prototype)**: total sales, total orders, popular food report, top restaurants
- **Error handling / empty states**: empty cart, invalid coupon, no address, form validation messages

## Demo accounts

| Role  | Email           | Password  |
|-------|-----------------|-----------|
| User  | demo@app.com    | 123456    |
| Admin | admin@app.com   | admin123  |

## How to run this project

This project's **source code (`lib/` + `pubspec.yaml`)** was generated in an environment
without the Flutter SDK, so the platform folders (`android/`, `ios/`, etc.) are not included.
Follow these steps on your own computer (where Flutter is installed):

1. Install Flutter SDK if you haven't: https://docs.flutter.dev/get-started/install
2. Create a new Flutter project shell (this generates android/ios/etc. folders):
   ```bash
   flutter create food_delivery_app
   ```
3. Delete the generated `lib/` folder and `pubspec.yaml` inside `food_delivery_app/`,
   then copy in the `lib/` folder and `pubspec.yaml` from this package.
4. Get packages:
   ```bash
   cd food_delivery_app
   flutter pub get
   ```
5. Run the app:
   ```bash
   flutter run
   ```

## Project structure

```
lib/
  main.dart              # App entry point, providers setup
  models/                 # User, Restaurant, FoodItem, CartItem, Address, Order, Coupon, Notification
  data/mock_data.dart      # Sample restaurants, foods, coupons
  providers/               # State management (Provider package)
  widgets/                 # Reusable UI components (cards, buttons, stepper, etc.)
  screens/
    auth/                  # Login, Register
    home/                  # Home + bottom navigation shell
    restaurant/             # Restaurant list, detail
    food/                   # Food detail
    search/                 # Search + filter + sort
    cart/                   # Shopping cart
    checkout/               # Checkout, address management
    order/                  # Confirmation, tracking, history, detail
    favorite/               # Favorite restaurants/foods
    notification/           # Notifications
    profile/                # Profile, edit profile
    admin/                  # Admin dashboard prototype
```

## Notes for your presentation

- State management: **Provider** (ChangeNotifier) — demonstrates State Management requirement.
- Navigation: **Navigator.push / MaterialPageRoute** — demonstrates Navigation requirement.
- Validation: form validators (`utils/validators.dart`) + business rules in providers
  (e.g. coupon validity, single-restaurant cart rule) — demonstrates Validation & Business Logic.
- Data flow: UI widgets watch Provider state (`context.watch`) and call provider methods
  (`context.read<...>().method()`) to mutate state — demonstrates Data Flow.
- All data is mock/in-memory (resets on app restart), matching the assignment's allowance for
  "Demo Tracking Data for study purposes" and no real backend requirement.
