## Business Rules

### Scope and grain
- Business process: sales orders of a bike shop retail company (Adventure Works), using only the `adventure_works` schema.
- Grain of the fact table: **one row per product per order**.
- The presentation view `orders_by_product` keeps the same grain as the fact table (same number of rows as `fct_sales_orders`).

### Metric definitions

| Metric | Rule |
|---|---|
| Gross revenue (`total_price`) | `round(unit_price * quantity, 2)` |
| Net revenue (`total_price_discount`) | `round(total_price * (1 - unit_discount), 2)` |
| Discount rate | `1 - net revenue / gross revenue` |
| Number of orders | Count of **distinct** `order_id` (an order with several products counts once) |
| Quantity purchased | Sum of `quantity` |
| Average order value (AOV) | `(gross revenue - product discounts) / number of orders` in the analysis period, which equals net revenue divided by distinct orders |

### Rules for the data
- `unit_discount` is a fraction between 0 and 1 (0.10 means 10%).
- Order status codes: 1 = In process, 2 = Approved, 3 = Backordered, 4 = Rejected, 5 = Shipped, 6 = Cancelled. _(State here whether cancelled and rejected orders are included in the revenue figures.)_
- Person type codes: SC = Store Contact, IN = Individual (retail) customer, SP = Sales person, EM = Employee (non-sales), VC = Vendor contact, GC = General contact.
- Credit card type and sales reason can be empty, because not every order was paid by card or has a registered reason.
- Surrogate keys in the dimensions are generated with `dbt_utils.generate_surrogate_key`, using the same columns in the dimension and in the fact table.

### Reading the numbers
- Distinct order counts **do not add up** across products: an order with two products counts once in each product.
- If an order has more than one sales reason, its value appears under each reason, so values by sales reason do not add up to the total. _(Confirm how your `Cross joined to reasons` intermediate model treats this.)_
- AOV by product is the average value of that product per order that contains it, not the full order value.
- Rankings by AOV should ignore products with very few orders, since a small sample distorts the ranking.

### Data quality (dbt tests)
- Source tests on the `adventure_works` tables.
- `unique` and `not_null` tests on the primary key of every dimension and of the fact table.
- `relationships` tests between the fact table foreign keys and the dimensions.
- Tests on calculated fields: `total_price >= 0`, `total_price_discount >= 0` and `total_price_discount <= total_price`.
- Row count of `orders_by_product` equal to `fct_sales_orders`.
