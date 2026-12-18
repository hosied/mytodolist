# My To-Do List

A small to-do list app for Android, made with Flutter for my mobile development course. It has two screens and uses only what comes with Flutter, with no extra packages and no database. Tasks are kept in memory, so they're gone when you close the app.

## What it does

The first screen is the list. You can tick a task when it's done (it fades and gets crossed out), delete it with the trash icon, and bring it back with Undo if you deleted it by mistake. The sun/moon button at the top switches between light and dark mode.

The second screen is for adding and editing. Tap + to add a new task with a title and an optional description. Tap an existing task to open the same screen already filled in, change it, and press Save Changes. A task without a title isn't saved; you get a short message instead.

## How it works

The main logic lives in the home screen. It owns the list of tasks, and every change to that list (adding, ticking, editing, deleting, undoing) happens there inside setState, so the screen redraws each time. The second screen never touches the list. It only collects the text and hands it back.

Moving between the two screens uses named routes. When you tap +, the home screen opens the "/task" route and waits. When you press Save, the second screen closes itself and sends the task back, and the home screen adds it to the list. Editing works the same way, except the task is sent along when the screen opens, so the boxes start filled in. When the edited text comes back, it's copied into the same task, so it doesn't lose its tick.

Undo works by remembering where the task was before it was deleted, then putting it back in that exact spot.

For the theme, the app defines a light and a dark look from one teal color. The current mode is kept at the top of the app, and the button on the home screen flips it.

For animation, rows grow in when added and shrink away when deleted, a finished task fades to grey, and switching the theme fades between the two looks.

## Files

- lib/main.dart: starts the app and sets up the themes and the routes
- lib/home_screen.dart: the list screen and all the list logic
- lib/add_task_screen.dart: the add/edit screen
- lib/task.dart: what a task is (title, description, done or not)
- test/widget_test.dart: an automatic test that goes through add, mark done, delete with Undo, edit, and the theme switch

## Running it

Start an Android emulator or plug in a phone, then from this folder:

    flutter pub get
    flutter run

To run the test: `flutter test`

## Where I used AI

I used Claude, an AI assistant, during this project. Here is where:

- **Writing the code:** I described what the app should do, and Claude wrote the code from that, including the extra parts this assignment asked for (named routes, themes, animations, Undo and editing).
- **Fixing problems:** when something didn't fit the brief, like a version that had lost the checkbox, Claude helped me spot it and fix it.
- **Learning:** Claude explained each file and concept, so I could follow how the logic works.

What I did myself: I set the requirements, ran and tested the app on the Android emulator, compared two different designs for the second screen and chose one, asked for changes when something didn't match the brief, and went through the logic file by file until I understood it.

Why: this is my first Flutter app. Using AI let me see a working example of each idea from class and ask questions about it. I focused my own time on understanding the app's logic: how the list changes, how data moves between the two screens, and why setState is needed.


https://github.com/hosied/mytodolist

