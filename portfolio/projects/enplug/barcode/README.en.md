# Enplug Barcode scanner and media catalog

[Русская версия](README.md) · [Enplug overview](../README.en.md) · [All case studies](../../../README.en.md#web-apps)

**Industry:** interactive display applications and barcode recognition.\
**My role:** frontend development for the scanner and admin interface, media API integration, and Enplug SDK integration.

I worked on an application that associates barcodes with media for presentation on a display. My work included camera scanning, finding records by recognized codes, the admin catalog, and configuration publishing through Enplug.

## The challenge

A user presents a barcode to the camera, and the application finds the associated material. Administrators prepare records, map codes to files, and publish the configuration to selected displays.

The workflow combines recognition, a data catalog, and result presentation. The display application and admin interface use a shared media API.

## Barcode catalog

I developed the code list interface with media cards and creation, editing, and deletion actions. Each record form supports a code and an attached file.

For uploads, I integrated Mantine Dropzone with file selection, drag and drop, type and size limits, and selected media presentation. Forms submit data to the API through FormData, and the list refreshes after saving.

The admin catalog supports image and video attachments. Videos use a dedicated preview icon in the list. The PHP and Phalcon API provides record operations and file uploads, and excludes deleted records from results.

## Admin sign-in

I worked on a two-step sign-in interface: email entry followed by one-time code verification through the API. After receiving a token, the client uses it for catalog requests and configuration publishing.

This connects media management and display application setup within one user workflow.

## Scanning and media matching

In the display application, I integrated Quagga for processing the camera video stream. Its configuration includes EAN, Code 128, and Code 39 variants. Recognition events pass the detected code into application state.

After receiving its Enplug configuration, the player loads the catalog from the API. It matches the recognized code against catalog records and presents the corresponding image in a card beside the scanning area.

A video presentation branch uses video-react. In the saved version, it plays a demonstration clip; playing arbitrary uploaded videos requires connecting the stored file URL to the player.

## Publishing through Enplug

I integrated the admin dashboard with the Enplug Dashboard SDK to retrieve assets and display groups, create publications, change their settings, and delete them.

An asset carries the configuration used to access the catalog. The standard Enplug dialog provides display selection, scheduling, and duration controls. The display application receives the configuration through the Player SDK and uses it to retrieve media.

This connects the admin catalog with the scanner running on a display.

## Technologies used

| Area | Tools |
| --- | --- |
| Applications | Next.js 12, React 18, TypeScript, Pages Router |
| UI and forms | Mantine, Mantine Form, Mantine Dropzone, Tabler Icons |
| Recognition | Quagga, camera video stream, EAN, Code 128, Code 39 |
| Integration | Axios, REST API, FormData |
| Platform | Enplug Dashboard SDK, Enplug Player SDK |
| Server environment | PHP, Phalcon, file uploads |
| Media | Images, video-react for video presentation |

## Outcome

I developed the connection between an admin catalog and a display scanner: code and file management, configuration publishing, camera recognition, and image lookup by barcode.

The project combined admin workflows with video stream processing and execution within Enplug. A separate video presentation branch provided a foundation for connecting uploaded clips.

## Short portfolio description

Developed an Enplug barcode scanner and admin catalog with Next.js, TypeScript, and Mantine. Integrated camera recognition through Quagga, code matching against API records, and image presentation. Worked on forms and file uploads, one-time code sign-in, and publishing display configurations through the Enplug SDK.
