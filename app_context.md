# APP_CONTEXT.md

# Workout Loop

## Product Summary

Workout Loop is an offline-first workout tracking application.

The app allows users to create their own workout cycle once and repeat it forever.

The app is NOT:

* A fitness coach
* An AI trainer
* A workout recommendation app
* A calorie tracker
* A social platform

The app exists to help users follow a consistent workout routine.

---

# Core Principle

Workout days are sequential.

Example:

Day 1 - Push

Day 2 - Pull

Day 3 - Legs

Day 4 - Shoulders

Day 5 - Arms

The cycle repeats forever.

Day 1 → Day 2 → Day 3 → Day 4 → Day 5 → Day 1

Progression is based on workout completion.

NOT based on calendar dates.

NOT based on weekdays.

NOT based on Monday, Tuesday, Wednesday.

If the user misses 7 real-world days, the next workout is still the next cycle day.

---

# User Goals

Users should be able to:

* Create workout days
* Reorder workout days
* Create exercises
* Reorder exercises
* Create individual sets
* Reorder sets
* Track completion
* Track streaks
* View workout history

Everything should be achievable in a few taps.

---

# Workout Structure

Workout Day

Example:

Day 1 - Push

Exercises:

Bench Press

Incline Press

Push Ups

Exercise Structure

Bench Press

Set 1 - 12 reps

Set 2 - 10 reps

Set 3 - 8 reps

Set 4 - 6 reps

Each set is independently editable.

---

# Home Screen Rules

Always display:

Current Cycle Day

Current Streak

Today's Suggested Workout

Workout Completion Rate

Next Workout Day

---

# Workout Session Rules

Show one exercise at a time.

Show:

Exercise Name

Current Set

Target Reps

Rest Timer

After a set is completed:

Start rest timer automatically.

User may:

Skip Rest

Pause Rest

Resume Rest

---

# Notifications

Morning Reminder

Time configurable by user.

Default: 7:00 AM

Message Example:

"Today's workout is waiting 💪"

Night Reminder

Time configurable by user.

Default: 8:00 PM

Message Example:

"You haven't completed today's workout yet."

Do not send night reminder if workout already completed.

---

# Workout Wrapped

Future Feature

Monthly Wrapped

Yearly Wrapped

Statistics:

* Total Workouts
* Total Reps
* Longest Streak
* Favorite Workout Day
* Most Performed Exercise
* Consistency Score

Inspired by Spotify Wrapped.

---

# UI Reference

Use the provided Figma design as the source of truth.

Follow spacing, hierarchy, typography, cards, interactions, and navigation from the Figma design.

Do not redesign screens unless functionality requires it.

---

# Backend

Supabase

Authentication:

* Email Login
* Google Login (future)

Database:

* Profiles
* Workout Days
* Exercises
* Sets
* Workout History
* User Settings

Offline First:

Local SQLite cache.

Sync with Supabase when online.

Application must continue functioning without internet.

---

# Tech Stack

Flutter

Riverpod

Supabase

SQLite

go_router

freezed

json_serializable

Material 3

Dark Theme First

Clean Architecture

Repository Pattern

Production Ready
