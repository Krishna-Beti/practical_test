## 📱 Project Overview

This application is built using **Flutter** with **Provider** for state management.  
For networking, it uses **Dio** combined with **Retrofit**, and for local persistence, it uses **SQFLite** to store and retrieve data efficiently.

---

## 🏗️ Data Flow & Architecture

### 🔄 Initial Data Loading Logic
1. **Fetch from Local Storage (SQFLite)**
    - If data exists in the local database:
        - Display it immediately.
        - Trigger a background API call to sync and update the UI silently.
    - If data does **not** exist locally:
        - Perform an API call using Dio/Retrofit.
        - Display the server response.
        - Save the fetched data into the local database for future fast retrieval.

---

## ✨ Key Features Implemented

### 📄 Post Listing & Navigation
- Each post card is clickable, navigating the user to a detailed post screen.
- A “seen” feature is implemented:
    - Once a post is opened, its visual style changes (e.g., color update).
    - This seen state is stored in the local database and **persists even after app termination**.

### ⏱️ Dynamic Timer on Each Post
- Every post card starts with a **random initial timer value**.
- The timer increments **only while the post card is visible on screen**.
- Designed with visibility detection to ensure performance and accuracy.
