# MA Fit

A Flutter prototype of a wellbeing app for students, made as a school project. Students tick off daily challenges, rate themselves on eight pillars of wellbeing in a weekly check-in, and can quickly find mental-health help.

<!-- Add screenshots: drag images into this file on GitHub -->

## Features

- Demo login with two roles: student and admin
- Daily challenges to tick off, with a badge when you finish all of them
- Admins can add, edit and remove challenges
- Weekly check-in: rate each of the 8 pillars of wellbeing from 0 to 10
- The 8 pillars of wellbeing, each with a short explanation
- A new tip every day
- Help page that calls or opens 113 Zelfmoordpreventie with one tap
- Profile page with logout

## Try it

The login is a demo: the accounts are written in the code, and nothing is saved to a server.

| Role | Username | Password |
| --- | --- | --- |
| Student | `user` | `pass` |
| Admin | `admin` | `adminpass` |

## Run it locally

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install).

```
flutter pub get
flutter run
```

Run the tests with:

```
flutter test
```

## Project structure

```
lib/
├── main.dart                     App theme and routes
└── screens/
    ├── login_screen.dart         Demo login
    ├── home_screen.dart          Challenges, tip of the day, pillars and the weekly check-in
    ├── profile_screen.dart       Account details and logout
    └── mental_health_page.dart   Help lines and links
test/
└── app_test.dart                 Widget tests for login, roles and logout
```

## Built with

- Flutter and Dart (Material 3)
- `url_launcher` to open phone numbers and websites

## What I'd add next

- Real accounts with a backend (for example Firebase Authentication)
- Saving challenges and check-ins, so progress survives a restart
- A streak counter that tracks days in a row

## What I learned

- Building multi-screen apps with named routes and passing data between screens
- Managing state in `StatefulWidget`s
- Bottom sheets, dialogs and sliders
- Opening phone numbers and links, and handling it when that fails
- Writing widget tests
