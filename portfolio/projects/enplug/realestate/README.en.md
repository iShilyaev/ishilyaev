# Enplug Real Estate property listings for digital displays

[Русская версия](README.md) · [Enplug overview](../README.en.md) · [All case studies](../../../README.en.md#web-apps)

**Industry:** digital signage for real estate agencies.\
**My role:** development and refinement of the player and admin frontend, Domain, REA, and Enplug integrations, and a Node.js proxy for REA.

I worked on an application for presenting properties on Enplug displays and an admin dashboard for managing publications. My contribution covered retrieving listings from external services, selecting properties, working with display groups, appearance settings, previews, and adapting the player to different data providers.

## The challenge

A real estate agency needs to turn listings from its data source into a display presentation: select properties for sale and rent, assign them to screens, and customize their appearance.

The admin dashboard connects available listings with published Enplug records. The player receives publication parameters and presents photographs, addresses, prices, property features, and agent information.

## Domain and REA integrations

I developed the application with its Domain integration and adapted it to REA. The differences affected authentication, response formats, and data structures: the Domain integration used JSON responses, while REA provided an XML export.

For REA, I integrated XML parsing through xml2js and processing for sale and rental listings. I refined address, image, price, and agent data handling. List processing accounts for responses containing either a single record or an array.

For agent profiles, I used shared functions to extract names, phone numbers, and photographs from different data structures. A name can arrive as a string or structured fields; a phone number can be a direct value or a nested object. A placeholder is used when no photograph is available.

## Available listings and publishing

I worked on the available listings section, including its list view, address search, sale and rental filters, sorting, and multiple selection. The interface shows how listings relate to publications and displays.

I connected publishing to the Enplug Dashboard SDK. Selected properties become assets containing listing identifiers and appearance settings. Through the Enplug dialog, users choose display groups, schedules, and presentation duration.

The application also supports publishing an agency collection by listing type. The player receives an agency identifier and category, retrieves the relevant properties, and presents them sequentially.

## Managing active publications

I developed the active listings section with card and table views. My work included filtering by display, viewing assignments, editing publications, and deletion with confirmation.

The card view supports reordering through drag and drop. The interface first presents the proposed order, allowing users to save or cancel their changes. Saving updates publication data through the Enplug SDK.

Bulk actions support publishing selected listings and changing screen assignments. Selection state is connected to publication data so operations apply to the intended records.

## Agency settings and previews

I refined profiles, agency assignment, and the Agency ID change workflow. Changing the agency resets related listing data so the interface can load information for the new office.

In appearance settings, I worked on background and text colors for different card areas, QR code parameters, and previews. Users can switch between portrait and landscape views and open an enlarged layout preview.

The preview allows users to review colors and information placement before publishing. Appearance parameters are included in the asset data used by the player.

## Player and display layouts

I developed several property card layouts for different screen dimensions. They include the main image, address, price, property features, and agent information. The application chooses a layout based on its window dimensions.

The player integrates with the Enplug Player SDK to signal startup, receive the next record, and control interruption during collection playback. In collection mode, listings advance at a configured interval.

The application's server component provides storage for listing and agent data used by the player. This sits alongside the external APIs and Enplug publication settings.

## REA proxy

I added a separate Node.js and Express application for exchanging OAuth tokens and retrieving REA listing exports. The proxy builds the authentication request on the server, caches the returned token in memory with its expiry time, and forwards XML responses to client applications.

I connected environment variables for REA credentials, request rate limits, and CORS rules for specified dashboard and player origins. Response forwarding accounts for headers that need recalculation after the HTTP client processes the response body.

## Technologies used

| Area | Tools |
| --- | --- |
| Interfaces | React, JavaScript, React Router |
| State | MobX, mobx-react |
| UI and styling | Reactstrap, Sass, React Color, react-grid-dnd, react-beautiful-dnd |
| Platform | Enplug Dashboard SDK, Enplug Player SDK |
| Data | Domain API, REA API, OAuth 2.0, Axios, XML, xml2js |
| Server environment | PHP, Phalcon, Node.js, Express |
| Proxy | node-fetch, CORS, express-rate-limit, dotenv |
| Build tools | Webpack, Babel |

## Outcome

I developed the connected workflow from retrieving listings to managing their presentation: available properties, screen publications, agency settings, previews, and player behavior. Adapting the application to REA involved interface changes, a new data format, and a separate server proxy.

The dashboard provides tools for selecting and assigning properties to displays, while the player uses publication data for presentation. The project combined admin interface development, display layouts, and integration with multiple APIs.

## Short portfolio description

Developed an Enplug real estate application with a React and MobX admin dashboard and display player. Worked with Domain and REA, XML exports, property search and selection, publishing to display groups, bulk actions, and presentation order. Refined agency settings, portrait and landscape previews, and display card layouts. Added a Node.js proxy for OAuth and REA requests.
