# AugBridge Commerce - 01 Business Requirements Document (BRD)

# 1. Introduction

## 1.1 Project Overview

AugBridge Commerce is an independent case study on improving order handling for a business that sells personalized products on Etsy. The project focuses on automating order intake, validation, supplier assignment and order tracking, so the team does less manual work and has better control over day-to-day operations.

## 1.2 Business Context

AugBridge Commerce sells personalized products through 6 Etsy shops and works with 3 external suppliers for production and shipping. The business usually handles about 400 orders a week, but in peak season this can rise to 2,800 orders a week. The current process uses many separate tools: Etsy, supplier systems, spreadsheets, chat and an internal task website.

Product Development has trouble managing product data and the rules for choosing a supplier. Customer Support has to choose the supplier, re-enter order details, check status and update tracking by hand across several systems.

## 1.3 Problem Statement

Because the systems are not connected and much of the work is manual, order information is scattered across tools. This makes it hard to follow an Order Line from start to finish, and especially hard to spot, in time, orders that are stalled or at risk of missing the ship-by date.

## 1.4 Business Objectives & Success Measures

The project has two main objectives: to spot early the Order Lines that are stalled or at risk of missing the ship-by date, and to reduce manual work in order handling.

Success is measured by the on-time shipping rate, the share of late Order Lines that were flagged before the ship-by date, the manual handling time per order, and the time it takes for tracking to appear on Etsy after the supplier provides it. These measures will be collected on the current process for 2 weeks before the Initial Rollout (baseline) and again during the Initial Rollout for comparison.

The number of open exceptions per day is used to track workload, not as a success measure. Since there is no baseline data yet, targets will be set once this data is available.

## 1.5 Scope

| In Scope | Out of Scope |
| --- | --- |
| • Standardize how orders are managed and handled, from intake to completion.<br>• Centralize product data and the rules for choosing a supplier.<br>• Standardize how artwork is prepared for personalized orders before they are sent to the supplier.<br>• Automate the exchange of orders, status updates and tracking with Etsy and the suppliers.<br>• Set up a way to track progress and to detect and handle exceptions.<br>• Define the responsibilities of Product Development, Customer Support, Designer and Team Lead in the new process. | • Dashboards and periodic reports.<br>• Changes to the suppliers' systems or internal processes.<br>• Payments and refunds on Etsy.<br>• Customer requests to change or cancel an order, return items or remake a product.<br>• Product research, Design Task management and creating Etsy listings.<br>• Creating, editing, versioning and storing artwork files.<br>• Changes to the team structure and staffing. |

## 1.6 Glossary and Abbreviations

This section explains the abbreviations and terms used in the BRD.

| Abbreviation | Meaning |
| --- | --- |
| PD | Product Development |
| CS | Customer Support |
| SKU | Stock Keeping Unit – product code |
| API | Application Programming Interface |
| BRD | Business Requirements Document |
| UAT | User Acceptance Testing |
| RACI | Responsible, Accountable, Consulted, Informed – role matrix |
| SQL | Structured Query Language |

| Term | Meaning |
| --- | --- |
| Workspace | The central place to store and manage orders, products, suppliers and issues that need action. |
| Integration Component | The component that connects the Workspace with Etsy and the suppliers via API (Proposed). |
| Order | An order on Etsy. It can have several Order Lines. |
| Order Line | One product in an Order. It is the unit for validation, supplier assignment and tracking. |
| Product Type | The type of product, for example MUG-11OZ. Many SKUs can share one Product Type. |
| Supplier Mapping | The rule that sets which supplier handles each Product Type. |
| Supplier Assignment | Assigning a supplier to each Order Line, either automatically from the mapping or by CS when it needs to be reassigned. |
| Exception | An issue that someone needs to handle. There are four types: X1–X4. |
| Exception Queue | The list of Order Lines that need action, sorted by priority and Ship-by Date. |
| X1 | Wrong order details, a missing Supplier Mapping, a supplier rejection, or an unknown submission result. |
| X2 | A stalled Order Line. |
| X3 | An Order Line at risk of missing the Ship-by Date: the supplier expects to hand it over after the Ship-by Date, or the Ship-by Date has passed or is at most one business day away. |
| X4 | An error when syncing the tracking of an Order to Etsy. |
| Escalation | A notification to the Team Lead when a High exception has no owner for longer than the set time. |
| Manual Review | A status where the Order Line waits for CS because no suitable supplier is left. |
| Ship-by Date | The date by which the shop must ship the order, set by Etsy. |
| Standard Artwork | The standard design file of a SKU, managed by PD. |
| Personalization | The custom content (Personalization Details) that the customer enters when ordering on Etsy. It is used to classify Order Lines. |
| Personalized Artwork | A design file made for one Order Line by the Designer, based on the customer's request, and stored on Google Drive. The Workspace stores only the Artwork URL. When an Order Line needs Personalized Artwork, Standard Artwork is not used in its place. |
| Standard / Personalized Order Line | A Personalized Order Line has valid Personalization Details from the Etsy order and needs its own Personalized Artwork. A Standard Order Line has no Personalization Details and uses the Standard Artwork of the SKU. |
| Artwork Ready | The Artwork URL meets the technical conditions to be sent to the supplier. It is not a review of the design quality. |
| As-Is / To-Be | The current process / the proposed process after improvement. |
| Discovery | The phase that checks assumptions and gathers the information needed before building the system. |
| Baseline | Starting figures used to compare results after the rollout. |
| Initial Rollout | The first rollout phase after UAT, for 1 Etsy shop that sells Standard products. |
| Go-live | The point when the system is officially put into use. |

## 1.7 Document Conventions

- **IDs:** BIZ-xx (business requirement), BR-xx (business rule), PP-xx (pain point), X1–X4 (exception)
- **Keywords:** "must" marks a mandatory requirement; "should" marks a recommended one.
- **Time:** 24-hour format; times are in the Asia/Ho_Chi_Minh time zone (GMT+7); business days are Monday–Friday, excluding public holidays, and business hours are 08:00 to 17:00.

# 2. Stakeholder Analysis

The project identifies 8 stakeholder groups. Product Development, Customer Support, Designer, Team Lead and Developer use or help run the Workspace in the To-Be process. The Developer is a proposed role and is not necessarily part of the current team. Supplier and Customer are external parties and do not use the Workspace directly.

## 2.1 Stakeholders, Roles & Responsibilities

| Stakeholder | Type | Responsibilities | Main needs |
| --- | --- | --- | --- |
| Product Development (PD) | Internal | Manages product information; updates SKUs, Standard Artwork and Supplier Mapping. | Update product information and Supplier Mapping easily; find missing or invalid data quickly. |
| Customer Support (CS) | Internal | Tracks orders, handles issues and moves orders to another supplier when the current one rejects them. | See order status easily, find orders that need action quickly and do less manual work. |
| Designer | Internal | Designs artwork for products. For Personalized Artwork, uploads the file to Google Drive and updates the Artwork URL on the Order Line. | Get clear information on which product needs a design or more artwork. |
| Team Lead | Internal | Coordinates operations, monitors progress and receives escalations. | Know how orders are progressing and spot urgent cases in time. |
| Management | Internal | Approves the solution, budget and key project decisions. | Understand cost, benefit and risk to make the right decision. |
| Supplier | External | Receives orders, produces them and updates shipping status and tracking. | Receive complete, accurate order information that is easy to process. |
| Customer | External | Orders on Etsy and receives tracking information. | Receive the order on time and be able to track delivery. |
| Developer | Proposed (To-Be) | Builds the Workspace, sets up permissions and integrates with Etsy and the supplier systems. | Clear business requirements, integration information and the access needed to build the solution. |

**Pain points by main user role:**

| Role | Pain points |
| --- | --- |
| Customer Support (CS) | • Has to choose the supplier for each Order Line by hand<br>• Has to exchange personalization text and artwork links with the Designer by chat<br>• Has to re-enter order details and artwork links in the supplier's system<br>• Has to log in to each supplier system to check status<br>• Has to copy tracking numbers to Etsy |
| Product Development (PD) | • Product data and the rules for choosing a supplier are hard to manage<br>• Missing or invalid product data is hard to spot |
| Team Lead | • Order, supplier and status information is spread across several systems<br>• Order Lines that are stalled or at risk of being late are found late |

## 2.2 RACI

| Activity | PD | CS | Designer | Team Lead | Management | Supplier | Developer |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Create and update product data (SKU, Product Type, Standard Artwork) and Supplier Mapping. | R/A | I | C | I | – | – | C |
| Handle exceptions about SKU, Standard Artwork and Supplier Mapping. | R/A | I | C | – | – | – | – |
| Handle Order Lines with missing order details or Personalization. | – | R/A | – | – | – | – | – |
| Create Personalized Artwork, upload it to Google Drive and update the Artwork URL for Order Lines that need personalization. | – | C | R/A | – | – | I | C |
| Move an Order Line to another supplier when the first supplier rejects it, or put it in Manual Review when no suitable supplier is left. | I | R/A | – | I | – | C | – |
| Handle Order Lines that are stalled or at risk of being late. | – | R/A | – | I | – | C | – |
| Handle tracking sync errors. | – | R/A | – | – | – | – | I |
| Receive and handle escalations for High exceptions with no owner. | – | C | – | R/A | – | – | – |
| Monitor and fix integration errors. | – | I | – | I | – | C | R/A |
| Approve changes to business rules, access rights and integrations. | C | C | – | C | R/A | – | C |
| Run UAT and approve go-live. | R | R | R | R | A | – | C |

*R = Responsible, A = Accountable, C = Consulted, I = Informed.*

## 2.3 Elicitation Plan

| Who | Technique | What to find out |
| --- | --- | --- |
| Customer Support | Interview, observation | • What criteria are used to choose the supplier for each Order Line?<br>• How long does the manual work on each order take? |
| Product Development | Interview | • Where do customers enter personalization content when they order on Etsy?<br>• How will the current SKU data be moved to the Workspace? |
| Designer, Product Development | Interview | • Where does the Designer get design requests from?<br>• With what access rights are Personalized Artwork files on Google Drive shared with suppliers? |
| Team Lead | Workshop | • When should an exception be created and closed?<br>• What happens next to an Order Line in Manual Review?<br>• Can one Order Line have several tracking numbers? |
| Supplier, Developer | Questionnaire | • Can the API receive orders and Artwork URLs?<br>• Can the supplier open and download files from Google Drive?<br>• Does the API support checking for or preventing duplicate orders?<br>• Can the supplier reject an order after accepting it?<br>• What does the supplier do if the artwork changes after the order is sent? |
| Management, Developer | Meeting | • Which platform will be chosen for the Workspace?<br>• How will the Developer take part in the project?<br>• What level of backup and recovery does the data need? |

# 3. Business Process Analysis

Order handling today depends on many separate systems and 4 manual steps done by Customer Support, not counting the artwork exchange with the Designer for personalized orders. Without connected systems, central data and clear criteria for which Order Lines need action, it is hard to follow orders and spot problems.

## 3.1 As-Is Process

![As-Is Process](../../assets/en/as-is-process.png)

*Figure 1. As-Is Process – current order handling*

Handling one order today takes these steps:

1. The internal task website creates the SKU. After Product Development writes the product description, they set the Product Type and the shop. This SKU is used on the Etsy listing and carried on the Order Line when an order comes in.
2. The customer orders on Etsy.
3. Customer Support chooses a supplier for each Order Line by hand.
4. For personalized orders, Customer Support sends the customer's text to the Designer by chat. The Designer creates the artwork and sends the file link back.
5. Customer Support re-enters the order details and artwork link in the supplier's system. If information is missing, Customer Support contacts the people involved by chat.
6. Customer Support checks production and shipping status by logging in to each supplier system.
7. When the supplier provides a tracking number, Customer Support copies it to Etsy.

Throughout the process, order data and status are spread across many systems, so there is no single place to follow them. Stalled Order Lines are often found late, sometimes only after the customer complains.

## 3.2 Pain Points

| ID | Pain point | Impact |
| --- | --- | --- |
| PP-01 | Order, supplier and status information is stored in many separate systems. | No single place to see which Order Lines need action. |
| PP-02 | Customer Support has to choose the supplier by hand for each Order Line. | Takes time and risks choosing the wrong supplier. |
| PP-03 | Order details and artwork have to be re-entered in the supplier's system; missing details are confirmed by chat. | More manual work and more risk of data errors. |
| PP-04 | Customer Support has to check status by hand in each supplier system. | Following up on orders takes effort and stalled orders are hard to spot. |
| PP-05 | Tracking numbers have to be copied by hand from the supplier to Etsy. | Customers may get tracking updates late. |
| PP-06 | Stalled Order Lines, or ones at risk of missing the ship-by date, are often found late, sometimes only after the customer complains. | Higher risk of not acting before the ship-by date. |
| PP-07 | Personalization text and artwork links are exchanged between Customer Support and the Designer by chat. | Hard to know which Order Lines are still waiting for artwork; orders may be missed or sent to the supplier late. |
| PP-08 | Product Development finds it hard to manage product data and the rules for choosing a supplier, and to spot missing or invalid data. | Missing information is only found when Customer Support handles the order and has to ask by chat. |

## 3.3 Root Cause Analysis

Order Lines that are stalled or at risk are often found late because CS checks status by hand in each system. The systems are not connected, so there is no central view to follow. There are also no agreed criteria for when an Order Line is stalled or at risk of missing the ship-by date.

| Cause | Solution direction |
| --- | --- |
| No way to assign suppliers automatically by Product Type. | Supplier Mapping and automatic Supplier Assignment. |
| No integration to exchange order data, status and tracking between systems. | Integration for order intake, order submission, status updates and tracking sync. |
| No central place for Order Line information and personalized artwork. | A shared Workspace to manage and follow orders. |
| No criteria to identify Order Lines that need action. | Rules to identify exceptions, and an Exception Queue. |

Hypothesis to validate: the lack of connected systems may be the reason for the manual data entry and status checks. Integration with Etsy and the suppliers still needs to be confirmed in Discovery, including API access and whether the APIs can meet the business requirements.

## 3.4 Supporting Data Summary

An analysis of 12 weeks of simulated data with 10,685 orders shows that volume in normal weeks ranges from 380 to 520 orders, while the busiest peak week reaches 2,750 orders, about 6 times the average normal week.

The data shows that volume rises in peak season, but it is not enough to identify the causes of delays or the real number of exceptions. These indicators will be tracked during the Initial Rollout. The SQL results and data limits are in [04 – Supporting Analysis](04-supporting-analysis.md).

# 4. Business Requirements

## 4.1 Business Requirements

| ID | Requirement | Acceptance criteria |
| --- | --- | --- |
| BIZ-01 | Provide a Workspace that brings together Order, Order Line, supplier, status, tracking and exception information. | Customer Support can search by Etsy Order ID and see the Order Lines and related information in one place. |
| BIZ-02 | Assign a supplier to each Order Line automatically from the Supplier Mapping, and let Customer Support choose another supplier when the current one rejects the Order Line. | An Order Line with a valid mapping gets a supplier automatically. When a supplier rejects an Order Line, Customer Support can choose another supplier without changing the original mapping. |
| BIZ-03 | Receive orders from Etsy, classify Order Lines as Standard or Personalized, validate them and send them to the supplier without manual re-entry. | Order Lines are classified by the Personalization Details from Etsy before the matching process applies. Order Lines with complete information are sent to the supplier. Order Lines with missing data are held for handling before they are sent. Personalized Order Lines are sent only when the artwork is Ready. |
| BIZ-04 | Update status from the suppliers and collect the Order Lines that need action in an Exception Queue. | Order Lines that have an error, are stalled or are at risk of being late go into the Exception Queue with a reason and a priority. |
| BIZ-05 | Sync tracking to Etsy automatically and record errors for handling. | The first tracking number of an Order is synced to Etsy with no manual step. Sync errors are recorded for handling. |

## 4.2 Key Business Rules

These rules directly affect how suppliers are assigned and how tracking is handled.

| ID | Policy |
| --- | --- |
| BR-01 | Each Order Line is assigned to only one supplier at a time. |
| BR-02 | Only Customer Support can move an Order Line to another supplier when the current supplier rejects it before accepting the order. |
| BR-03 | Only the first tracking number of an Order is synced to Etsy. (Later tracking numbers are only stored in the Workspace.) |

# 5. Proposed Business Solution

## 5.1 Solution Overview

The proposed solution uses a central Workspace to manage Orders, Order Lines, SKUs, Product Types, Supplier Mapping and Exceptions. Product Development updates product data; the Designer updates the Artwork URL of Personalized Order Lines; Customer Support tracks and handles orders; the Team Lead oversees operations. The internal task website is no longer used in the To-Be process.

The Integration Component (proposed) connects the Workspace with Etsy and all three suppliers via API. It receives orders, sends order details, updates status and syncs tracking. Suppliers keep processing orders in their own systems, and customers still order and contact the shop through Etsy.

A low-code platform is being considered for the Workspace because it can manage linked data and supports automation. The platform has not been decided yet. The Developer assesses technical feasibility; Management approves the implementation option (see section 6). The comparison of the three options is in [04 – Supporting Analysis](04-supporting-analysis.md).

The solution is planned in two phases: an Initial Rollout for 1 Etsy shop that sells Standard products, then the remaining shops. Personalized Order Lines stay in the project scope but are rolled out after the Initial Rollout. The rollout expands to the remaining shops only when UAT meets its exit criteria ([document 03](03-uat-test-cases.md)), the success measures meet expectations ([document 04, section 4.1](04-supporting-analysis.md#41-expected-results-and-how-to-measure)), open defects and risks have been reviewed, and stakeholders approve. Personalized products are rolled out only when the Artwork URL items are confirmed and the UAT for this group passes.

## 5.2 To-Be Business Process

![To-Be Business Process](../../assets/en/to-be-process.png)

*Figure 2. To-Be Business Process – proposed process*

The To-Be process automates order intake, Order Line classification, validation, supplier assignment, order submission, status tracking and tracking sync. The system reads the Personalization Details from the Etsy order to classify each Order Line as Standard or Personalized before the matching process applies. Valid Order Lines move through the steps automatically. Customer Support only steps in when an exception appears in the Exception Queue.

Product Development keeps managing product data in the Workspace. For Personalized Order Lines, the Designer creates the artwork, uploads it to Google Drive and updates the Artwork URL. The system sends the Order Line to the supplier only when the artwork is Ready.

After an exception is handled, the Order Line goes back to the relevant step and continues through the process.

# 6. Dependencies & Open Business Decisions

The items below need to be confirmed or decided before the solution is implemented.

| Item to confirm or decide | Confirmed by |
| --- | --- |
| Does the Etsy API support connecting all 6 shops? Which access conditions must be met? | Developer |
| Do the access, API limits and product codes of all 3 suppliers meet the integration requirements? | Developer |
| Which Workspace platform will be chosen, and can it handle about 2,800 orders a week? | Management, Developer |
| Can suppliers receive the Artwork URL via API and open files on Google Drive? | Developer, Product Development |
| Will the Developer work on the project full-time, part-time or as an outsourced resource? | Management |
| How will SKU data from the internal task website be moved to the Workspace? | Product Development, Management |

**Constraints:** Budget, timeline and staffing have not been set. Management needs to confirm these constraints before implementation planning.
