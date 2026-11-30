# ByggExp — Admin dashboard and backend

[Русская версия](README.md) · [All case studies](../../README.en.md#byggexp) · [Mobile app](../byggexp-app/README.en.md) · [Public website](../byggexp-website/README.en.md)

**Status:** Draft; ownership, claims, and publication permission need Igor's confirmation.

## Source-reported overview

The FL.ru listing describes an office web panel for a construction SaaS used in Sweden/Scandinavia. Listed areas include companies, people, projects, shifts, tasks, tools, and invoices, with role-based access from super-admin to on-site worker. It also describes a shared API for the admin panel, app, and website.

- Source listing: [FL.ru work 8080766](https://www.fl.ru/user/monnarxx/portfolio/8080766/)
- Admin link shown by source: [admin.byggexp.se](https://admin.byggexp.se)
- Frontend stack reported by source: Next.js, React, Ant Design, Zustand, Axios, SCSS, Leaflet, Vitest
- Backend stack reported by source: NestJS, TypeScript, MongoDB/Mongoose, JWT, Stripe, PDFKit, Nodemailer, Expo Push
- Listing dates: published 2026-09-10; updated 2026-09-11 (as displayed on FL.ru)

## Description, contribution, and technologies

**Description:** SaaS for construction companies in Sweden and Scandinavia. The admin dashboard brings together companies, employees, projects, shifts, tasks, tools, and invoices, with access controlled by roles ranging from super-admin to on-site worker.

**Contribution reported in the FL.ru listing:** migration of the frontend from Vite to Next.js and restructuring of sections; shared UI components; authentication, a shift calendar, projects, tasks, tools, invoices/quotes, bug reports, dashboards, and employee online status; VPS deployment setup. For the backend, the listing also mentions company onboarding and invitations, project files and coordinates, shift history/exports, push notifications, chats, inventory, invoices/quotes, customers, geocoding, blog/SEO APIs, CI/CD, and CORS for the mobile client. Personal authorship and the scope of responsibility for each item need confirmation.

**Technologies reported in the FL.ru listing:**

- Frontend: Next.js, React, Ant Design, Zustand, Axios, SCSS, Leaflet, Vitest.
- Backend: NestJS, TypeScript, MongoDB/Mongoose, JWT, Stripe, PDFKit, Nodemailer, Expo Push.
- The FL.ru “Tools and skills” section also lists REST APIs; the remaining tags are included in the stack above.
- This is the stack reported in the project listing; Igor's personal use of each technology needs confirmation.

**Results:** no verified business metrics are provided in the listing.

## Duplicate and relationship note

The FL.ru profile also lists [ByggExp Website](../byggexp-website/README.en.md) and [ByggExp App](../byggexp-app/README.en.md). The source calls this a shared SaaS/API ecosystem, so these entries are likely related components; whether to consolidate them into one case study or keep separate case studies is unconfirmed.

## Confirm with Igor

- Was this your work, and which listed contributions were yours personally?
- Are the technologies and feature list accurate and safe to disclose?
- What were your title, timeframe, team, architecture decisions, challenges, and results?
- Is the client/product name, admin link, and any screenshots or metrics cleared for publication?
