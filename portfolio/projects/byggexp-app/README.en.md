# ByggExp — Mobile app

[Русская версия](README.md) · [All case studies](../../README.en.md#byggexp) · [Admin dashboard](../byggexp-admin-dashboard/README.en.md) · [Public website](../byggexp-website/README.en.md)

**App Store:** [ByggExp](https://apps.apple.com/app/id6748280779)\
**Google Play:** [ByggExp](https://play.google.com/store/apps/details?id=se.byggexp.app)\
**Industry:** mobile SaaS for construction companies in Sweden and Scandinavia.\
**My role:** mobile development within a team, user interfaces, API integration, location-based workflows, and time tracking.\
**My contribution period:** April–July 2026.

I developed the ByggExp mobile application with React Native and Expo for employees working on construction sites. My contribution covered core screens, projects and tasks, GPS check-in/out, shift history and report exports, documents and camera workflows, notifications, and interface themes. These features connected daily field work with the company's shared management system.

## The challenge

On-site employees need to open their assigned project, start work, check a task, attach a photo, or find a document. Site managers need access to their team, task assignment, and shift information.

The mobile app supports these actions on a phone and uses the same backend API as the admin dashboard. I developed interfaces and client logic connecting projects, tasks, employees, files, and working time.

## Home screen and navigation

I worked on the home screen, menu, and bottom navigation, refining quick actions, button information, headings, typography, spacing, and layout adaptation.

These elements provide access to the selected project, shifts, tasks, documents, and messages. I also refined navigation and shared presentation patterns for creation and editing screens.

My work included registration, user profiles, avatars, help, app information, and legal-document screens. I adjusted available actions for workers and administrators.

## Projects, employees, and tools

I implemented and refined project creation and editing, active-project selection, and related task, document, and employee views. I connected API data and improved sorting and list refresh after changes.

For project locations, I worked on address search, the map screen, and selecting a site location. These details support both project information and location-based time tracking.

I also developed and refined employee lists, the add-employee screen, worker profiles, assignment through the project page, and the mobile tools section.

## Shifts and GPS check-in/out

A major part of my contribution was client-side shift logic linked to the employee's location. I worked on project-area checks, GPS settings, and interface behavior when work starts or ends.

In my implementation, entering or leaving a project area was connected to automatic shift start, resume, or completion. I extracted a shared synchronization hook and event handlers to update the active shift, timer, and user alerts.

I integrated synchronization across home-screen variants, checking project and shift identifiers, cleaning up event subscriptions when dependencies changed, and preventing duplicate processing of the same completion event. This kept the displayed shift state aligned with location-monitoring events.

I also refined manual-start location guards and error feedback. The work connected location, the selected project, API responses, and the shift state shown to the user.

## Time history and report exports

I developed and refined the shift-history screen, including month and date selection, shift records, working durations, time ranges, and period summaries.

For exports, I implemented PDF and Excel selection and reporting periods based on months or custom dates. The app validates the range, calls the export service, and displays progress or an error. The backend generates the report file.

This lets employees review their working time and request a report directly from their phone.

## Tasks and reminders

I worked on task lists, details, and creation, including creating tasks from a project. I added and refined date and time selection, all-day tasks, personal tasks, and completion actions.

For reminders, I developed and refined recipient selection, message settings, and repeat options. I worked on preparing these parameters for the API and their relationship to task dates.

I later integrated reminder settings into the task-creation screen, reducing separate navigation steps. I also fixed list refresh after task creation and refined actions available to workers.

## Documents, photos, and messages

I worked on attaching files to projects, document lists, and previews, including PDF and image viewing and enlarged photo previews.

For on-site photography, I refined the camera screen and post-capture behavior. Documents and photographs were associated with the project so employees could share material from the site.

I also worked on chat screens, the conversation list, and unread-message indicators, supporting communication alongside tasks and documents.

## Themes and user feedback

I implemented and refined light and dark themes, color schemes, and background, text, and home-screen settings. I worked on consistent component presentation across themes and adaptable layouts.

I also developed the bug-report flow, including video attachments, so users could provide context for an issue from the app.

## Technologies

| Area | Tools |
| --- | --- |
| Application | JavaScript, React Native, Expo, iOS and Android |
| Navigation | React Navigation |
| Integration | Axios, REST API |
| Location | Expo Location, project-area checks, GPS-monitoring events |
| Files | Expo Image Picker, Document Picker, File System, Sharing, React Native WebView |
| Notifications | Expo Notifications, client-side reminder settings |
| Interface | Themes, React Native SVG, date and time pickers |
| Version control | Git |

## Outcome

Within the development team, I implemented and refined a substantial part of the app's daily workflows: projects and employees, tasks, time tracking, shift history, report requests, documents, and photographs.

Connecting GPS events with shift state and the visible interface was a particular focus. Alongside business screens, I developed navigation, theme settings, and feedback workflows that brought these functions together into an application for construction-site employees.

## Short portfolio description

Developed the ByggExp mobile app for iOS and Android with React Native and Expo as part of a team. Implemented and refined project, task, employee, and document screens, GPS check-in/out, and shift-state synchronization. Built time-history and PDF/Excel report-export interfaces, reminder settings, camera and file workflows. Refined chats, themes, role-specific actions, and bug reports with video attachments.
