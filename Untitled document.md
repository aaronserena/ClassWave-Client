# **📱 ClassWave – Client Side UI/UX Plan (Premium Flutter Frontend)**

---

# **🎯 1\. OVERVIEW**

The Client Side of **ClassWave (Class Schedule Management System)** is a mobile-responsive student interface designed using Flutter. It focuses on providing students with real-time schedule awareness, including current classes, upcoming classes, notifications, and timetable visualization.

This module is purely **frontend UI-based (no backend logic yet)** and uses mock data for design and layout purposes.

---

# **🎨 2\. DESIGN SYSTEM**

## **🟣 Primary Color Palette**

| Role | Color | Hex |
| ----- | ----- | ----- |
| Primary Purple | Soft Premium Purple | `#7C3AED` |
| Background | Light Gray | `#F6F7FB` |
| Card Background | White | `#FFFFFF` |
| Main Text | Dark Gray | `#111827` |
| Muted Text | Gray | `#6B7280` |
| Success (NOW) | Green | `#22C55E` |
| Info (NEXT) | Blue | `#3B82F6` |

---

## **✨ UI Style Rules**

* Rounded corners (16–20px)  
* Soft shadows (low opacity blur)  
* Spacious layout (16–24px padding system)  
* Minimal and clean interface  
* Card-based design system  
* Modern SaaS-style dashboard look

---

## **🧑‍💻 Typography**

* Clean modern font (Inter / Poppins style)  
* Bold headings  
* Light muted subtitles  
* Clear hierarchy

---

# **🧱 3\. SYSTEM STRUCTURE (FLUTTER FRONTEND)**

## **📁 Project Structure**

lib/  
├── main.dart  
├── constants/  
│    └── colors.dart  
├── screens/  
│    ├── dashboard.dart  
│    ├── timetable.dart  
│    ├── notifications.dart  
│    ├── profile.dart  
├── widgets/  
│    ├── now\_next\_card.dart  
│    ├── info\_card.dart  
│    ├── schedule\_tile.dart  
---

# **🧭 4\. NAVIGATION SYSTEM**

## **📱 Bottom Navigation Bar**

* Home (Dashboard)  
* Schedule (Timetable)  
* Alerts (Notifications)  
* Profile

👉 Built using Flutter `NavigationBar` or `BottomNavigationBar`

---

# **🏠 5\. DASHBOARD (MAIN SCREEN)**

## **🎯 Purpose**

Displays real-time overview of student schedule.

---

## **📌 Components**

### **👋 Header Section**

* Greeting (e.g., “Good Morning, Aaron”)  
* Date and subtitle (“Here’s your schedule today”)

---

### **🔥 NOW & NEXT CARD (MAIN FEATURE)**

* NOW:  
  * Current subject  
  * Room  
  * Instructor  
* NEXT:  
  * Next subject  
  * Time

---

### **📊 Quick Stats Cards**

* Today’s Classes  
* Time until next class  
* Optional attendance/progress

---

## **🎨 UI Style**

* Large hero card  
* Soft shadow depth  
* Purple accent highlights  
* Green (NOW), Blue (NEXT) labels

---

# **📅 6\. WEEKLY TIMETABLE**

## **🎯 Purpose**

Displays full weekly schedule in grid format.

---

## **📌 Features**

* Monday to Friday layout  
* Time slots vertically aligned  
* Subject blocks per schedule  
* Clickable items (future expansion)

---

## **🎨 UI Style**

* Card-based schedule blocks  
* Clean grid spacing  
* Subtle color indicators per subject

---

# **📋 7\. SCHEDULE LIST VIEW**

## **🎯 Purpose**

Mobile-friendly alternative to timetable grid.

---

## **📌 Features**

* List of all classes:  
  * Subject  
  * Time  
  * Room  
  * Instructor

---

## **🎨 UI Style**

* Card layout per subject  
* Soft shadow  
* Clean spacing between items

---

# **🔔 8\. NOTIFICATIONS / ALERTS**

## **🎯 Purpose**

Shows real-time class reminders (UI only mock data).

---

## **📌 Features**

* “Class starts in 10 minutes”  
* “Room changed to 302”  
* “Next class is approaching”

---

## **🎨 UI Style**

* Notification cards  
* Left colored accent bar (purple/green/blue)  
* Minimal and readable layout

---

# **👤 9\. PROFILE / SETTINGS**

## **🎯 Purpose**

User settings and personal info.

---

## **📌 Features**

* Student name  
* Email  
* Buffer Time Settings:  
  * 5 mins  
  * 10 mins  
  * 15 mins

---

## **🎨 UI Style**

* Simple card layout  
* Dropdown selector  
* Clean spacing

---

# **🧩 10\. REUSABLE UI COMPONENTS**

* Now & Next Card (Hero component)  
* Info Cards (stats display)  
* Schedule Tiles  
* Notification Cards

---

# **⚡ 11\. USER FLOW**

1. Student opens app  
2. Lands on Dashboard  
3. Sees current & next class  
4. Checks timetable if needed  
5. Receives alerts (mock UI)  
6. Adjusts settings in profile

---

# **📦 12\. OUTPUT REQUIREMENTS**

* Fully UI-based Flutter app  
* Mock data only (no backend)  
* Multiple screens:  
  * Dashboard  
  * Timetable  
  * Notifications  
  * Profile  
* Fully responsive layout  
* Premium UI styling

---

# **🚀 13\. FINAL NOTE**

The ClassWave Client UI is designed to be:

* Clean  
* Modern  
* Easy to navigate  
* Consistent with Admin module  
* Ready for real-world expansion (backend integration later)

