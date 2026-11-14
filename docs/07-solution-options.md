# Solution Options Evaluation

*AugBridge Commerce - why Lark was proposed*

[← Data & SQL](06-data-and-sql-analysis.md) · [README](../README.md)

---

> [!NOTE]
> AugBridge Commerce is a fictional company and the order data is simulated. The solution has not been built, no API has been tested and UAT has not been run, so no results are claimed.

# 1. Options and Criteria

Five options were considered. All except Better Spreadsheets need a small integration layer to connect Etsy and the suppliers.

*Table 1. Options considered*

| **Option**                       | **What it is**                                                                       |
|----------------------------------|--------------------------------------------------------------------------------------|
| **A. Lark**                      | One platform with linked tables (Lark Base), automations, chat, tasks and dashboards |
| **B. Airtable + Slack + Zapier** | Database in Airtable, chat in Slack, automations in Zapier                           |
| **C. Notion + Slack + Make**     | Database in Notion, chat in Slack, automations in Make                               |
| **D. Custom web app**            | A system built and hosted by the Developer                                           |
| **E. Better spreadsheets**       | Improve the current sheets with shared templates and manual checks                   |

The criteria come from the business needs and constraints in the BRD. Weights: High = 3, Medium = 2, Low = 1. Ratings: Strong = 3, Adequate = 2, Weak = 1. Score = weight × rating. The ratings are my own assessment from public product information, not a full market comparison; prices and plan limits are confirmed in R0.

*Table 2. Evaluation criteria*

| **Criterion**                                       | **Weight** | **Why it matters here**                                                 |
|-----------------------------------------------------|------------|-------------------------------------------------------------------------|
| **C-1 Linked tables for orders, mapping and cases** | 3          | Orders, supplier mapping and issue cases must be connected in one place |
| **C-2 Automation with rules**                       | 3          | Validation and exception rules must run without manual work             |
| **C-3 API / webhook support**                       | 3          | Orders and tracking must move between Etsy, Lark and the suppliers      |
| **C-4 Built-in dashboard**                          | 2          | Replace the manual weekly report                                        |
| **C-5 Chat and task assignment**                    | 2          | The team works in chat today; exceptions need an owner                  |
| **C-6 Cost for about 10 users**                     | 2          | Budget of a 10-person business                                          |
| **C-7 One Developer can maintain it**               | 2          | Only one Developer is planned                                           |
| **C-8 Easy for non-technical staff**                | 1          | The users are mainly non-technical                                      |

# 2. Scores

*Table 3. Weighted scoring*

| **Criterion (weight)**      | **A. Lark** | **B. Airtable + Slack + Zapier** | **C. Notion + Slack + Make** | **D. Custom web app** | **E. Better spreadsheets** |
|-----------------------------|-------------|----------------------------------|------------------------------|-----------------------|----------------------------|
| **C-1 (3)**                 | Strong      | Strong                           | Adequate                     | Strong                | Weak                       |
| **C-2 (3)**                 | Strong      | Strong                           | Adequate                     | Strong                | Weak                       |
| **C-3 (3)**                 | Adequate    | Strong                           | Adequate                     | Strong                | Weak                       |
| **C-4 (2)**                 | Strong      | Adequate                         | Weak                         | Strong                | Weak                       |
| **C-5 (2)**                 | Strong      | Adequate                         | Adequate                     | Weak                  | Weak                       |
| **C-6 (2)**                 | Strong      | Weak                             | Adequate                     | Weak                  | Strong                     |
| **C-7 (2)**                 | Strong      | Adequate                         | Adequate                     | Weak                  | Strong                     |
| **C-8 (1)**                 | Adequate    | Adequate                         | Strong                       | Weak                  | Strong                     |
| **Weighted total (max 54)** | **50**      | **43**                           | **35**                       | **40**                | **28**                     |

# 3. Decision and Trade-offs

Lark is proposed because it scores highest (50 of 54). The deciding reason is fit with the problem: information is already spread across many tools, so a stack of separate tools (options B and C) could repeat that problem. Lark keeps orders, supplier mapping, exceptions, issue cases and reporting in one place, fits the cost for about 10 users, and can be maintained by one Developer. It is used only for order fulfillment; the internal task website stays as it is.

*Table 4. Trade-offs of the chosen option*

| **Trade-off accepted**                  | **How it is handled**                                                                              |
|-----------------------------------------|----------------------------------------------------------------------------------------------------|
| **API support is Adequate, not Strong** | A small integration layer with failure alerts; lines that fail stay visible in the exception queue |
| **One platform, one dependency**        | The current manual process stays available as a fallback during the pilot                          |
| **Plan limits may affect data volume**  | Check limits in R0 for about 21,000 orders a year plus peak; archive closed orders                 |
| **Customer data is stored by a vendor** | Check data location and retention before go-live                                                   |

*Table 5. Options not selected*

| **Option**                             | **Why it was not selected**                                                                                               |
|----------------------------------------|---------------------------------------------------------------------------------------------------------------------------|
| **B / C. Airtable or Notion stack**    | Several tools would spread information again. Airtable is weaker on cost; Notion is weaker on linked data and dashboards. |
| **D. Custom web app**                  | Full control, but one Developer would have to build and maintain the whole system.                                        |
| **E. Better spreadsheets**             | Cheap and easy, but no reliable automation, API integration or exception rules.                                           |
| **Seasonal staff instead of a system** | Adds peak capacity but gives no shared view or exception queue; can be used alongside the solution.                       |
| **Automatic supplier re-routing**      | Needs supplier stock or capacity data, which is not available. CS assigns Supplier 3 per line instead.                    |
