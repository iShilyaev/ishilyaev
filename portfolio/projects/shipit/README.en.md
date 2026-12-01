# Shipit — Maritime Shipping Management

[Русская версия](README.md) · [All case studies](../../README.en.md#web-apps)

**Industry:** a web application for managing maritime shipments, vehicles, documents, and invoices.\
**My role:** frontend developer, interface localization, file upload improvements, server-side validation updates, and API error localization.\
**My contribution period:** December 2025.

I worked on improvements to Shipit, built with Next.js and React. I extended Russian and English localization, connected the language of client requests to translated server errors, and improved vehicle photo and document uploads. I aligned attachment validation schemas with the existing data model, integrated toast notifications, and standardized the application's light appearance.

## The challenge

Shipit brings together operational data for maritime shipping. The application includes a searchable voyage register with filters, voyage details with vehicle lists, ship and company directories, users, and invoices. Voyage records contain ports, loading and arrival dates, freight charges, payments, and status. Vehicle records include identification details, dimensions, photos, and documents.

My work focused on improving the existing application. The tasks were to extend localization across operational workflows, fix an attachment format mismatch in server-side validation, and make file upload results clear to users.

## Voyage register and form localization

I replaced hardcoded text in the voyage register with next-i18next translation keys, covering table headings, search, status filters, action buttons, deletion confirmation, loading states, and empty results. I added a localized heading with the record count.

In the voyage creation and editing form, I localized field labels, hints, statuses, actions, and validation messages. Users receive messages in their selected language for missing required values and invalid date sequences involving ETA, loading, cutoff, and bill of lading release.

I also connected the headings on the profile, company, and settings pages to the shared localization system and translation loading during page generation.

## Request language and server errors

I added language detection to the shared API client and passed it through the `Accept-Language` header. Detection considers cookies, the localized page URL, local storage, and the browser language.

For server messages, I developed a helper that reads shared translation dictionaries with caching, parameter interpolation, and an English fallback. I integrated it into the handler for adding a vehicle to a voyage, translating errors for missing voyages, duplicate serial numbers, validation failures, and save failures according to the request language.

I also adjusted unsuccessful response handling in the API client to read the `error` field with a fallback to `message`. This allows the interface to receive the error text actually returned by the server.

## Photo and document uploads

In the vehicle form, I added validation before upload: a 10 MB limit per file and separate MIME-type lists for photos and documents. Supported formats include JPEG, PNG, GIF, and WebP, as well as PDF, DOC, DOCX, and TXT.

When users select multiple files, invalid files produce error messages while valid files continue uploading. Users receive a notification showing the number of successfully uploaded photos or documents. Server errors for individual files are displayed separately.

I added toast notifications for failed requests and network errors. After each upload attempt, the file input resets so users can select the same file again.

## Aligning attachments and server validation

I updated the Joi schemas for creating and updating vehicles, including vehicles nested in voyage creation and update requests. The schemas now match the existing `files` and `photos` structures, containing the file identifier, original and stored filenames, path, type, MIME type, size, and upload date. I also added support for the attachment folder identifier.

This resolved the mismatch between the metadata returned by uploads and submitted by the form and the fields accepted by server validation. The change covered attachment handling in both individual vehicle operations and nested voyage data.

## Notifications and appearance

I integrated React Toastify at the application level and used it for file upload results. Messages for client-side restrictions, successful uploads, and failures received Russian and English translations.

I fixed the color scheme to light in the document and global styles and disabled automatic dark styling. The application and native browser controls now retain their appearance regardless of the user's system theme.

## Technologies

| Area | Tools |
| --- | --- |
| Application | Next.js 15, Pages Router, React 19, JavaScript |
| Interface | Tailwind CSS 4, Headless UI, Heroicons |
| Localization | next-i18next, i18next, JSON dictionaries, Russian and English |
| API | Next.js API Routes, Fetch API, REST, Accept-Language |
| Attachments | FormData, MIME checks, file size limits, file metadata |
| Validation and data | Joi, MongoDB, Mongoose |
| Notifications | React Toastify |

## Outcome

I extended localization across operational screens and connected request language to translated errors when adding a vehicle to a voyage. I improved the attachment upload flow with validation before upload, partial-success handling, notifications, and repeat file selection.

On the server, I aligned validation schemas with photo and document metadata. I also standardized the application's light appearance. My contribution covered the user interface and the related API and data validation logic.

## Short portfolio description

Improved Shipit, a maritime shipping management application built with Next.js and React. Extended Russian and English localization for the voyage register and forms, added language-aware API requests, and translated vehicle creation errors. Improved photo and document uploads with file size and format checks, partial-success handling, and toast notifications. Aligned server validation with attachment metadata and standardized the application's light appearance.
