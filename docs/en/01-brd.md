# AugBridge Commerce - 01 Business Requirements Document (BRD)

# 1. Introduction

## 1.1 Project Overview

AugBridge Commerce is an independent case study on improving the order fulfillment process of a business that sells personalized products on Etsy. The project focuses on automating order intake, validation, supplier assignment, and order tracking to reduce manual work and improve operational control.

## 1.2 Business Context

AugBridge Commerce sells personalized products through 6 Etsy shops and works with 3 external suppliers for production and shipping. The business typically handles about 400 orders per week, but volume can reach 2,800 orders per week in peak season. The current process relies on several separate tools, including Etsy, supplier systems, spreadsheets, chat, and an internal task website.

Product Development struggles to manage product data and supplier selection rules. Meanwhile, Customer Support has to select suppliers, re-enter order details, check order status, and update tracking numbers manually across multiple systems.

## 1.3 Problem Statement

Because the systems are not integrated and the process depends on manual work, order information is scattered, making it difficult to track an Order Line from end to end. In particular, orders that are stalled or at risk of missing the ship-by date are hard to identify in time to act.

## 1.4 Business Objectives and Success Metrics

The project has two main objectives: early detection of Order Lines that are stalled or at risk of missing the ship-by date, and a reduction in manual work during order processing.

Success will be measured by the on-time shipping rate, the percentage of late Order Lines flagged before the ship-by date, the manual handling time per order, and the time it takes to update tracking on Etsy after the supplier provides the shipping information. These metrics will be measured on the current process for 2 weeks before the Initial Rollout (baseline) and again during the Initial Rollout for comparison.

The number of open exceptions per day will be used to monitor workload, not as a success metric. Because no baseline data is available yet, targets will be set once it has been collected.

## 1.5 Scope

| In Scope | Out of Scope |
| --- | --- |
| • Standardize order management and processing from intake to completion.<br>• Centralize product data and supplier selection rules.<br>• Standardize artwork preparation for personalized orders before they are sent to suppliers.<br>• Automate the exchange of order, status, and tracking data with Etsy and suppliers.<br>• Establish progress monitoring, exception detection, and exception handling.<br>• Define the responsibilities of Product Development, Customer Support, Designer, and Team Lead in the new process. | • Dashboards and periodic reports.<br>• Changes to suppliers' systems or internal operations.<br>• Payment and refund management on Etsy.<br>• Customer requests for order changes, cancellations, returns, or remakes.<br>• Product research, Design Task management, and Etsy listing creation.<br>• Creating, editing, versioning, and storing artwork files.<br>• Changes to the organizational structure or staffing. |

## 1.6 Glossary and Abbreviations

This section defines the abbreviations and terms used in the BRD.

| Abbreviation | Meaning |
| --- | --- |
| PD | Product Development |
| CS | Customer Support |
| SKU | Stock Keeping Unit – product code |
| API | Application Programming Interface |
| BRD | Business Requirements Document |
| UAT | User Acceptance Testing |
| RACI | Responsible, Accountable, Consulted, Informed – responsibility matrix |
| SQL | Structured Query Language |

| Term | Definition |
| --- | --- |
| Workspace | The central place to store and manage orders, products, suppliers, and issues that need action. |
| Integration Component | The component that connects the Workspace with Etsy and suppliers via API (proposed). |
| Order | An order placed on Etsy. An Order can contain multiple Order Lines. |
| Order Line | A single product within an Order. Validation, supplier assignment, and progress tracking are done at this level. |
| Product Type | A category of product, for example MUG-11OZ. Multiple SKUs can belong to the same Product Type. |
| Supplier Mapping | The rule that determines which supplier is used for each Product Type. |
| Supplier Assignment | The assignment of a supplier to each Order Line, either automatically based on the mapping or by CS when the Order Line is reassigned. |
| Exception | An issue that requires action from the responsible role. There are four types: X1–X4. |
| Exception Queue | The list of Order Lines that need action, sorted by priority and ship-by date. |
| X1 | Incorrect order details, missing Supplier Mapping, supplier rejection, or unknown submission result. |
| X2 | A stalled Order Line. |
| X3 | An Order Line at risk of missing the ship-by date: the supplier's expected handover date is after the ship-by date, or the ship-by date has passed or is no more than one business day away. |
| X4 | A failure to sync an Order's tracking number to Etsy. |
| Escalation | A notification sent to the Team Lead when a High-priority exception has had no owner for longer than the defined time limit. |
| Manual Review | The status of an Order Line that is waiting for CS because no suitable supplier is available. |
| Ship-by date | The deadline for the shop to ship an order, as set by Etsy. |
| Standard Artwork | The standard design file for a SKU, managed by PD. |
| Personalization | Custom content (Personalization Details) that the customer enters when ordering on Etsy. It is used to classify Order Lines. |
| Personalized Artwork | A design file created by the Designer for a specific Order Line based on the customer's request and stored on Google Drive. The Workspace stores only the Artwork URL. When an Order Line requires Personalized Artwork, Standard Artwork is not used as a substitute. |
| Standard / Personalized Order Line | A Personalized Order Line has valid Personalization Details from the Etsy order and requires its own Personalized Artwork. A Standard Order Line has no Personalization Details and uses the SKU's Standard Artwork. |
| Artwork Ready | The Artwork URL meets the technical conditions for being sent to the supplier. This is not a design quality check. |
| As-Is / To-Be | The current process / the proposed process after improvement. |
| Discovery | The phase for validating assumptions and gathering the information needed before development starts. |
| Baseline | Initial measurements used as the reference point for comparing results after rollout. |
| Initial Rollout | The first rollout phase after UAT, limited to 1 Etsy shop that sells Standard products. |
| Go-live | The point at which the system is officially put into use. |

## 1.7 Document Conventions

- **IDs:** BIZ-xx (business requirement), BR-xx (business rule), PP-xx (pain point), X1–X4 (exception)
- **Keywords:** "must" indicates a mandatory requirement; "should" indicates a recommended one.
- **Time:** Times use the 24-hour format in the Asia/Ho_Chi_Minh time zone (GMT+7). Business days are Monday to Friday, excluding public holidays, and business hours are 08:00–17:00.

# 2. Stakeholder Analysis

The project identifies 8 stakeholder groups. In the To-Be process, Product Development, Customer Support, Designer, Team Lead, and Developer use or help operate the Workspace. The Developer is a proposed role and is not necessarily part of the current team. Suppliers and customers are external stakeholders and do not use the Workspace directly.

## 2.1 Stakeholders, Roles, and Responsibilities

| Stakeholder | Type | Responsibilities | Key Needs |
| --- | --- | --- | --- |
| Product Development (PD) | Internal | Manages product information and maintains SKUs, Standard Artwork, and Supplier Mapping. | Easily update product information and Supplier Mapping; quickly identify missing or invalid data. |
| Customer Support (CS) | Internal | Monitors orders, resolves issues, and moves orders to another supplier when the current supplier rejects them. | Easily track order status, quickly find orders that need action, and reduce manual work. |
| Designer | Internal | Creates product artwork. For Personalized Artwork, uploads the file to Google Drive and updates the Artwork URL on the Order Line. | Clear information on which products need new or additional artwork. |
| Team Lead | Internal | Coordinates operations, monitors progress, and receives escalated cases. | Visibility into order progress and timely identification of cases that need priority. |
| Management | Internal | Approves the solution, budget, and key project decisions. | A clear view of costs, benefits, and risks to make informed decisions. |
| Supplier | External | Receives and produces orders, and provides shipping status and tracking updates. | Complete, accurate order information that is easy to process. |
| Customer | External | Places orders on Etsy and receives tracking information. | On-time delivery and the ability to track the shipment. |
| Developer | Proposed (To-Be) | Builds the Workspace, configures access rights, and integrates it with Etsy and supplier systems. | Clear business requirements, integration details, and the access needed to build the solution. |

**Pain points by primary user role:**

| Role | Pain Points |
| --- | --- |
| Customer Support (CS) | • Has to select a supplier manually for each Order Line<br>• Has to exchange personalization content and artwork links with the Designer via chat<br>• Has to re-enter order details and artwork links in supplier systems<br>• Has to log in to each supplier system to check order status<br>• Has to copy tracking numbers to Etsy |
| Product Development (PD) | • Product data and supplier selection rules are difficult to manage<br>• Missing or invalid product data is difficult to identify |
| Team Lead | • Order, supplier, and status information is spread across multiple systems<br>• Order Lines that are stalled or at risk of missing the ship-by date are identified late |

## 2.2 RACI Matrix

| Activity | PD | CS | Designer | Team Lead | Management | Supplier | Developer |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Create and maintain product data (SKU, Product Type, Standard Artwork) and Supplier Mapping. | R/A | I | C | I | – | – | C |
| Resolve exceptions related to SKU, Standard Artwork, and Supplier Mapping. | R/A | I | C | – | – | – | – |
| Resolve Order Lines with missing order details or personalization content. | – | R/A | – | – | – | – | – |
| Create Personalized Artwork, upload it to Google Drive, and update the Artwork URL for Order Lines that require personalization. | – | C | R/A | – | – | I | C |
| Move an Order Line to another supplier when the original supplier rejects it, or place it in Manual Review when no suitable supplier is available. | I | R/A | – | I | – | C | – |
| Handle Order Lines that are stalled or at risk of missing the ship-by date. | – | R/A | – | I | – | C | – |
| Resolve tracking sync failures. | – | R/A | – | – | – | – | I |
| Receive and handle escalations for High-priority exceptions without an owner. | – | C | – | R/A | – | – | – |
| Monitor and resolve system integration errors. | – | I | – | I | – | C | R/A |
| Approve changes to business rules, access rights, and system integrations. | C | C | – | C | R/A | – | C |
| Perform UAT and approve go-live. | R | R | R | R | A | C | C |

*R = Responsible, A = Accountable, C = Consulted, I = Informed.*

## 2.3 Elicitation Plan

| Stakeholder | Technique | Questions to Explore |
| --- | --- | --- |
| Customer Support | Interviews, observation | • What criteria are used to select a supplier for each Order Line?<br>• How long does the manual work take per order? |
| Product Development | Interviews | • Where do customers enter personalization content when ordering on Etsy?<br>• How will existing SKU data be migrated to the Workspace? |
| Designer, Product Development | Interviews | • Where does the Designer receive design requests from?<br>• What sharing permissions are used to give suppliers access to Personalized Artwork files on Google Drive? |
| Team Lead | Workshop | • When should an exception be created and closed?<br>• What happens next to an Order Line in Manual Review?<br>• Can an Order Line have more than one tracking number? |
| Supplier, Developer | Questionnaire | • Can the API receive orders and Artwork URLs?<br>• Can the supplier open and download files from Google Drive?<br>• Does the API support duplicate order checks or prevention?<br>• Can the supplier reject an order after accepting it?<br>• How does the supplier handle artwork changes after the order has been sent? |
| Management, Developer | Meeting | • Which platform will be selected for the Workspace?<br>• How will the Developer be engaged on the project?<br>• What level of data backup and recovery is required? |

# 3. Business Process Analysis

Order processing currently relies on multiple separate systems and 4 manual steps performed by Customer Support, not including the artwork exchange with the Designer for personalized orders. Without system integration, centralized data, or clear criteria for identifying Order Lines that need action, it is difficult to monitor orders and detect issues.

## 3.1 As-Is Process

![As-Is Process](../../assets/en/as-is-process.png)

*Figure 1. As-Is Process – Current Order Processing*

The current process for handling an order consists of the following steps:

1. The internal task website creates the SKU. After writing the product description, Product Development assigns the Product Type and shop. The SKU is used in the Etsy listing and carried over to the Order Line when an order is placed.
2. The customer places an order on Etsy.
3. Customer Support manually selects a supplier to fulfill each Order Line.
4. For personalized orders, Customer Support sends the customer's personalization content to the Designer via chat. The Designer creates the artwork and sends back the file link.
5. Customer Support re-enters the order details and artwork link in the supplier system. If any information is missing, Customer Support contacts the relevant parties via chat.
6. Customer Support checks production and shipping status by logging in to each supplier system.
7. When the supplier provides a tracking number, Customer Support copies it to Etsy.

Observation: Throughout the process, order data and status are scattered across multiple systems, making centralized tracking difficult. Stalled Order Lines are often identified late, sometimes only after a customer complains.

## 3.2 Pain Points

| ID | Pain Point | Impact |
| --- | --- | --- |
| PP-01 | Order, supplier, and status information is stored in multiple separate systems. | It is difficult to monitor Order Lines that need action in one place. |
| PP-02 | Customer Support has to select a supplier manually for each Order Line. | This takes time and carries a risk of selecting the wrong supplier. |
| PP-03 | Order details and artwork have to be re-entered in the supplier system, and missing information is clarified via chat. | Manual work and the risk of data errors increase. |
| PP-04 | Customer Support has to check order status manually in each supplier system. | Tracking takes effort, and stalled orders are difficult to spot. |
| PP-05 | Tracking numbers have to be copied manually from the supplier to Etsy. | Customers may receive tracking updates late. |
| PP-06 | Order Lines that are stalled or at risk of missing the ship-by date are often identified late, sometimes only after a customer complains. | There is a higher risk of not being able to act before the ship-by date. |
| PP-07 | Personalization content and artwork links are exchanged between Customer Support and the Designer via chat. | It is unclear which Order Lines are still waiting for artwork, so orders may be missed or sent to the supplier late. |
| PP-08 | Product Development struggles to manage product data and supplier selection rules, and missing or invalid data is difficult to identify. | Missing information is discovered only when Customer Support processes the order and has to follow up via chat. |

## 3.3 Root Cause Analysis

Order Lines that are stalled or at risk of missing the ship-by date are often identified late because CS has to check status manually in each system. The systems are not integrated, so there is no central source of information to monitor. In addition, there are no agreed criteria for determining when an Order Line is stalled or at risk of missing the ship-by date.

| Root Cause | Solution Approach |
| --- | --- |
| There is no mechanism to assign suppliers automatically based on Product Type. | Supplier Mapping and automatic Supplier Assignment. |
| There is no integration to exchange order, status, and tracking data between systems. | Integration for order intake, order submission, status updates, and tracking sync. |
| There is no central place for Order Line information and personalized artwork. | A shared Workspace to manage and track orders. |
| There are no criteria for identifying Order Lines that need action. | Exception detection rules and an Exception Queue. |

Hypothesis to validate: The lack of system integration may be the cause of manual data entry and manual status checks. The feasibility of integrating with Etsy and the suppliers needs to be confirmed during Discovery, including API access and the ability to meet the business requirements.

## 3.4 Supporting Data Summary

An analysis of 12 weeks of simulated data covering 10,685 orders shows that normal weeks range from 380 to 520 orders, while the busiest peak week reaches 2,750 orders, about 6 times the average of a normal week.

The data shows an increase in order volume during peak season, but it is not sufficient to determine the causes of delays or the actual number of exceptions. These indicators will be monitored during the Initial Rollout. The SQL results and data limitations are documented in [04 – Supporting Analysis](04-supporting-analysis.md).

# 4. Business Requirements

## 4.1 Business Requirements List

| ID | Requirement | Acceptance Criteria |
| --- | --- | --- |
| BIZ-01 | Provide a centralized Workspace for Order, Order Line, supplier, status, tracking, and exception information. | Customer Support can search by Etsy Order ID and view the Order Lines and related information in one place. |
| BIZ-02 | Automatically assign a supplier to each Order Line based on Supplier Mapping, and allow Customer Support to select another supplier when the current supplier rejects the Order Line. | Order Lines with a valid mapping are automatically assigned a supplier. When a supplier rejects an Order Line, Customer Support can select another supplier without changing the original mapping. |
| BIZ-03 | Receive orders from Etsy, classify Order Lines as Standard or Personalized, validate them, and send them to suppliers without manual re-entry. | Order Lines are classified using the Personalization Details from Etsy before the corresponding process is applied. Order Lines with complete information are sent to the supplier. Order Lines with missing data are held until the data is corrected. Personalized Order Lines are sent only when the artwork is Ready. |
| BIZ-04 | Receive status updates from suppliers and centralize Order Lines that need action in the Exception Queue. | Order Lines that have errors, are stalled, or are at risk of missing the ship-by date are added to the Exception Queue with a reason and priority. |
| BIZ-05 | Automatically sync tracking numbers to Etsy and log sync failures for follow-up. | The first tracking number of each Order is synced to Etsy without manual work. Sync failures are logged for follow-up. |

## 4.2 Key Business Rules

The following rules directly affect how suppliers are assigned and how tracking numbers are handled.

| ID | Rule |
| --- | --- |
| BR-01 | Each Order Line can be assigned to only one supplier at a time. |
| BR-02 | Only Customer Support can move an Order Line to another supplier, and only when the current supplier rejects it before accepting the order. |
| BR-03 | Only the first tracking number of an Order is synced to Etsy. Subsequent tracking numbers are stored in the Workspace only. |

# 5. Proposed Business Solution

## 5.1 Solution Overview

The proposed solution uses a centralized Workspace to manage Orders, Order Lines, SKUs, Product Types, Supplier Mapping, and exceptions. Product Development maintains product data, the Designer updates the Artwork URL for Personalized Order Lines, Customer Support monitors and processes orders, and the Team Lead oversees operations. The internal task website is no longer used in the To-Be process.

The proposed Integration Component connects the Workspace with Etsy and all three suppliers via API. It supports order intake, order submission, status updates, and tracking sync. Suppliers continue to process orders in their own systems, while customers continue to place orders and contact the shop through Etsy.

A low-code platform is being considered for the Workspace because it can manage linked data and supports automation. However, the platform has not been selected yet. The Developer is responsible for assessing technical feasibility, and Management approves the implementation option (see section 6). A comparison of the three options is available in [04 – Supporting Analysis](04-supporting-analysis.md).

The solution is planned to roll out in two phases: an Initial Rollout for 1 Etsy shop that sells Standard products, followed by the remaining shops. Personalized Order Lines remain in the project scope but will be rolled out after the Initial Rollout. The rollout will expand to the remaining shops only when UAT meets its exit criteria ([document 03](03-uat-test-cases.md)), the success metrics meet expectations ([document 04, section 4.1](04-supporting-analysis.md#41-expected-results-and-measurement)), open defects and risks have been reviewed, and stakeholders have given their approval. Personalized products will be rolled out only when the open items on the Artwork URL have been confirmed and UAT for this group has passed.

## 5.2 To-Be Process

![To-Be Process](../../assets/en/to-be-process.png)

*Figure 2. To-Be Process – Proposed Order Processing*

The To-Be process automates order intake, Order Line classification, data validation, supplier assignment, order submission, status tracking, and tracking sync. The system reads the Personalization Details from the Etsy order and classifies each Order Line as Standard or Personalized before applying the corresponding process. Valid Order Lines are processed automatically. Customer Support steps in only when an exception appears in the Exception Queue.

Product Development continues to manage product data in the Workspace. For Personalized Order Lines, the Designer creates the artwork, uploads it to Google Drive, and updates the Artwork URL. The system sends the Order Line to the supplier only when the artwork is Ready.

Once an exception is resolved, the Order Line returns to the relevant step and continues through the process.

# 6. Dependencies and Open Business Decisions

The following items need to be confirmed or decided before the solution is implemented.

| Item to Confirm or Decide | To Be Confirmed By |
| --- | --- |
| Does the Etsy API support connecting all 6 shops? What access requirements need to be met? | Developer |
| Do the access rights, API limits, and product codes of all 3 suppliers meet the integration requirements? | Developer |
| Which Workspace platform will be selected, and can it handle about 2,800 orders per week? | Management, Developer |
| Can suppliers receive the Artwork URL via API and access files on Google Drive? | Developer, Product Development |
| Will the Developer work full-time, part-time, or on an outsourced basis? | Management |
| How will SKU data be migrated from the internal task website to the Workspace? | Product Development, Management |

**Constraints:** The budget, timeline, and staffing have not been defined. Management needs to confirm these constraints before implementation planning.
