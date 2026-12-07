# Todo App (Firestore)

Task manager with real persistence: Firebase Auth for accounts, Cloud Firestore for the
tasks, Provider for state. The first app on this account with a real backend behind it.

## What's inside

- Sign in / create account with Firebase Auth
- Per-user tasks in Cloud Firestore, read and written through a typed converter
  (`withConverter<TaskModel>`)

- Add a task from a bottom sheet, edit it on its own screen
- Swipe actions on task rows (`flutter_slidable`) for edit and delete
- A calendar timeline of tasks (`calendar_timeline`) and `intl`-formatted dates
- Settings tab

## Stack

`firebase_core`, `firebase_auth`, `cloud_firestore`, `provider`, `calendar_timeline`,
`flutter_slidable`, `intl`

## Structure

```
lib/
  main.dart  home.dart  task_item.dart  edit_task.dart
  bottom sheet/   add_bottom_sheet.dart
  models/         task_model, add_user_model
  providers/      my_provider, date pickers
  register/       sign_in, create_acc
  tabs/           task_tab, setting_tab
  firebase_functions.dart
```

## Running it

```bash
flutter pub get
flutterfire configure          # your own Firebase project
# enable Email/Password sign-in and Cloud Firestore
flutter run
```

## Roadmap

- Move the Firestore calls behind a repository.
- Task reminders and notifications.
