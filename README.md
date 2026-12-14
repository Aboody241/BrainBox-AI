# BrainBox AI

A Flutter AI chat app powered by Google Gemini, built feature by feature with Clean Architecture.

## Features

- Streaming replies over Server-Sent Events
- Image attachments in chat
- Markdown rendering with code blocks
- Conversation history with search and pinning, cached on the device
- Splash and authentication screens (authentication is currently mocked: there is no auth backend)

## Stack

Flutter · Dart · get_it · go_router · http · shared_preferences · flutter_markdown · image_picker

## Architecture

```text
lib/
├── app/        # dependency injection, routing, theme
├── core/       # config, errors, networking, shared widgets
└── features/   # auth, chat, conversations, settings
                # layered into data / domain / presentation
```

Use cases depend on repository interfaces that the data layer implements. Authentication uses a ViewModel (`ChangeNotifier`); the chat and conversation screens call use cases directly.

## Getting started

You need Flutter (Dart 3.12+) and your own [Gemini API key](https://aistudio.google.com/apikey).

```bash
flutter pub get
flutter run --dart-define=GEMINI_API_KEY=your_key
```

Never commit the key. A key compiled into an app can be extracted, so a production release should call Gemini through a backend.

## Tests

```bash
flutter test
```

78 unit and widget tests covering use cases, data sources, view models and screens.
