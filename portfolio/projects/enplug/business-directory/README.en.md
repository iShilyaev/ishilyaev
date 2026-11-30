# Enplug Business Directory interactive business listings

[Русская версия](README.md) · [Enplug overview](../README.en.md) · [All case studies](../../../README.en.md#web-apps)

**Industry:** interactive directories for digital displays.\
**My role:** frontend development for the admin dashboard and display application, directory API integration, and Enplug SDK integration.

I worked on a business directory for Enplug, developing both the content management interface and the visitor-facing application for an interactive display. My work covered projects, categories, business profiles, advertising blocks, and publishing the selected directory to screens.

## The challenge

Visitors need a clear route from categories to a specific business and its contact details. Administrators need to maintain the directory, update organizations, images, descriptions, and advertising, and configure the appearance of each project.

The application connects these workflows. Content is stored through the directory API, the dashboard provides management forms, and the display application presents the selected project within Enplug.

## Projects and appearance

I developed project list, creation, and editing interfaces. A project groups categories, businesses, and advertising materials, and stores its name, logo, background color, and text color.

I connected logo uploads, API saving, and data refresh after changes. The display application uses project parameters to style its pages, allowing each project to have its own directory appearance.

## Categories and businesses

I worked on category management, including names, images, and text colors. From a category, administrators can access related businesses and their editing forms.

For businesses, I developed forms containing names, descriptions, categories, cover images, and thumbnails. Contact fields include addresses, phone numbers, email, websites, and social links. Image uploads are submitted to the API through FormData.

This structure follows the visitor's navigation: category, business list, and detailed profile. Administrators edit data in the same domain context in which it appears on the display.

## Advertising materials

I developed interfaces for managing project advertising blocks. The form supports a title, description, image, and text color. These blocks appear alongside the directory content on the display application's home page.

Directory information and advertising are managed within the same project. Image uploads follow the approach used by the other admin forms.

## Interactive display navigation

I worked on category pages, business lists, and detailed organization profiles. Lists use thumbnails and descriptions, while profiles show cover images and contact information.

Redux holds the selected category and business. Routing connects directory screens, and styling comes from the current project. Inactive businesses are excluded from the visitor-facing list.

I connected click and touch interaction to the Enplug Player SDK so the application prevents platform interruption while a visitor interacts with it. This supports the directory's user-directed navigation flow.

## Enplug and API integration

In the admin dashboard, I integrated Enplug account retrieval and asset management. Publishing stores the selected project's parameters in an asset that the display application receives.

The standard Enplug dialog provides display selection, scheduling, and duration controls. The display application receives its next asset, identifies the project, and loads its categories, businesses, and advertising from the API.

I organized the client integration with the PHP and Phalcon server around projects, categories, businesses, and advertising. Separate Redux state sections and actions handle loading, creation, and editing.

## Technologies used

| Area | Tools |
| --- | --- |
| Interfaces | React, JavaScript, React Router |
| State | Redux, React Redux, redux-actions |
| Forms and UI | Reactstrap, Availity Reactstrap Validation, React Dropzone |
| Styling | Sass, CSS, project appearance parameters |
| Integration | Axios, REST API, FormData |
| Platform | Enplug Dashboard SDK, Enplug Player SDK |
| Server environment | PHP, Phalcon |
| Build tools | Webpack, Babel |

## Outcome

I connected directory management with its use on an interactive display. Administrators work with projects, categories, businesses, and advertising, while visitors navigate to an organization and its contact details.

My contribution covered both frontend applications, forms and image uploads, state and routing, domain API integration, and publishing through Enplug.

## Short portfolio description

Developed an Enplug admin dashboard and interactive business directory with React and Redux. Worked on projects, categories, business profiles, advertising blocks, image uploads, and appearance settings. Connected the directory API to display navigation and Enplug SDK publishing, and integrated click and touch events with application interruption controls.
