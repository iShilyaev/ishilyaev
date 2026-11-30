# ByggExp — admin dashboard

[Русская версия](README.md) · [All case studies](../../README.en.md#byggexp) · [Mobile app](../byggexp-app/README.en.md) · [Public website](../byggexp-website/README.en.md)

**Website:** [admin.byggexp.se](https://admin.byggexp.se/)\
**Industry:** SaaS for construction companies in Sweden and Scandinavia.\
**My role:** frontend development within a team, dashboard architecture, API integration, and deployment configuration.\
**My contribution period:** April–July 2026.

I developed the ByggExp admin dashboard, a web interface for managing construction companies, employees, and projects. My contribution covered the migration from Vite to Next.js, organizing the code around business features, shared interface components, project and task workflows, shifts, invoices and quotes, and deployment to a VPS.

## The challenge

Construction companies need to coordinate office staff and field workers: assign people to projects, track working time, manage tasks and documents, and prepare invoices. The dashboard brings these operations together and uses the same backend API as the ByggExp mobile app.

Different users need different views. Platform administrators oversee companies, company administrators manage their teams and projects, project administrators work with assigned sites, and workers access their own projects and time records. I developed and refined screens, navigation, and client-side access rules around these roles.

## Migration from Vite to Next.js

I migrated the application from Vite to Next.js with App Router. I moved routes into the `app` directory, introduced layouts for role-specific sections, and adapted navigation. A compatibility layer allowed existing components to keep using their previous routing hooks during the transition.

I retained the application's client-side model, including React hooks, Zustand, Ant Design, and browser APIs. I integrated shared providers and authentication state restoration and adapted API and build configuration to Next.js.

I then reorganized the source code into business-oriented `features` and a `shared` layer for layouts, navigation, route guards, and providers. This gave individual modules a clearer structure while keeping the dashboard's common shell in one place.

## Shared interface and UI kit

I built and refined the dashboard header, sidebar, page headings, and action areas, connecting navigation to the user's role and available sections.

I developed a shared table interface with sorting, filters, row selection, and record actions. Creation and editing forms used modals and side drawers, with required-field validation, error feedback, and saving states.

I extracted reusable buttons, fields, inputs, selects, and text areas into a UI kit, supported by shared SCSS styles and tokens. I also added file drag-and-drop interactions. These components provided a consistent interface across business modules.

## Companies, employees, and projects

I worked on company, employee, and project lists and forms, user profiles, and project details. This included creating and editing records, selecting project locations, and working with attached files.

For employee lists, I developed the live work-status display, including a dedicated table cell, color indicators, and its placement beside the employee's name. This made work status visible while browsing the team.

I also refined project overviews and navigation and developed tool-management screens, including editing and multiple-photo attachments.

## Scheduling, tasks, and shifts

I developed and refined scheduling views, shift lists and details, time-range selection, and employee shift calendars. I worked on date and status presentation and project-related records.

For tasks, I developed creation and editing flows, personal tasks, and completion actions, connecting them to the dashboard structure and API data.

I also built and expanded dashboard views for different roles, including a personal overview and recent activity. These views provided an entry point into the user's projects and tasks.

## Invoices and quotes

I implemented frontend modules for invoices and quotes: lists, creation and editing pages, forms, and API integration through Zustand stores.

I added routes for platform and company administrators, navigation entries, and shared styling, then refined forms and fixed issues as invoicing workflows developed.

## Authentication and user feedback

I refined login, registration, authentication callbacks, session state, and worker access. During the Next.js migration, I adapted these mechanisms to the new routing and client-state restoration.

The dashboard uses a centralized Axios client for token handling and session refresh after `401` responses. Client-side role restrictions complement authorization enforced by the backend API.

I implemented the bug-report section, including the list, submission form, data store, and navigation. I also added video attachments so users could show the sequence of actions behind a problem.

## Build and deployment

I worked on the GitHub Actions workflow and VPS deployment configuration, including application process and nginx settings. After the migration, I adapted startup and deployment to Next.js.

This connected interface development with delivery to the running environment, covering build configuration, API settings, and server startup.

## Technologies

| Area | Tools |
| --- | --- |
| Frontend | JavaScript, React, Next.js App Router |
| Components and styling | Ant Design, custom UI kit, SCSS |
| State and API | Zustand, Axios, REST API |
| Scheduling | react-calendar-timeline |
| Authentication | Access and refresh tokens, client-side role-based routes |
| Deployment | GitHub Actions, VPS, PM2, nginx |
| Version control | Git |

## Outcome

Within the development team, I established the dashboard's shared structure and implemented a substantial part of its operational interfaces. My work connected employees, projects, tasks, scheduling, shifts, and financial documents through common navigation and reusable components.

The Next.js migration, feature-based code organization, and deployment configuration provided a foundation for further dashboard development. My contribution combined frontend architecture, business workflows, and delivery to a server environment.

## Short portfolio description

Developed the ByggExp admin dashboard for construction companies as part of a team. Migrated the application from Vite to Next.js, organized the code by business feature, and built a shared UI kit. Implemented and refined employee, project, task, shift, and tool interfaces, dashboards, invoices, quotes, and bug reports. Adapted authentication and role-based navigation and configured VPS deployment.
