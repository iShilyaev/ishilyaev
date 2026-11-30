# Enplug Keyvision Newsfeed for digital displays

[Русская версия](README.md) · [Enplug overview](../README.en.md) · [All case studies](../../../README.en.md#web-apps)

**Industry:** project news and announcements on digital displays.\
**My role:** frontend development for the admin interface and news player, Keyvision API integration, and Enplug SDK integration.

I worked on an application that presents Keyvision news on Enplug displays. My contribution covered the source connection and publishing interface, API data retrieval, and display presentation that adapts to screen orientation.

## The challenge

Project news needs to reach digital displays from an existing system. Administrators need to connect the source and assign its configuration to screens. The player needs to retrieve news and present it sequentially with images, text, and project branding.

The admin application handles source connection and placement. News content comes from Keyvision through its API.

## Connecting the source

I developed a configuration form with email, password, and project name fields. The form calls the Keyvision authentication API and receives a token for data access.

The token and project name are passed into the Enplug publication configuration. The configuration list shows the project and lets administrators change placement parameters or delete the publication.

This embeds external source connection into the Enplug administration workflow.

## Managing publications

I integrated the application with the Enplug Dashboard SDK for asset and display group retrieval, publication creation, editing, and deletion.

Saving a configuration uses the platform's standard dialog for choosing displays and a schedule. Placement editing also provides duration settings. The publication list refreshes after creation or deletion.

Administrators control which screens show the connected feed through familiar Enplug controls.

## Loading news and project information

In the player, I connected next-asset retrieval with Keyvision API requests. The configuration token is used to load project information and news.

The newsfeed request filters for materials intended for Enplug. Each display card includes an image, date, title, text, and project logo.

The retrieved collection advances every ten seconds and starts again after the last item. The player cycles through the loaded set; source data is retrieved when the feed loads.

## Portrait and landscape presentation

I developed two content layouts. In portrait mode, the image and text are arranged vertically. In landscape mode, they occupy adjacent areas of the screen.

Orientation comes from Enplug settings. When no value is provided, the application uses the window's width and height. This allows one player implementation to support vertical and horizontal displays.

I integrated the Enplug Player SDK for startup and configuration retrieval. API data and orientation are held in React state and determine the display card's content and layout.

## Technologies used

| Area | Tools |
| --- | --- |
| Applications | Next.js 12, React 18, TypeScript, Pages Router |
| UI | Mantine, Mantine Form, CSS |
| Integration | Axios, Keyvision REST API, token authentication |
| Platform | Enplug Dashboard SDK, Enplug Player SDK |
| Presentation | Portrait and landscape layouts, cyclic news presentation |
| Dates | Moment.js |

## Outcome

I connected the Keyvision news source to Enplug publishing and a display player. The admin interface connects a source and assigns displays, while the player presents the collection with project branding.

My contribution included both frontend applications, authentication and API integration, asset management, and news card layouts for two screen orientations.

## Short portfolio description

Developed a Keyvision Newsfeed integration for Enplug with Next.js and TypeScript. Worked on source connection, publication management, and display assignment through the Enplug SDK. Integrated news and project logo retrieval, cyclic presentation, and portrait and landscape layouts in the player.
