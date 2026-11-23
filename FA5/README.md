# Formative Assessment 5: Creativity App

## Overview

For this assessment you will **design and build your own app around a real, free API**. Start from this list of public APIs:

**https://github.com/public-apis/public-apis**

Pick one or more APIs from the list, come up with an app idea that puts them to good use, and build it as a Flutter mobile app. Your app must **call the API while it runs** and show the live data it gets back.

There is no original app to copy this time. What your app does and how it looks is up to you. This builds on everything from FA1 to FA4. In the `base_app` reference project you saw an app get its information from its own server. This time the server belongs to someone else, so you will have to read the API's documentation to learn what to ask for and what comes back.

> ⚠️ **This is a mobile app.** Your app must run on an **Android emulator, an iOS simulator, or a real phone**, and it must fit a phone screen.

---

## Choosing Your API

Every API on the list is shown in a row like this:

| API | Description | Auth | HTTPS | CORS |
|-----|-------------|------|-------|------|
| The API's name | What it does | `No` | `Yes` | `Yes` |

The API or APIs you choose must follow these rules:

- It must be **on the public-apis list**.
- **Auth** must be `No` or `apiKey`. Skip APIs marked `OAuth`. They need a sign-in setup that is outside the scope of this activity.
- **HTTPS** must be `Yes`. Phones block plain `http://` connections by default.
- It must be **free to use** without entering any payment details.
- It must send its data back as **JSON**.
- Its content must be appropriate for school.

You can ignore the **CORS** column. It only matters for apps that run in a web browser. If you test on Chrome, an API marked CORS `No` may fail there even though it works on a phone.

You may use **more than one API**, for example one for the main information and another for pictures. This is not required, but combining APIs is a good way to make your app stand out.

> ⚠️ **Some APIs on the list no longer work.** The list is kept up by volunteers. Before you commit to an API, open its documentation and try one of its links in your browser to make sure it still sends back data.

### If Your API Needs a Key
- Sign up for the **free plan only**. Never use a key that is linked to a credit card or a paid account.
- Keep the key in **one constants file**, not scattered across your screens.
- Include the key in your submission so the app works when I run it. Anyone who can see your project can see the key, which is another reason it must be a free one.

---

## Requirements

### Your App Idea
- Your app must have a **clear purpose**. Someone opening it should understand what it is for.
- Build the app **around** the API. A screen that shows everything the API sends back is not an app idea. To show the difference:
  - A list of weather readings, versus an app that tells you whether to bring an umbrella today.
  - A list of trivia questions, versus a quiz game that keeps score.
  - A list of recipes, versus an app that suggests what to cook from the ingredients you have.
- These are only examples. Come up with your own idea.

### Calling the API
- The app must **get its data from the API while it runs**. Data you copied from the API and pasted into your code does not count.
- Make the calls yourself using the `http` package (or a similar general-purpose package such as `dio`). Do not use a ready-made package written for that one API, since it makes the calls for you.
- At least one API call must happen **because of something the user does**, for example searching, picking a category, tapping refresh, or asking for the next item. The screen should then update with the new results.

### Showing the Data
- Turn what the API sends back into **your own model classes** (like the models with `fromJson` in the `base_app` reference project) before it reaches your screens. Your screens should work with your models, not with the raw data from the API.
- Show what is useful to the user in a way that is easy to read. Format values like dates, numbers, and units so a person can read them at a glance.
- Your app must have **at least two screens** the user can move between, for example a list screen and a details screen that shows more about the item the user tapped.

### Waiting, Nothing Found, and Errors
API calls take time, and sometimes they fail. Your app must handle each of these cases:
- **While waiting** for the API, show that the app is busy (for example, a loading spinner).
- **When nothing is found** (for example, a search with no results), tell the user with a friendly message.
- **When something goes wrong** (no internet, the API is down, or it sends back an error), show a friendly message and give the user a way to **try again**. The app must not crash or get stuck on a blank screen.

### The Look and Feel (Theming)
- Set up your colors, text styles, and button styles **once, in one central place** when the app starts, so every screen picks them up automatically.

### About Your App
Replace the default `README.md` that Flutter created in your project with a short description of your app:
- The app's name and what it does, in one or two sentences.
- The API or APIs you used, with a link to each one's documentation.
- If your API needs a key, where you got it and which file it is kept in.

---

## Code Structure

- Your code must be organized into **multiple files**. Keep each screen, each model, and each reusable component in its own place.
- Keep the code that calls the API in **its own file**, separate from your screens, the way `base_app` keeps its calls in the `service` folder. Your screens should ask that file for data instead of building web addresses themselves.
- Parts that repeat should be **reusable components** that accept the information passed to them.
- Avoid hardcoding values inside your components. Pass the information in instead.
- Define any repeated or fixed values (like colors, sizes, spacing, and the API's web address) as **constants**.

---

## Grading Criteria

| Criteria | Points |
|----------|--------|
| The app runs on a phone or emulator without errors and fits a phone screen | 5 |
| The app uses at least one API from the public-apis list and shows live data from it | 5 |
| Things the user does trigger new API calls, and the screen updates with the results | 5 |
| API data is turned into your own model classes, and the API calls are kept in their own file apart from the screens | 5 |
| The app has at least two screens, and moving between them carries the right information along | 5 |
| The app handles waiting, nothing found, and errors (with a way to try again) without crashing | 5 |
| Creativity: the app is your own idea with a clear purpose, built around the API, and explained in your README | 5 |
| Creativity: the data is presented in a thoughtful, engaging, and easy-to-read way | 5 |
| The app has a consistent look and feel, set up in one central theme | 5 |
| Code is split across multiple files with reusable components and constants for fixed values | 5 |
| **Total** | **50** |

### How Each Criterion Is Scored

| Score | Meaning |
|-------|---------|
| 5 | Fully done, and it works every time I try it. |
| 4 | Done and working, with only small issues. |
| 3 | Mostly working, but with noticeable issues or a missing detail. |
| 2 | Only partly done. Major parts are missing or not working. |
| 1 | Attempted, but barely working. |
| 0 | Missing, or the app crashes when this part is used. |

For the two **Creativity** criteria, the question I ask is: would someone actually want to use this app? A 5 turns the API's data into something useful or fun. A 3 works, but mostly shows what the API sends back. A 1 is little more than a plain list of raw values.

---

## Submission

- **Name your project** `fa5_creativity_app`.
- Submit your entire project folder, including your updated `README.md`.
- The app must run without errors.
- If your API needs a key, include it so the app works when I run it.

---

## Tips

- **Explore the list first.** Browse a few categories that interest you, read the documentation of two or three APIs, and try their links in your browser before you decide. The section at the very top of the page advertises a paid API service. The free list starts at the **Index** below it.
- **Check the limits.** Some free APIs only allow a certain number of calls per minute or per day. Look for this in the documentation so your app does not stop working while I am grading it.
- **Start from the `base_app` reference project.** It already shows how to call an API with the `http` package, keep the web address in one config file, turn the result into a model with `fromJson`, and show a spinner while loading. The official guide [Fetch data from the internet](https://docs.flutter.dev/cookbook/networking/fetch-data) walks through the same steps.
- **Handle "no internet" as well as API errors.** `base_app` shows a message when the server answers with an error. When there is no internet, the call never gets an answer and throws an error instead, so wrap your calls in `try`/`catch` and show your error message from there. If your code returns `null` when something fails, check for it before using the result, because using `!` on a `null` value crashes the app.
- **Add the internet permission for Android.** Put `<uses-permission android:name="android.permission.INTERNET" />` in `android/app/src/main/AndroidManifest.xml`. The app can reach the internet without it while you are developing, but an installed release version cannot.
- **Don't start an API call inside `build`.** `build` runs again every time the screen redraws, so the app would call the API over and over. Start your calls from `initState` or from something the user taps.
- **Test the bad cases.** Turn on airplane mode on your emulator or phone, search for something that does not exist, and watch what your app does. It should never crash or freeze on a blank screen.
- **Build it a step at a time.** First get one API call working and print the result. Then turn it into a model, show it on one screen, add the loading and error messages, add the second screen, and polish the look last.
