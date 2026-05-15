# MatchMateAI

A modern AI-enhanced matrimonial matchmaking iOS application built using SwiftUI.

## Overview

MatchMateAI is a production-style matrimonial profile browsing application inspired by Shaadi.com.  
The app fetches user profiles from a remote API, displays elegant match cards, and allows users to accept or decline profiles with offline persistence support.

This project is being developed as part of an iOS assignment while following scalable architecture and clean coding practices.

---

# Features

## Current Features (Phase 1)

- SwiftUI based modern UI
- MVVM architecture
- Repository pattern
- Async/Await networking
- Remote API integration
- Dynamic profile cards
- Remote image loading using Kingfisher
- Loading and error states
- Scalable folder structure

---

# Upcoming Features

## Phase 2
- Accept / Decline actions
- Core Data persistence
- Offline support
- Swipe gestures
- Network monitoring
- Premium animations
- Shimmer loading UI

## Phase 3
- AI compatibility engine
- AI-generated profile insights
- Dark mode optimization
- Accessibility improvements
- Advanced UI polish

---

# Tech Stack

| Technology | Usage |
|---|---|
| SwiftUI | User Interface |
| MVVM | Architecture |
| URLSession | Networking |
| Swift Concurrency | Async/Await |
| Kingfisher | Image Loading |
| Core Data | Local Persistence |
| Combine | Reactive State Management |

---

# Project Structure

```text
MatchMateAI/
│
├── App
├── Core
│   ├── Network
│   ├── Utilities
│   └── Extensions
│
├── Features
│   └── Matches
│       ├── Models
│       ├── Repository
│       ├── Services
│       ├── ViewModels
│       └── Views
│
└── Resources
```

---

# API Used

```text
https://jsonplaceholder.typicode.com/users
```

---

# Installation

## Requirements

- Xcode 16+
- iOS 17+
- Swift 5.9+

## Setup

1. Clone the repository

```bash
git clone https://github.com/YOUR_USERNAME/MatchMateAI.git
```

2. Open the project in Xcode

3. Resolve Swift Package Dependencies

4. Run the app

---

# Screenshots

Screenshots will be added during later development phases.

---

# Architecture

The app follows a clean MVVM + Repository architecture.

```text
View
 → ViewModel
 → Repository
 → API / Database
```

This separation improves:
- scalability
- testability
- maintainability

---

# Development Phases

## Phase 1
- Foundation setup
- Networking
- Architecture
- Basic UI

## Phase 2
- Offline support
- Persistence
- Advanced interactions

## Phase 3
- AI integration
- Final polish
- Documentation

---

# Future Improvements

- Real AI/LLM integration
- Match recommendation engine
- Chat system
- Profile filters
- Push notifications
- Advanced animations

---

# Author

Nitesh Parihar  
iOS Developer

