# AugBridge Commerce – 01 Business Requirements Document (BRD)

# 1. Introduction

## 1.1 Project Overview

AugBridge Commerce is an independent case study on improving order handling for a business that sells personalized products on Etsy. The project focuses on automating order intake, validation, supplier assignment and order tracking, so the team does less manual work and has better control over day-to-day operations.

## 1.2 Business Context

AugBridge Commerce sells personalized products through 6 Etsy shops and works with 3 external suppliers for production and shipping. Volume is about 400 orders a week in normal periods and can rise to 2,800 orders a week in peak season. The current process uses many separate tools: Etsy, supplier systems, spreadsheets, chat and an internal task website.

Product Development has trouble managing product data and Supplier Mapping. Customer Support has to choose the supplier, re-enter order details, check status and update tracking by hand across several systems.

## 1.3 Problem Statement

Because the systems are not connected and much of the work is manual, order information is scattered across tools. This makes it hard to follow an Order Line from start to finish, and especially hard to spot, in time, orders that are stalled or at risk of missing the ship-by date.

## 1.4 Business Objectives & Success Measures

The project has two main objectives: to spot early the Order Lines that are stalled or at risk of missing the ship-by date, and to reduce manual work in order handling.

Success is measured by the share of late orders that were flagged before the ship-by date, the manual handling time per order, and the time it takes for tracking to appear on Etsy after the supplier provides it. These measures will be collected on the current process for 2 weeks before the pilot (baseline) and again during the pilot for comparison.

The number of open exceptions per day is used to track workload, not as a success measure. Since there is no baseline data yet, targets will be set after the pilot.

## 1.5 Scope

| In Scope | Out of Scope |
| --- | --- |
| • Centralized Order Management.<br>• Supplier Mapping and product data management.<br>• Personalized Artwork for Order Lines that need personalization.<br>• Etsy Order Intake and Order Validation.<br>• Supplier Assignment, and reassignment when a supplier rejects an Order Line.<br>• Supplier Integration via API.<br>• Order Status Monitoring.<br>• Exception Queue and escalation.<br>• Tracking Synchronization to Etsy. | • Dashboards and periodic reports.<br>• Customer cases, refunds, replacements and replacement artwork.<br>• Automatically moving an Order Line to another supplier.<br>• Changes to supplier systems, and payments and refunds on Etsy.<br>• Product research, design task management (assigning work, tracking design progress) and creating Etsy listings.<br>• Late deliveries after the supplier hands the order to the carrier.<br>• Restructuring the team.<br>• Editing the SKU directly on an Order Line in the workspace. When a listing has the wrong SKU, CS handles the Order manually after PD confirms the correct SKU (OI-04). |

## 1.6 Glossary and Abbreviations

This section lists the abbreviations and terms used in the BRD.

| Abbreviation | Meaning |
| --- | --- |
| PD | Product Development |
| CS | Customer Support |
| SKU | Stock Keeping Unit – product code |
| API | Application Programming Interface |
| BRD | Business Requirements Document |
| SRS | Software Requirements Specification |
| UAT | User Acceptance Testing |
| RACI | Responsible, Accountable, Consulted, Informed – role matrix |
| SQL | Structured Query Language |

| Term | Meaning |
| --- | --- |
| Workspace | The central place to store and manage orders, products, suppliers and issues that need action. |
| Integration Component | The component that connects the workspace with Etsy and the suppliers via API (Proposed). |
| Order | An order on Etsy. It can have several Order Lines. |
| Order Line | One product in an Order. It is the unit for validation, supplier assignment and tracking. |
| Product Type | The type of product, for example MUG-11OZ. Many SKUs can share one Product Type. |
| Supplier Mapping | The rule that sets which supplier handles each Product Type. |
| Supplier Assignment | Assigning a supplier to each Order Line, either automatically from the mapping or by CS when it needs to be reassigned. |
| Exception | An issue that someone needs to handle. There are four types: X1–X4. |
| Priority | How urgent an exception is: High or Normal. |
| Exception Queue | The list of Order Lines that need action, sorted by priority and ship-by date. |
| X1 – Validation, Mapping or Supplier Error | Wrong order details, a missing Supplier Mapping, a supplier rejection, or an unknown submission result. |
| X2 – Stalled Order Line | An Order Line that has not moved forward within the set time. |
| X3 – At-risk Order Line | An Order Line at risk of missing the ship-by date: the supplier expects to ship after the ship-by date, or the ship-by date has passed or is at most one business day away. |
| X4 – Tracking Synchronization Failure | An error when syncing the first tracking number of an Order to Etsy. |
| Escalation | A notification to the Team Lead when a High exception has no owner for longer than the set time. |
| Manual Review | A status where the Order Line waits for CS because no suitable supplier is left. |
| Tracking Synchronization | Syncing the first tracking number of an Order to Etsy. |
| Ship-by Date | The date by which the shop must ship the order, set by Etsy. |
| Standard Artwork | The standard design file of a SKU, managed by PD. |
| Personalization | The custom content the customer enters when ordering. |
| Personalized Artwork | A design file made for one Order Line by the Designer, based on the customer's request. When an Order Line needs Personalized Artwork, Standard Artwork cannot be used in its place. |
| As-Is / To-Be | The current process / the proposed process after improvement. |
| Discovery | The phase that checks assumptions and gathers the information needed before building the system. |
| Baseline | Starting figures used to compare results after go-live. |
| Pilot | A trial run of the system after UAT. |
| Go-live | The point when the system is officially put into use. |
| Proposed | Content that is suggested but not yet confirmed or approved. |
| To be confirmed | Content that Management or the Developer needs to clarify before implementation. |

## 1.7 Document Conventions

- **IDs:** BIZ-xx (business requirement), BR-xx (business rule), PP-xx (pain point), X1–X4 (exception).

- **Priority:** MoSCoW – Must / Should / Could / Won't (for this release).

- **Keywords:** "must" marks a mandatory requirement; "should" marks a recommended one.

- **Time:** 24-hour format; times are in the Asia/Ho_Chi_Minh time zone (GMT+7); business days are Monday–Friday, excluding public holidays, and business hours are 08:00 to 17:00.

# 2. Stakeholder Analysis

The project identifies 8 stakeholder groups. Product Development, Customer Support, Designer, Team Lead, Management and Developer use or help run the workspace in the To-Be process. The Developer is a proposed role and is not necessarily part of the current team. Supplier and Customer are external parties and do not use the workspace directly.

## 2.1 Stakeholders, Roles & Responsibilities

| Stakeholder | Type | Responsibilities | Main needs |
| --- | --- | --- | --- |
| Product Development (PD) | Internal | Manages product information; updates SKUs, artwork and Supplier Mapping. | Update product information and Supplier Mapping easily; find missing or invalid data quickly. |
| Customer Support (CS) | Internal | Tracks orders, handles issues and moves orders to another supplier when needed. | See order status easily, find orders that need action quickly and do less manual work. |
| Designer | Internal | Designs and provides artwork files for products. | Get clear information on which product needs a design or more artwork. |
| Team Lead | Internal | Coordinates operations, monitors progress and receives escalations. | Know how orders are progressing and spot urgent cases in time. |
| Management | Internal | Approves the solution, budget and key project decisions. | Understand cost, benefit and risk to make the right decision. |
| Supplier | External | Receives orders, produces them and updates shipping status and tracking. | Receive complete, accurate order information that is easy to process. |
| Customer | External | Orders on Etsy and receives tracking information. | Receive the order on time and be able to track delivery. |
| Developer | Proposed (To-Be) | Builds the workspace, sets up permissions and integrates with Etsy and the supplier systems. | Clear business requirements, integration information and the access needed to build the solution. |

## 2.2 RACI

| Activity | PD | CS | Designer | Team Lead | Management | Supplier | Developer |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Create and update product data (SKU, Product Type, Standard Artwork) and Supplier Mapping. | R/A | I | C | I | – | – | C |
| Handle exceptions about SKU, artwork and Supplier Mapping (X1). | R/A | I | C | – | – | – | – |
| Handle Order Lines with missing order details or Personalization (X1). | – | R/A | – | – | – | – | – |
| Create and update Personalized Artwork for Order Lines that need personalization. | C | C | R/A | – | – | I | C |
| Move an Order Line to another supplier when the first supplier rejects it, or put it in Manual Review when no suitable supplier is left. | I | R/A | – | I | – | C | – |
| Handle stalled or at-risk Order Lines (X2, X3). | – | R/A | – | I | – | C | – |
| Handle tracking sync errors (X4). | – | R/A | – | – | – | – | I |
| Receive and handle escalations for High exceptions with no owner. | – | C | – | R/A | – | – | – |
| Monitor and fix integration errors. | – | I | – | I | – | C | R/A |
| Approve changes to business rules, access rights and integrations. | C | C | – | C | R/A | – | C |
| Run UAT and approve go-live. | R | R | C | R | A | – | C |

R = Responsible, A = Accountable, C = Consulted, I = Informed. The Customer does not take part in these internal activities.

# 3. Business Process Analysis

Order handling today depends on many separate systems and 4 manual steps done by Customer Support. Without connected systems, central data and clear criteria for which Order Lines need action, it is hard to follow orders and spot problems.

## 3.1 As-Is Process

![As-Is Process](../../assets/en/as-is-process.png)

*Figure 1. As-Is Process – current order handling*

Handling one order today takes these steps:

1. The SKU is created on the internal task website. After Product Development writes the product description, they set the Product Type and the shop. This SKU is used on the Etsy listing and carried on the Order Line when an order comes in.

2. The customer orders on Etsy.

3. Customer Support chooses a supplier for each Order Line by hand.

4. Customer Support re-enters the order details and artwork link in the supplier's system. If information is missing, Customer Support contacts the people involved by chat.

5. Customer Support checks production and shipping status by logging in to each supplier system.

6. When the supplier provides a tracking number, Customer Support copies it to Etsy.

Throughout the process, order data and status are spread across many systems, so there is no single place to follow them. Stalled Order Lines are often only found when the customer complains.

## 3.2 Pain Points

| ID | Pain point | Impact |
| --- | --- | --- |
| PP-01 | Order, supplier and status information is stored in many separate systems. | No single place to see which Order Lines need action. |
| PP-02 | Customer Support chooses the supplier by hand for each Order Line. | Takes time and risks choosing the wrong supplier. |
| PP-03 | Order details and artwork are re-entered in the supplier system; missing details are confirmed by chat. | More manual work and more risk of data errors. |
| PP-04 | Customer Support checks status by hand in each supplier system. | Following up on orders takes effort and stalled orders are hard to spot. |
| PP-05 | Tracking numbers are copied by hand from the supplier to Etsy. | Customers may get tracking updates late. |
| PP-06 | Stalled Order Lines, or ones at risk of missing the ship-by date, are often found late, sometimes only after the customer complains. | Higher risk of not acting before the ship-by date. |

## 3.3 Root Cause Analysis

Stalled or at-risk Order Lines are often found late because Customer Support checks status by hand in each system. The systems are not connected, so there is no central view to follow. There are also no agreed criteria for when an Order Line is stalled or at risk of missing the ship-by date.

| Cause | Solution direction |
| --- | --- |
| No way to assign suppliers automatically by Product Type. | Supplier Mapping and automatic Supplier Assignment. |
| No integration to exchange order data, status and tracking between systems. | Integration for order intake, order submission, status updates and tracking sync. |
| No central place for Order Line information. | A shared workspace to manage and follow orders. |
| No criteria to identify Order Lines that need action. | Exception rules and an Exception Queue. |

Hypothesis to validate: the lack of connected systems may be the main reason for the manual data entry and status checks. Integration with Etsy and the suppliers still needs to be confirmed in Discovery, including API access and whether the APIs can meet the business requirements.

## 3.4 Supporting Data Summary

An analysis of 12 weeks of simulated data with 10,685 orders shows that volume in normal weeks ranges from 380 to 520 orders, while the busiest peak week reaches 2,750 orders, about 6 times the average normal week.

The data shows that volume rises in peak season, but it is not enough to identify the causes of delays or the real number of exceptions. These indicators will be tracked during the pilot. The SQL results and data limits are in [04 – Supporting Analysis](04-supporting-analysis.md).

# 4. Business Requirements

## 4.1 Business Requirements

The project defines 5 Business Requirements, all rated Must. The SRS breaks them down into 14 Functional Requirements, 7 Non-functional Requirements and 15 Business Rules.

| ID | Requirement | Acceptance criteria (business level) |
| --- | --- | --- |
| BIZ-01 | Provide a workspace that brings together Order, Order Line, supplier, status, tracking and exception information. | Customer Support can search by Etsy Order ID and see the Order Lines and related information in one place. |
| BIZ-02 | Assign a supplier to each Order Line automatically from the Supplier Mapping, and let Customer Support change the supplier when needed. | An Order Line with a valid mapping gets a supplier automatically. When a supplier rejects an Order Line, Customer Support can choose another supplier without changing the original mapping. |
| BIZ-03 | Receive orders from Etsy, validate them and send them to the supplier without manual re-entry. | Order Lines with complete information are sent to the supplier. Order Lines with missing data are held for handling before they are sent. |
| BIZ-04 | Receive status updates from the suppliers and collect the Order Lines that need action in an Exception Queue. | Order Lines that meet the exception rules go into the queue with a reason and a priority. |
| BIZ-05 | Sync tracking to Etsy automatically and record errors for handling. | The first tracking number of an Order is synced to Etsy with no manual step. Sync errors are recorded for handling. |

## 4.2 Key Business Rules

These rules directly affect how suppliers are assigned and how tracking is handled.

| ID | Policy |
| --- | --- |
| BR-01 | Each Order Line is assigned to only one supplier at a time. |
| BR-02 | Only Customer Support can move an Order Line to another supplier when the current supplier rejects it. |
| BR-03 | Only the first tracking number of an Order is synced to Etsy. (Later tracking numbers are only stored in the workspace.) |

# 5. Proposed Business Solution

## 5.1 Solution Overview

The proposed solution uses a central workspace to manage Orders, Order Lines, SKUs, Product Types, Supplier Mapping and Exceptions. Product Development manages and updates product data directly in the workspace; Customer Support tracks and handles orders; the Team Lead oversees operations. The internal task website is no longer used in the To-Be process.

An Integration Component (Proposed) will exchange data between the workspace, Etsy and the 3 suppliers via API: receiving orders, sending order details, and updating status and tracking. Suppliers keep using their own systems to process orders, and customers still order and contact the shop through Etsy.

A low-code platform is one of the options being considered for the workspace, because it manages data in linked tables and supports automation. It is not the final choice. The Developer needs to assess technical feasibility, and Management approves the implementation option (OI-13). The comparison of the three options is in [04 – Supporting Analysis](04-supporting-analysis.md).

## 5.2 To-Be Business Process

![To-Be Business Process](../../assets/en/to-be-process.png)

*Figure 2. To-Be Business Process – proposed process*

The To-Be process automates order intake, validation, supplier assignment, order submission, status tracking and tracking sync. Order Lines that meet the conditions move through the steps automatically. Customer Support only steps in when an exception appears in the Exception Queue. Product Development keeps managing product data in the workspace.

After an exception is handled, the Order Line goes back to the relevant step in the process and continues from there.

# 6. Dependencies & Open Business Decisions

The items below need to be confirmed or decided before implementation, because they can affect technical feasibility, operations and project resources.

| Item to confirm or decide | Confirmed by |
| --- | --- |
| Does Etsy support connecting all 6 shops via API? Which type of app is needed, and what access conditions apply? | Developer |
| Do the API access, usage limits and product identifiers of the 3 suppliers meet the integration requirements? | Developer |
| Can the chosen platform handle about 2,800 orders a week in peak season (NFR-06)? | Developer, Management |
| Which platform will be chosen for the workspace? | Management, Developer |
| Will the Developer work on the project full-time, part-time or as an outsourced resource? | Management |
| How will the current SKU data on the internal task website be moved to the workspace? | Product Development, Management |
| How will Order Lines in Manual Review be handled and closed? | Team Lead |
| Where is Personalized Artwork stored, which Order Lines need it, and can suppliers receive the file via API? | Product Development, Team Lead, Management, Developer |

**Constraints:** Budget, timeline and staffing have not been set. Management needs to confirm these constraints before implementation planning.
