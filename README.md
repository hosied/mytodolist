# My To-Do List

This is a simple to-do list app for Android. I made it with Flutter for my mobile development course. It has two screens and doesn't use any extra packages or a database, so your tasks disappear when you close the app.

## What it does

**Screen 1: the list**
- Tick a task when it's done, and it gets crossed out.
- Delete a task with the trash icon. If you didn't mean to, tap Undo.
- Switch between light and dark mode with the sun/moon button.

**Screen 2: add or edit**
- Tap + to add a task with a title and, if you want, a description.
- Tap a task to change it.
- A task needs a title. If you leave it empty, the app tells you.

## How it works

The home screen keeps the list of tasks. Every change to the list happens there, inside `setState`, which tells Flutter to redraw the screen.

The second screen never changes the list. It takes what you typed and sends it back to the home screen.

- **Routing:** each screen has a name. Tapping + opens `/task`, and the home screen waits for a task to come back.
- **Editing:** this uses the same screen, but the task is sent along so the boxes are already filled in. The new text goes into the same task, so it stays ticked.
- **Undo:** the app remembers where the task was and puts it back in the same place.
- **Theme:** the light and dark colors both come from one teal color.
- **Animation:** tasks slide in and out of the list, and finished ones fade to grey.

## Files

- `lib/main.dart`: starts the app and sets the themes and routes
- `lib/home_screen.dart`: the list and most of the logic
- `lib/add_task_screen.dart`: the add/edit screen
- `lib/task.dart`: what a task is made of
- `test/widget_test.dart`: tests the main features

## How to run it

Start an Android emulator or plug in a phone, then run:

```
flutter pub get
flutter run
```

To run the test, use `flutter test`.

## Where I used AI

I used Claude, an AI assistant.

- **Code:** I described what I wanted, and Claude wrote the code.
- **Fixing problems:** Claude helped me find and fix things that didn't match the assignment.
- **Learning:** Claude explained the files and ideas I didn't understand.

**What I did:** I decided what the app should do, ran and tested it on the emulator, chose between two designs for the second screen, and went through the code to understand it.

**Why I used it:** this is my first Flutter app. Seeing a working example and asking questions about it helped me understand what we covered in class, especially how `setState` works and how data moves between two screens.
