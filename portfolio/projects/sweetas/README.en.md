# Sweet As Money — loan calculator and online application

[Русская версия](README.md) · [All case studies](../../README.en.md#web-apps)

**Industry:** fintech, online consumer loan applications in New Zealand.\
**My role:** frontend development of the calculator, multi-step application form, and integrations with the application API, Credit Sense, and Lead Market.

I worked on Sweet As Money, an application where users choose a loan amount and term, see an estimated weekly repayment, and complete an application. I connected the calculator, forms, and external services into a single workflow, from the initial estimate to submission and the next stage of application processing.

## The challenge

A loan application requires several groups of information: personal details, contacts, identification and employment details, income, and expenses. Users also need to provide consent and confirm the final loan parameters.

The application needs to guide users through these stages, retain their input between steps, and submit it to an API. The subsequent route depends on the server response: continuing through Credit Sense, offering a partner journey through Lead Market, or displaying confirmation that the application has been received.

## Calculator and application entry

I developed a calculator with sliders for the loan amount and term and an estimate of weekly repayments that updates as values change. The preserved implementation supports amounts from $300 to $1,500 and terms from 2 to 13 weeks. The calculation includes interest and fixed fees configured in the application.

The selected parameters are kept in shared state and populated into the final form step, where users can adjust the amount and term before submitting.

Links from other pages can pass the amount and term as URL parameters. The application reads these values and opens the form. A separate display mode shows only the calculator on the initial screen, without the promotional content or application button.

## Multi-step application form

I implemented forms for personal details, acceptance of terms, contact information, identification and employment, financial circumstances, and confirmation of the loan parameters. A step indicator helps users follow their progress.

The forms include required fields, matching email confirmation, and limits on the amount and term. Conditional fields depend on user responses: an explanation for the “Other” loan purpose, driving licence or passport details, benefit payments, and the frequency of income and expenses.

I integrated Google Places Autocomplete for address entry. The selected address is split into fields for the API: house number, street, suburb, city, and postcode. Modal hints explain individual fields, including the alternative contact.

Data from each step is merged into MobX state. Before submission, dates are converted to the API format and the application is serialized into FormData. A loading indicator is displayed during the request.

## Application API and routing

I connected the interface to API operations for creating and retrieving applications. The server response provides the application identifier and the next processing stage, which determines the route shown to the user.

A separate entry point accepts the identifier of an existing application. The frontend retrieves it from the API and opens the appropriate processing stage. This allows users to continue the server-defined workflow from a link without completing the initial form again.

The implementation separates calculator and form state, API communication, and navigation. The server determines the next stage; the frontend handles input, data submission, and presentation of the appropriate screen.

## Credit Sense and Lead Market

For Credit Sense, I integrated an embedded iframe and handled events from the external service. The application identifier is passed as a reference to the current submission. Callback events route users to a receipt confirmation or a message explaining that processing cannot continue. Completion of this stage is not presented as loan approval.

In the Lead Market workflow, users first see an invitation to continue with partners and an explanation of data sharing with other lenders. After consent, the application requests a token from the API and loads the embedded partner interface.

The external integrations have separate test and production configuration, allowing their operating mode to be selected during the application build.

## Technical organization

The application uses React and JavaScript, MobX for shared state, and React Router for navigation. Hash routing and a build exported to a global object allow the interface to run as a JavaScript widget on a website page.

Forms use Reactstrap and Availity Reactstrap Validation. Styling is based on Bootstrap and Sass, with a Lottie animation on the initial screen. Mobile styling adjusts spacing, form layouts, and the step indicator.

## Technologies used

| Area | Tools |
| --- | --- |
| Interface | React 16, JavaScript |
| State and routing | MobX, mobx-react, React Router 4, mobx-react-router |
| Forms and styling | Reactstrap, Availity Reactstrap Validation, Bootstrap 4, Sass |
| Calculator and dates | react-input-range, react-datepicker, Moment.js |
| Integrations | Axios, REST API, FormData, Google Places Autocomplete |
| External services | Credit Sense iframe, Lead Market embedded widget, jQuery |
| Animation | Lottie |
| Build tools | Webpack 4, Babel |

## Outcome

My contribution covered the user journey from an initial repayment estimate to form submission and continuation through external services. I connected forms with shared state and the API, implemented conditional fields, and handled different application routes.

The result was an embeddable frontend for collecting loan applications, combining a calculator, guided data entry, and continuation through Credit Sense or Lead Market. The work brought together form development, state management, and third-party interfaces within the product workflow.

## Short portfolio description

Developed the Sweet As Money frontend with React and MobX, including a repayment calculator, multi-step loan application, and API integrations. Implemented conditional fields, Google Places address autocomplete, application submission, and routing based on server responses. Integrated Credit Sense and Lead Market to continue application processing.
