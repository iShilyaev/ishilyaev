# Enplug applications for digital displays

[Русская версия](README.md) · [All case studies](../../README.en.md#web-apps)

**Industry:** digital signage, interactive displays, and content management.\
**My role:** development and refinement of mini applications, admin interfaces, API integrations, and Enplug SDK integration.

I worked on several applications within the Enplug ecosystem: real estate displays, an interactive business directory, a barcode scanner, and a Keyvision newsfeed. Across these products, I connected the management interface with the display application, covering data configuration, publishing, content presentation, and user interaction.

## The challenge

Digital displays serve different purposes. A real estate agency needs to present properties for sale and rent. Visitors need to find businesses through an interactive directory. Scanner users need content associated with a barcode. Project managers need to show news on a display.

Each workflow requires its own interface, data source, and presentation rules. The applications also need to run within Enplug, receive published settings, work with display groups, and participate in the player lifecycle.

## Admin interfaces and publishing

I developed configuration and content management interfaces for the individual applications. Business Directory includes projects, categories, business profiles, and advertising blocks. Real Estate includes available and published listings, display assignments, and appearance settings. Barcode manages mappings between barcodes and media. Keyvision connects a news source and publishes its configuration.

I integrated these workflows with the Enplug Dashboard SDK. The applications create, edit, and delete assets: records containing content or configuration for display. Screen selection, scheduling, and duration are configured through the platform's standard dialogs.

This connects domain-specific content management with the mechanism used to deliver content to displays.

## Display applications

I worked on both automatic content presentation and interactive interfaces. Real Estate and Keyvision show listings and news. Business Directory lets visitors move from a category to a business list and a detailed profile. Barcode uses a camera to recognize a code and find associated media.

Through the Enplug Player SDK, applications receive their next asset and signal that they have started. In the directory, user interaction prevents the platform from interrupting the application. Real Estate uses interruption controls during sequential presentation of a listing collection.

For property listings and news, I refined layouts for different screen formats. Real Estate includes layout variants and an appearance preview in its admin interface. Keyvision adjusts the placement of images and text to the display orientation.

## Integrations and data processing

In Real Estate, I worked with Domain and REA data sources, OAuth authentication, and listing preparation for the interface. The REA integration included XML export parsing, sale and rental data, addresses, photographs, and agent information. I added a separate Node.js proxy for REA requests, with server-side OAuth exchange and export forwarding to the client applications.

In the other applications, I connected interfaces to their respective APIs: the business directory, barcode media storage, and Keyvision news. Admin forms support file uploads, data saving, and list refresh after changes.

## Technical organization

The applications used different generations of the frontend stack. Real Estate used React, MobX, and Webpack; Business Directory used React and Redux. Barcode and Keyvision were built with Next.js, TypeScript, and Mantine.

The shared engineering task was connecting the domain API, the admin interface, and the display application. Interface state included selected records, published assets, appearance parameters, and data retrieved from external services.

## Technologies used

| Area | Tools |
| --- | --- |
| Interfaces | React, JavaScript, TypeScript, Next.js Pages Router |
| State | MobX, Redux, React hooks |
| UI and styling | Mantine, Reactstrap, Sass, CSS, drag and drop |
| Platform | Enplug Dashboard SDK, Enplug Player SDK |
| Integrations | Axios, REST APIs, OAuth 2.0, XML, xml2js |
| Server environment | PHP, Phalcon, Node.js, Express |
| Specialized workflows | Quagga barcode recognition, display layout previews |
| Build tools | Webpack, Babel, Next.js |

## Outcome

My contribution covered a collection of applications with different user workflows and a shared publishing mechanism through Enplug. I connected content management with presentation, refined display interfaces, and developed integrations with external data sources.

The project included tools for property listings, business directories, barcodes, and news. My work combined admin forms and lists, interfaces for public displays, and the runtime requirements of applications embedded in the platform.

## Short portfolio description

Developed and refined Enplug mini applications and admin interfaces for real estate displays, an interactive business directory, barcode scanning, and a Keyvision newsfeed. Integrated Enplug SDKs, publishing to display groups, and external APIs. Worked with React, Redux, MobX, Next.js, and TypeScript, and added a Node.js proxy for the REA integration.

## Detailed case studies

| Product | Case study |
| --- | --- |
| Real Estate — property displays | [Read more](realestate/README.en.md) |
| Business Directory — interactive directory | [Read more](business-directory/README.en.md) |
| Barcode — barcode scanner | [Read more](barcode/README.en.md) |
| Keyvision Newsfeed — news displays | [Read more](keyvision-newsfeed/README.en.md) |
