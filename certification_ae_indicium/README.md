# KPIs, justification and arguments for the Commercial Director

## 1. Proposed KPIs

| KPI | Definition | Why it matters | Source (staging) |
|---|---|---|---|
| **Net revenue** | `unit_price * quantity * (1 - unit_discount)` | The main result of the commercial area: what the company actually earns after discounts. | `stg_sales_order_detail` |
| **Gross revenue** | `unit_price * quantity` | Shows the sales potential before discounts and is the base to measure how much discounts cost. | `stg_sales_order_detail` |
| **Discount rate** | `1 - net revenue / gross revenue` | Tells whether growth is being bought with discounts and whether margin is at risk. | `stg_sales_order_detail` |
| **Number of orders** | Distinct `order_id` | Measures sales volume and customer activity, independent of order size. | `stg_sales_order_header` |
| **Units sold** | `sum(quantity)` | Shows demand per product, useful for stock and production planning. | `stg_sales_order_detail` |
| **Average order value (AOV)** | Net revenue / number of orders in the period | Shows how much each order is worth. It separates "selling more orders" from "selling bigger orders". | `stg_sales_order_header`, `stg_sales_order_detail` |
| **Revenue by month and year** | Net revenue grouped by date | Shows growth, seasonality and the best moments for campaigns. | `stg_sales_order_header` |
| **Top 10 customers by revenue** | Net revenue per customer, ranked | Shows how dependent the business is on a few customers and who deserves a retention plan. | `stg_customer`, `stg_person`, `stg_store` |
| **Top 5 cities / markets** | Net revenue per city, state and country | Shows where to focus sales effort and where there is room to grow. | `stg_address`, `stg_state_province`, `stg_country_region` |
| **Sales under promotion** | Units and revenue where the sales reason is "Promotion" | Measures whether promotions move products and which ones respond best. | `stg_sales_reason`, `stg_sales_order_header_sales_reason` |
| **Payment mix** | Orders and revenue by credit card type | Helps negotiate payment fees and plan payment partnerships. | `stg_credit_card` |
| **Order status mix** | Share of orders per status (shipped, cancelled, rejected...) | A high share of cancelled or rejected orders is lost revenue and a signal of process problems. | `stg_sales_order_header` |

## 2. Why these indicators and not others

- They all come from the order, which is the business process modeled (orders of a bike shop retail company), so every number can be traced to the fact table.
- They answer the questions the Commercial Director has to decide on: what to sell, to whom, where, when and at what discount.
- They are simple to explain. A director without a data background can read "orders", "units" and "average order value" without a glossary.
- They can be sliced by the same dimensions (product, customer, location, date, order details), so one dashboard serves many questions.

## 3. Arguments for a data-driven culture

1. **Decisions today rely on opinion; the data already exists.** Every order is already recorded. The only missing step is turning it into answers, and this dashboard does that in seconds, not in spreadsheets sent by email.
2. **One source of truth.** With the metrics defined once in dbt, "revenue" and "average order value" mean the same thing for sales, finance and the director. Fewer meetings are spent discussing whose number is right.
3. **Problems become visible early.** A drop in AOV, a rise in the discount rate or more cancelled orders shows up in the dashboard in the same week, not at the end of the quarter.
4. **Focus where money is.** Rankings of products, customers and cities show where a small effort has a large return, such as protecting the top customers or repeating what works in promotions.
5. **Tests protect the numbers.** Automated dbt tests check keys, relationships and calculated values, so the director can trust the dashboard without checking the data manually.
6. **Low cost to start.** The project uses a free-tier warehouse and a free BI tool, so the first step requires no large investment, and it can grow in steps (more KPIs, more areas).

## 4. Recommendations


| Finding (with number) | Recommended action | Metric to follow |
|---|---|---|
| Top 10 Customers: Roger Harui, Andrew Dixon, Reuben D'sa, Robert Vessa, Ryan Calafato, Joseph Castellucio, Kirk DeGrasse, Lindsey Camacho, Robin McGuigan, Stacey Cereghino | Create a key account plan with periodic contact | Revenue and orders of the top 10 |
| Best selling product with promotion code: Montain-200 Black, 42 | Plan the next campaign around it and test a smaller discount | Units under promotion, discount rate |
| United States has the highest AOV of all countries that we sell to | Concentrate sales effort and stock there | AOV by country |
